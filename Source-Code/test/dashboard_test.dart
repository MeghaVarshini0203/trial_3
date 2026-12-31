import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({
      'cashora_onboarding_completed': true,
    });
  });

  testWidgets(
    'Dashboard search bar filters topics and clears results',
    (tester) async {
      await tester.pumpWidget(
        const CashoraApp(showSplash: false, requireAuth: false),
      );
      await tester.pumpAndSettle();

      expect(find.text('Your Safety Progress'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Daily Safety Tip'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Daily Safety Tip'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'skimming');
      await tester.pumpAndSettle();

      expect(find.text('Inspecting the ATM & Card Reader'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();

      expect(find.text('Inspecting the ATM & Card Reader'), findsNothing);
    },
  );

  testWidgets(
    'Dashboard Next Tip cycles tips and category tap filters Modules',
    (tester) async {
      await tester.pumpWidget(
        const CashoraApp(showSplash: false, requireAuth: false),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.textContaining('Always tug gently on the card reader bezel'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        find.textContaining('Always tug gently on the card reader bezel'),
        findsOneWidget,
      );

      await tester.ensureVisible(find.text('Next Tip'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next Tip'));
      await tester.pumpAndSettle();

      expect(
        find.textContaining('Cup your free hand over the keypad'),
        findsOneWidget,
      );

      await tester.scrollUntilVisible(
        find.text('PIN Protection'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('PIN Protection'));
      await tester.pumpAndSettle();

      expect(find.text('PIN Privacy & Shoulder Surfing'), findsOneWidget);
      expect(find.text('Safe Surroundings & Timing'), findsNothing);
    },
  );
}
