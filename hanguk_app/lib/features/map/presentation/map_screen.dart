import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/analytics/tracked.dart';
import '../../../design_system/seoul_night/seoul_night.dart' show SeoulColors;
import '../../../design_system/seoul_night/widgets/fd_kit.dart';
import '../../../design_system/seoul_night/widgets/hard_shadow.dart';
import '../../../design_system/seoul_night/widgets/lucide.dart';
import '../../../l10n/app_localizations.dart';
import '../data/map_repository.dart';
import '../domain/university.dart';
import 'map_deeplink_provider.dart';
import 'widgets/university_map_html.dart';

/// «Xarita» (owner's notes, 2026-12-10): every university on the Kakao map.
/// A pin opens a card with the university and two ways on: its page, and
/// the 360° street-level walk around its campus (`/walkaround/:id`, the
/// old map tab's feature, unreachable since that tab was removed).
class MapScreen extends ConsumerWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final async = ref.watch(universitiesProvider);
    final all = async.value ?? const <University>[];
    final onMap = all.where((u) => u.latitude != null && u.longitude != null).toList(growable: false);

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l.mapScreenTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: fdText(20, FontWeight.w800, FdColors.onPage, letterSpacing: -0.4),
                  ),
                ),
                if (onMap.isNotEmpty) LimeTag(l.guestUniversitiesCount(onMap.length), fontSize: 12),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: ColoredBox(
                  color: SeoulColors.mapWater,
                  child: async.hasValue
                      ? _UniversityMap(universities: onMap)
                      : async.hasError
                      ? _Failed(onRetry: () => ref.invalidate(universitiesProvider))
                      : const Center(child: CircularProgressIndicator(color: FdColors.lime)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Failed extends StatelessWidget {
  const _Failed({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l.mapLoadFailed,
              textAlign: TextAlign.center,
              style: fdText(14, FontWeight.w700, Colors.white, height: 1.35),
            ),
            const SizedBox(height: 14),
            HardButton(label: l.commonRetry, onPressed: tracked('map_screen.retry', onRetry)),
          ],
        ),
      ),
    );
  }
}

/// The map itself, and the card of the pin last tapped over it.
class _UniversityMap extends ConsumerStatefulWidget {
  const _UniversityMap({required this.universities});

  final List<University> universities;

  @override
  ConsumerState<_UniversityMap> createState() => _UniversityMapState();
}

class _UniversityMapState extends ConsumerState<_UniversityMap> {
  WebViewController? _controller;
  University? _picked;
  String? _locale;

  Map<String, University> get _byId => {for (final u in widget.universities) u.id: u};

  @override
  void initState() {
    super.initState();
    // A `/map/:id` link set before the map was built.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _openPending(ref.read(pendingMapDetailProvider));
    });
  }

  void _openPending(String? id) {
    if (id == null || id.isEmpty) return;
    final u = _byId[id];
    ref.read(pendingMapDetailProvider.notifier).set(null);
    if (u != null) setState(() => _picked = u);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';
    if (locale == _locale) return;
    _locale = locale;
    _load();
  }

  @override
  void didUpdateWidget(_UniversityMap old) {
    super.didUpdateWidget(old);
    // The catalogue arrived fresh from the network: the pins follow it.
    if (old.universities.length != widget.universities.length) _load();
  }

  /// (Re)draws the page with the current pins. Where no web view can run
  /// (tests), the universities are a plain list instead.
  void _load() {
    if (WebViewPlatform.instance == null) return;
    final l = AppLocalizations.of(context);
    var c = _controller;
    if (c == null) {
      c = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(SeoulColors.mapWater)
        ..addJavaScriptChannel(
          'HangukMapChannel',
          onMessageReceived: (m) {
            final u = _byId[m.message];
            if (u != null && mounted) setState(() => _picked = u);
          },
        );
      _controller = c;
    }
    // baseUrl: the Kakao JS key's domain allowlist needs a real origin
    // (docs/runbooks/kakao.md).
    c.loadHtmlString(
      generateMapHtml(
        widget.universities,
        locale: _locale ?? 'en',
        strings: l == null ? const MapHtmlStrings() : MapHtmlStrings.of(l),
      ),
      baseUrl: 'https://hanguk.uz',
    );
  }

  @override
  Widget build(BuildContext context) {
    // A `/map/:id` link: that university's card opens.
    ref.listen<String?>(pendingMapDetailProvider, (_, id) => _openPending(id));
    final c = _controller;
    final picked = _picked;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (c != null) WebViewWidget(controller: c) else _PlainList(universities: widget.universities, onPick: (u) => setState(() => _picked = u)),
        Positioned(
          left: 10,
          right: 10,
          bottom: 10,
          child: picked == null
              ? const _Hint()
              : _PickedCard(university: picked, locale: _locale ?? 'en', onClose: () => setState(() => _picked = null)),
        ),
      ],
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return IgnorePointer(
      child: Align(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xE60A1440),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: FdColors.navRule),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Lucide(LucideIcons.mapPin, size: 14, color: FdColors.lime),
              const SizedBox(width: 6),
              Flexible(
                child: Text(l.mapPickHint, style: fdText(12, FontWeight.w700, Colors.white, height: 1.25)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The tapped pin's university: its name and city, the campus walk, its page.
class _PickedCard extends StatelessWidget {
  const _PickedCard({required this.university, required this.locale, required this.onClose});

  final University university;
  final String locale;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final u = university;
    return HardShadowBox(
      radius: 16,
      offset: 3,
      padding: const EdgeInsets.fromLTRB(14, 12, 10, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      u.nameForLocale(locale),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: fdText(16, FontWeight.w800, FdColors.ink, height: 1.2),
                    ),
                    if (u.hasRealCity) ...[
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          const Lucide(LucideIcons.mapPin, size: 12, color: FdColors.muted),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              u.location,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: fdText(12, FontWeight.w600, FdColors.muted),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              HardIconButton(
                glyph: LucideIcons.x,
                semanticLabel: MaterialLocalizations.of(context).closeButtonTooltip,
                size: 32,
                iconSize: 14,
                fill: FdColors.tint,
                onTap: tracked('map_screen.close_card', onClose),
              ),
            ],
          ),
          const SizedBox(height: 12),
          HardButton(
            label: l.mapWalkCampus,
            leading: const Lucide(LucideIcons.rotate3d, size: 18, color: FdColors.onLime),
            onPressed: tracked('map_screen.walk_campus', () => context.push('/walkaround/${u.id}', extra: u)),
          ),
          const SizedBox(height: 8),
          HardButton(
            label: l.mapOpenUniversity,
            fill: FdColors.card,
            foreground: FdColors.ink,
            onPressed: tracked('map_screen.open_university', () => context.push('/university/${u.id}')),
          ),
        ],
      ),
    );
  }
}

/// The universities as a list, where the map cannot be drawn.
class _PlainList extends StatelessWidget {
  const _PlainList({required this.universities, required this.onPick});

  final List<University> universities;
  final ValueChanged<University> onPick;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 120),
      itemCount: universities.length,
      itemBuilder: (context, i) {
        final u = universities[i];
        return GestureDetector(
          onTap: tracked('map_screen.list_pick', () => onPick(u)),
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(u.nameForLocale(locale), style: fdText(14, FontWeight.w700, Colors.white)),
          ),
        );
      },
    );
  }
}
