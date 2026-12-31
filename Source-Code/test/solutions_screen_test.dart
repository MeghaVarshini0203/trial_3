import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/app.dart';
import 'package:cashora/models/atm_solution.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({
      'cashora_onboarding_completed': true,
    });
  });

  testWidgets(
    'SolutionsScreen opens from Dashboard and tracks step-by-step progress',
    (tester) async {
      await tester.pumpWidget(
        const CashoraApp(showSplash: false, requireAuth: false),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('ATM Issue Solutions'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text('ATM Issue Solutions'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ATM Issue Solutions'));
      await tester.pumpAndSettle();

      expect(AtmSolution.catalog.length, 6);
      expect(find.text('Step-by-Step Solutions'), findsOneWidget);
      expect(find.text('Cash Not Received'), findsOneWidget);
      expect(find.text('Incorrect Cash Dispensed'), findsOneWidget);
      expect(find.text('Retained Card'), findsOneWidget);

      await tester.tap(find.text('Cash Not Received'));
      await tester.pumpAndSettle();

      expect(find.text('Action Progress'), findsOneWidget);
      expect(find.text('0 / 5'), findsOneWidget);

      await tester.tap(find.byType(CheckboxListTile).first);
      await tester.pumpAndSettle();

      expect(find.text('1 / 5'), findsOneWidget);

      await tester.tap(find.text('Reset'));
      await tester.pumpAndSettle();

      expect(find.text('0 / 5'), findsOneWidget);
    },
  );
}
