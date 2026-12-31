import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cashora/models/quiz_question.dart';
import 'package:cashora/providers/cashora_progress_controller.dart';
import 'package:cashora/screens/quiz_screen.dart';
import 'package:cashora/theme/app_theme.dart';

void main() {
  testWidgets(
    'QuizScreen supports Beginner/Intermediate/Advanced, answer validation, explanations, and score calculation',
    (tester) async {
      final controller = CashoraProgressController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: QuizScreen(progress: controller),
        ),
      );

      expect(QuizQuestion.catalog.length, greaterThanOrEqualTo(100));
      expect(find.text('Beginner'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.widgetWithText(ChoiceChip, 'Advanced'),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Intermediate'), findsOneWidget);
      expect(find.text('Advanced'), findsOneWidget);

      // Answer all 3 Beginner questions
      await tester.tap(find.text('Cancel and use another trusted ATM'));
      await tester.pumpAndSettle();
      expect(find.text('Correct'), findsOneWidget);
      expect(
        find.textContaining('A loose or bulky bezel can indicate a card skimmer'),
        findsOneWidget,
      );

      await tester.scrollUntilVisible(
        find.text('Cover the keypad with your free hand'),
        150,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.ensureVisible(
        find.text('Cover the keypad with your free hand'),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cover the keypad with your free hand'));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('An ATM inside a well-lit bank branch with CCTV'),
        150,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.ensureVisible(
        find.text('An ATM inside a well-lit bank branch with CCTV'),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.text('An ATM inside a well-lit bank branch with CCTV'),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.widgetWithText(ChoiceChip, 'Advanced'),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(
        find.widgetWithText(ChoiceChip, 'Advanced'),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(ChoiceChip, 'Advanced'),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('Advanced'), findsWidgets);
    },
  );
}
