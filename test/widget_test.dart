// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_primary_button.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:bac_nafa/app/app.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: BacNafaApp()));

    expect(find.text('BacNafa'), findsOneWidget);
  });

  testWidgets(
    'Interactive widgets tolerate hover transitions without throwing',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                AppPrimaryButton(text: 'Hover me', onPressed: () {}),
                AppCardPremium(onTap: () {}, child: const Text('Card')),
              ],
            ),
          ),
        ),
      );

      final primaryButton = find.byType(AppPrimaryButton);
      final card = find.byType(AppCardPremium);

      final primaryButtonCenter = tester.getCenter(primaryButton);
      final cardCenter = tester.getCenter(card);

      await tester.sendEventToBinding(
        PointerEnterEvent(position: primaryButtonCenter),
      );
      await tester.pump();

      await tester.sendEventToBinding(
        PointerExitEvent(position: primaryButtonCenter),
      );
      await tester.pump();

      await tester.sendEventToBinding(PointerEnterEvent(position: cardCenter));
      await tester.pump();

      await tester.sendEventToBinding(PointerExitEvent(position: cardCenter));
      await tester.pump();

      expect(tester.takeException(), isNull);
    },
  );
}
