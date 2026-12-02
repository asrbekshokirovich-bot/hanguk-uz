@Tags(['appstore'])
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hanguk_ish/app/worker_app.dart';
import 'package:hanguk_ish/features/worker/settings/app_language.dart';

import '../helpers/fonts.dart';
import '../helpers/phone.dart';
import '../helpers/worker_harness.dart';

/// The App Store's 6.7-inch iPhone: 430×932 points at 3× = 1290×2796 pixels,
/// with the Dynamic Island's 59 pt status bar and the 34 pt home indicator.
const _iphone = TestPhone('appstore', Size(430, 932), top: 59, bottom: 34, dpr: 3);

/// The screens for the App Store page (2026-12-02), with the demo data, in
/// the listing's languages: build/appstore/<language>/<n>-<screen>.png.
void main() {
  setUpAll(loadHiFonts);

  final screens = {
    '1-jobs': WorkerRoutes.jobs,
    '2-me': WorkerRoutes.me,
    '3-my-jobs': WorkerRoutes.myJobs,
    '4-map': WorkerRoutes.map,
    '5-shift': WorkerRoutes.shift('demo-1'),
  };

  for (final language in [AppLanguage.en, AppLanguage.ru, AppLanguage.ko, AppLanguage.uz]) {
    for (final entry in screens.entries) {
      testWidgets('App Store ${entry.key} — ${language.code}', (tester) async {
        usePhone(tester, _iphone);
        final container = appContainer(language: language, location: entry.value);
        addTearDown(container.dispose);
        await tester.pumpWidget(appHarness(container));
        await tester.pumpAndSettle();
        final solid = debugDisableShadows;
        debugDisableShadows = false;
        try {
          for (final view in tester.binding.renderViews) {
            void visit(RenderObject object) {
              object.markNeedsPaint();
              object.visitChildren(visit);
            }

            visit(view);
          }
          await tester.pump();
          final boundary = tester.renderObject<RenderRepaintBoundary>(find.byKey(screenKey));
          await tester.runAsync(() async {
            final image = await boundary.toImage(pixelRatio: _iphone.dpr);
            expect([image.width, image.height], [1290, 2796]);
            final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
            image.dispose();
            final file = File('build/appstore/${language.code}/${entry.key}.png');
            await file.parent.create(recursive: true);
            await file.writeAsBytes(bytes!.buffer.asUint8List());
          });
        } finally {
          debugDisableShadows = solid;
        }
      });
    }
  }
}
