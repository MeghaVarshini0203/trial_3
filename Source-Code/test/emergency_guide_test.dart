import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/app.dart';
import 'package:cashora/models/emergency_guide.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({
      'cashora_onboarding_completed': true,
    });
  });

  testWidgets(
    'EmergencyGuideScreen opens from Dashboard, enforces zero-credential rule, and shows Indian channels',
    (tester) async {
      await tester.pumpWidget(
        const CashoraApp(showSplash: false, requireAuth: false),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Emergency Guide'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text('Emergency Guide'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Emergency Guide'));
      await tester.pumpAndSettle();

      expect(EmergencyScenario.scenarios.length, 4);
      expect(ReportingChannel.indianChannels.length, 5);
      expect(find.text('Zero Sensitive Data Rule'), findsOneWidget);
      expect(find.text('Suspected ATM Fraud'), findsOneWidget);
      expect(find.byType(TextField), findsNothing);

      await tester.tap(find.text('Suspected ATM Fraud'));
      await tester.pumpAndSettle();

      expect(find.text('Immediate Actions'), findsOneWidget);
      expect(find.text('Bank-Contact Guidance'), findsOneWidget);

      await tester.ensureVisible(find.text('Got it'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('1930 (24x7 Toll-Free)'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text('1930 (24x7 Toll-Free)'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('https://cybercrime.gov.in'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text('https://cybercrime.gov.in'), findsOneWidget);
    },
  );
}
