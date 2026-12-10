import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/analytics/tracked.dart';
import '../../../design_system/seoul_night/widgets/fd_kit.dart';
import '../../../design_system/seoul_night/widgets/hard_shadow.dart';
import '../../../design_system/seoul_night/widgets/lucide.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/data/auth_repository.dart' show signedInProvider, studentFullNameProvider;
import '../../discover/presentation/widgets/app_nav.dart';
import '../../entry/presentation/country_sheet.dart';
import '../../entry/presentation/language_sheet.dart';
import '../../university_choices/presentation/university_choices_screen.dart' show kUniversityChoicesPath;

/// «Profil», the personal cabinet (owner's notes, 2026-12-10: "Shaxsiy
/// kabinet"): who is signed in, the student's own pages — Arizam, Hujjatlar,
/// the university choice — and the settings. A guest sees the same page with
/// a way to sign in with the client code; Arizam and Hujjatlar ask for it.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key, required this.onOpen});

  /// Opens another of the home's pages ([AppTab.application],
  /// [AppTab.documents]) in the shell.
  final ValueChanged<int> onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final signedIn = ref.watch(signedInProvider);
    final name = signedIn ? ref.watch(studentFullNameProvider).value : null;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 24),
        children: [
          Text(l.fdNavProfile, style: fdText(22, FontWeight.w800, FdColors.onPage, letterSpacing: -0.44)),
          const SizedBox(height: 14),
          _Header(signedIn: signedIn, name: name, onSignIn: () => onOpen(AppTab.application)),
          const SizedBox(height: 22),
          FdSectionLabel(l.profileSectionStudy),
          const SizedBox(height: 8),
          _Group(
            children: [
              _Row(
                glyph: LucideIcons.clipboardList,
                title: l.fdNavApplication,
                subtitle: l.profileApplicationHint,
                locked: !signedIn,
                onTap: tracked('profile.application', () => onOpen(AppTab.application)),
              ),
              _Row(
                glyph: LucideIcons.fileText,
                title: l.fdNavDocuments,
                subtitle: l.profileDocumentsHint,
                locked: !signedIn,
                onTap: tracked('profile.documents', () => onOpen(AppTab.documents)),
              ),
              if (signedIn)
                _Row(
                  glyph: LucideIcons.graduationCap,
                  title: l.ucTitle,
                  onTap: tracked('profile.university_choices', () => context.push(kUniversityChoicesPath)),
                ),
            ],
          ),
          const SizedBox(height: 22),
          FdSectionLabel(l.profileSectionSettings),
          const SizedBox(height: 8),
          _Group(
            children: [
              _Row(
                glyph: LucideIcons.bell,
                title: l.homeNotifications,
                onTap: tracked('profile.notifications', () => context.push('/notifications')),
              ),
              _Row(
                glyph: LucideIcons.languages,
                title: l.entryLanguageLabel,
                onTap: tracked('profile.language', () => showLanguageSheet(context, ref)),
              ),
              _Row(
                glyph: LucideIcons.mapPin,
                title: l.countryLabel,
                onTap: tracked('profile.country', () => showCountrySheet(context, ref)),
              ),
              if (signedIn)
                _Row(
                  glyph: LucideIcons.lock,
                  title: l.accountTitle,
                  onTap: tracked('profile.account', () => context.push('/account')),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The card at the top: the student's initial and name, or, for a guest,
/// what the client code gives and the button that asks for it.
class _Header extends StatelessWidget {
  const _Header({required this.signedIn, required this.name, required this.onSignIn});

  final bool signedIn;
  final String? name;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final shown = name?.trim() ?? '';
    final initial = shown.isEmpty ? null : shown.characters.first.toUpperCase();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: FdColors.ink, width: 1.5),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [FdColors.blue, FdColors.blueDeep],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: FdColors.lime,
                  shape: BoxShape.circle,
                  border: Border.all(color: FdColors.ink, width: 1.5),
                ),
                child: initial == null
                    ? const Lucide(LucideIcons.userRound, size: 24, color: FdColors.onLime)
                    : Text(initial, style: fdText(22, FontWeight.w800, FdColors.onLime)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      signedIn ? (shown.isEmpty ? l.profileStudent : shown) : l.profileGuestTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: fdText(17, FontWeight.w800, Colors.white, height: 1.2),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      signedIn ? l.profileStudent : l.guestModeEyebrow,
                      style: fdText(12, FontWeight.w700, FdColors.onNavyMuted),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (!signedIn) ...[
            const SizedBox(height: 12),
            Text(l.profileGuestBody, style: fdText(13, FontWeight.w600, Colors.white, height: 1.35)),
            const SizedBox(height: 14),
            HardButton(label: l.prepGuestSignIn, onPressed: tracked('profile.sign_in', onSignIn)),
          ],
        ],
      ),
    );
  }
}

/// A white card holding rows, a hairline between them.
class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return HardShadowBox(
      radius: 16,
      offset: 3,
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const Divider(height: 1, thickness: 1, indent: 60, color: FdColors.tint),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// One row: an icon tile, the title (and a line under it), and a chevron, or
/// a lock for a guest.
class _Row extends StatelessWidget {
  const _Row({required this.glyph, required this.title, required this.onTap, this.subtitle, this.locked = false});

  final LucideGlyph glyph;
  final String title;
  final String? subtitle;
  final bool locked;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: title,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: tracked('profile.row', onTap),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: FdColors.tint, borderRadius: BorderRadius.circular(10)),
                child: Lucide(glyph, size: 17, color: FdColors.ink),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: fdText(15, FontWeight.w800, FdColors.ink)),
                    if (subtitle case final s?) ...[
                      const SizedBox(height: 2),
                      Text(s, style: fdText(12, FontWeight.w600, FdColors.muted)),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Lucide(locked ? LucideIcons.lock : LucideIcons.chevronRight, size: 16, color: FdColors.muted),
            ],
          ),
        ),
      ),
    );
  }
}
