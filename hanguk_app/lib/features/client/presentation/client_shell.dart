import 'package:flutter/material.dart';

import '../../../core/analytics/app_events.dart';
import '../../../core/analytics/tracked.dart';
import '../../../design_system/seoul_night/widgets/fd_kit.dart';
import '../../account/presentation/profile_screen.dart';
import '../../discover/presentation/visa_screen.dart';
import '../../discover/presentation/prepare_screen.dart';
import '../../discover/presentation/universities_screen.dart';
import '../../discover/presentation/widgets/app_nav.dart';
import '../../discover/presentation/widgets/fd_bottom_nav.dart';
import '../../map/presentation/map_screen.dart';
import 'client_documents_screen.dart';
import 'journey_screen.dart';

/// The signed-in student's app: the nav's Profil, Viza, Universitetlar (the
/// round button), Tayyorgarlik and Xarita, and the two pages that are the
/// student's own, Arizam and Hujjatlar, opened from Profil. It opens on
/// Arizam: the client code opens "arizangiz holati". A page is built the
/// first time it is opened; back from Arizam or Hujjatlar goes to Profil.
class ClientShell extends StatefulWidget {
  const ClientShell({super.key, this.tab = tabApplication});

  static const int tabUniversities = AppTab.universities;
  static const int tabPrepare = AppTab.prepare;
  static const int tabHome = AppTab.home;
  static const int tabApplication = AppTab.application;
  static const int tabDocuments = AppTab.documents;
  static const int tabProfile = AppTab.profile;
  static const int tabMap = AppTab.map;

  final int tab;

  @override
  State<ClientShell> createState() => _ClientShellState();
}

class _ClientShellState extends State<ClientShell> {
  late int _tab = widget.tab.clamp(0, AppTab.count - 1);
  late final Set<int> _built = {_tab};

  /// The route this shell is shown under ('/', or a deep link's), so the
  /// analytics name the screen "<route>#<tab>".
  String _route = '/';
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
  void didUpdateWidget(ClientShell old) {
    super.didUpdateWidget(old);
    if (old.tab != widget.tab) _go(widget.tab.clamp(0, AppTab.count - 1));
  }

  static const _names = ['universities', 'prepare', 'home', 'application', 'documents', 'profile', 'map'];

  void _go(int i) => setState(() {
    if (i != _tab) AppEvents.tabChanged(_route, _names[i]);
    _built.add(i);
    _tab = i;
  });

  Widget _page(int i) {
    if (!_built.contains(i)) return const SizedBox.shrink();
    return switch (i) {
      AppTab.universities => const UniversitiesScreen(),
      AppTab.prepare => const PrepareScreen(signedIn: true),
      AppTab.home => VisaScreen(embedded: true, active: _tab == AppTab.home),
      AppTab.application => JourneyScreen(onBrowse: tracked('client_shell.journey_screen_browse', () => _go(AppTab.universities))),
      AppTab.documents => const ClientDocumentsScreen(),
      AppTab.profile => ProfileScreen(onOpen: _go),
      _ => const MapScreen(),
    };
  }

  @override
  Widget build(BuildContext context) {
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
      // Both step aside for the keyboard (see keyboardOpen).
      bottomNavigationBar: keyboardOpen(context) ? null : AppNav(current: _tab, onLocal: _go),
      floatingActionButton: keyboardOpen(context) ? null : AppNavOrb(current: _tab, onLocal: _go),
      floatingActionButtonLocation: kFdNavOrbLocation,
      ),
    );
  }
}
