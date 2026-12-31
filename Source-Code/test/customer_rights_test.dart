import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/app.dart';
import 'package:cashora/models/customer_right.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({
      'cashora_onboarding_completed': true,
    });
  });

  testWidgets(
    'CustomerRightsScreen opens from Dashboard and displays RBI references & dates',
    (tester) async {
      await tester.pumpWidget(
        const CashoraApp(showSplash: false, requireAuth: false),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Customer Rights (RBI)'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text('Customer Rights (RBI)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Customer Rights (RBI)'));
      await tester.pumpAndSettle();

      expect(CustomerRight.catalog.length, 6);
      expect(find.text('Indian Banking Customer Rights'), findsOneWidget);
      expect(
        find.text('Failed ATM Transactions (T + 5 Days)'),
        findsOneWidget,
      );

      await tester.tap(find.text('Failed ATM Transactions (T + 5 Days)'));
      await tester.pumpAndSettle();

      expect(find.text('Official RBI Reference'), findsOneWidget);
      expect(find.textContaining('RBI/2019-20/67'), findsOneWidget);
      expect(
        find.text('Date: September 20, 2019 (Effective October 15, 2019)'),
        findsOneWidget,
      );
      expect(find.textContaining('https://www.rbi.org.in'), findsOneWidget);
    },
  );
}
