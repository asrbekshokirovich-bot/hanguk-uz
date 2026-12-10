import 'package:flutter/material.dart';

import '../../../core/analytics/app_events.dart';
import '../../../design_system/seoul_night/widgets/fd_kit.dart';
import '../../account/presentation/profile_screen.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/client_code_screen.dart';
import '../../map/presentation/map_screen.dart';
import 'visa_screen.dart';
import 'prepare_screen.dart';
import 'universities_screen.dart';
import 'widgets/app_nav.dart';
import 'widgets/fd_bottom_nav.dart';

/// The guest's app: the same places the client has — Profil, Viza,
/// Universitetlar (the round button), Tayyorgarlik and Xarita — and the
/// client's Arizam and Hujjatlar, opened from Profil, which ask a guest for
/// the client code. It opens on Universitetlar (owner's notes, 2026-12-10:
/// the universities in the middle). A page is built the first time it is
/// opened; back from Arizam or Hujjatlar goes to Profil.
class DiscoverShell extends StatefulWidget {
  const DiscoverShell({super.key, this.tab = AppTab.universities});

  /// The [AppTab] to show, from `/guest?tab=` when a pushed screen's bottom nav
  /// sends the student here.
  final int tab;

  @override
  State<DiscoverShell> createState() => _DiscoverShellState();
}

class _DiscoverShellState extends State<DiscoverShell> {
  late int _tab = widget.tab.clamp(0, AppTab.count - 1);
  late final Set<int> _built = {_tab};

  /// The route this shell is shown under ('/guest', or a deep link's), so the
  /// analytics name the screen "<route>#<tab>".
  String _route = '/guest';
  bool _told = false;

  @override
  void initState() {
    super.initState();
    kAppTabRequest.addListener(_onTabRequest);
  }

  @override
  void dispose() {
    kAppTabRequest.removeListener(_onTabRequest);
    super.dispose();
  }

  /// A tab asked for from a screen over this home: it opens even when the
  /// URL's `?tab=` stayed the same (see [kAppTabRequest]).
  void _onTabRequest() {
    final tab = kAppTabRequest.value?.tab;
    if (tab != null && mounted) _go(tab.clamp(0, AppTab.count - 1));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context)?.settings.name;
    if (!_told || (route != null && route != _route)) {
      _told = true;
      _route = route ?? _route;
      AppEvents.tabChanged(_route, _names[_tab], initial: true);
    }
  }

  @override
  void didUpdateWidget(DiscoverShell old) {
    super.didUpdateWidget(old);
    if (old.tab != widget.tab) _go(widget.tab.clamp(0, AppTab.count - 1));
  }

  static const _names = ['universities', 'prepare', 'home', 'application', 'documents', 'profile', 'map'];

  void _go(int tab) => setState(() {
    if (tab != _tab) {
      AppEvents.tabChanged(_route, _names[tab]);
      // The code's cells in a tab left behind keep no keyboard up.
      FocusManager.instance.primaryFocus?.unfocus();
    }
    _built.add(tab);
    _tab = tab;
  });

  Widget _page(int tab) {
    if (!_built.contains(tab)) return const SizedBox.shrink();
    return switch (tab) {
      AppTab.universities => const UniversitiesScreen(),
      AppTab.prepare => const PrepareScreen(),
      AppTab.home => VisaScreen(embedded: true, active: _tab == AppTab.home),
      AppTab.profile => ProfileScreen(onOpen: _go),
      AppTab.map => const MapScreen(),
      // Arizam and Hujjatlar ask a guest for the client code, as in the Play
      // version (owner, 2026-11-09: «Ariza yo'li» / «Hujjatlar ro'yxati»
      // taken back out).
      _ => ClientCodeScreen(embedded: true, notice: AppLocalizations.of(context)!.fdNavNeedsClientCode),
    };
  }

  @override
  Widget build(BuildContext context) {
    // The nav steps aside for the keyboard (see keyboardOpen).
    final hideNav = keyboardOpen(context);
    // Arizam and Hujjatlar open from Profil: back goes there.
    final fromProfile = _tab == AppTab.application || _tab == AppTab.documents;
    return PopScope(
      canPop: !fromProfile,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && fromProfile) _go(AppTab.profile);
      },
      child: Scaffold(
      backgroundColor: Colors.transparent,
      body: FdPage(
        child: IndexedStack(index: _tab, children: [for (var i = 0; i < AppTab.count; i++) _page(i)]),
      ),
      bottomNavigationBar: hideNav ? null : AppNav(current: _tab, onLocal: _go),
      floatingActionButton: hideNav ? null : AppNavOrb(current: _tab, onLocal: _go),
      floatingActionButtonLocation: kFdNavOrbLocation,
      ),
    );
  }
}
