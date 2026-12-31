import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cashora/models/safety_module.dart';
import 'package:cashora/providers/cashora_progress_controller.dart';
import 'package:cashora/screens/modules_screen.dart';
import 'package:cashora/theme/app_theme.dart';

void main() {
  testWidgets(
    'ModulesScreen displays detailed ATM safety modules with explanation and example',
    (tester) async {
      final controller = CashoraProgressController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: ModulesScreen(progress: controller),
        ),
      );

      expect(SafetyModule.catalog.length, 7);
      expect(find.text('ATM Safety Fundamentals'), findsOneWidget);
      expect(find.text('Preparation Before Visiting an ATM'), findsOneWidget);

      await tester.tap(find.text('ATM Safety Fundamentals'));
      await tester.pumpAndSettle();

      expect(find.text('Explanation'), findsOneWidget);
      expect(find.text('Case Study'), findsOneWidget);
      expect(find.text('Practical Activity'), findsOneWidget);
      expect(find.text('Verified Indian Banking Guidance'), findsOneWidget);
      expect(find.text('Actionable Steps'), findsOneWidget);
      expect(find.textContaining('Example:'), findsOneWidget);
      expect(controller.exploredModulesCount, 1);

      await tester.ensureVisible(find.text('Got it'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Safe Transactions'),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text('Safe Transactions'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Safe Transactions'));
      await tester.pumpAndSettle();

      expect(find.text('Safe Transactions & Completion'), findsOneWidget);
      expect(find.text('ATM Safety Fundamentals'), findsNothing);
    },
  );
}
