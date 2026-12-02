import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hanguk_ish/features/worker/coins/buy_pyols.dart';

import '../../helpers/worker_harness.dart';

void main() {
  testWidgets('«Puyl olish»: no payment details or links (store rules), only puyl and the invite code',
      (tester) async {
    final container = workerContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(workerHarness(
      container,
      Scaffold(body: Builder(builder: (context) => TextButton(onPressed: () => showBuyPyolsSheet(context), child: const Text('open')))),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Puyl olish'), findsOneWidget);
    expect(find.textContaining('DEMO01'), findsOneWidget);
    for (final banned in ['Demo Bank', 'KakaoPay', 'Toss', 'Bank', 'http', 't.me', 'Telegram']) {
      expect(find.textContaining(banned), findsNothing, reason: banned);
    }
  });

  testWidgets('«Puyl olish» on the phone: nothing to buy, only the free ways (2026-12-02)', (tester) async {
    final container = workerContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(workerHarness(
      container,
      Scaffold(body: Builder(builder: (context) => TextButton(onPressed: () => showBuyPyolsSheet(context), child: const Text('open')))),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Puylni bepul oling'), findsOneWidget);
    for (final banned in ['₩', 'sotib', 'karta', "to'lov"]) {
      expect(find.textContaining(banned), findsNothing, reason: banned);
    }
  });
}
