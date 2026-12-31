import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cashora/models/fraud_threat.dart';
import 'package:cashora/screens/fraud_awareness_screen.dart';
import 'package:cashora/theme/app_theme.dart';

void main() {
  testWidgets(
    'FraudAwarenessScreen lists all 6 threats, filters by severity, and shows warning signs & prevention tips',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const FraudAwarenessScreen(),
        ),
      );

      expect(FraudThreat.catalog.length, 6);
      expect(find.text('Card Trapping'), findsOneWidget);
      expect(find.text('Card Skimming'), findsOneWidget);
      expect(find.text('Shoulder Surfing'), findsOneWidget);

      await tester.tap(find.text('Card Trapping'));
      await tester.pumpAndSettle();

      expect(find.text('Warning Signs'), findsOneWidget);
      expect(find.text('Prevention Tips'), findsOneWidget);

      await tester.ensureVisible(find.text('Got it'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(ChoiceChip, 'High Risk'));
      await tester.pumpAndSettle();

      expect(find.text('Shoulder Surfing'), findsOneWidget);
      expect(find.text('ATM & Banking Phishing'), findsOneWidget);
      expect(find.text('Card Trapping'), findsNothing);
    },
  );
}
