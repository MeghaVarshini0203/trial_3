import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cashora/models/quiz_question.dart';
import 'package:cashora/providers/cashora_progress_controller.dart';
import 'package:cashora/screens/activities_screen.dart';
import 'package:cashora/screens/quiz_screen.dart';
import 'package:cashora/theme/app_theme.dart';

void main() {
  test('QuizQuestion catalog contains 100+ questions across all levels', () {
    expect(QuizQuestion.catalog.length, greaterThanOrEqualTo(100));
    expect(QuizQuestion.forDifficulty(QuizDifficulty.beginner).length, greaterThanOrEqualTo(30));
    expect(QuizQuestion.forDifficulty(QuizDifficulty.intermediate).length, greaterThanOrEqualTo(30));
    expect(QuizQuestion.forDifficulty(QuizDifficulty.advanced).length, greaterThanOrEqualTo(30));
    expect(QuizQuestion.dailyQuestions(DateTime(2026, 12, 31)).length, 5);
  });

  testWidgets('QuizScreen supports Timed Quiz and Daily Quiz modes', (
    tester,
  ) async {
    final controller = CashoraProgressController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: QuizScreen(progress: controller),
      ),
    );

    await tester.tap(find.widgetWithText(ChoiceChip, 'Timed Quiz'));
    await tester.pumpAndSettle();

    expect(find.text('Time Remaining'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Daily Quiz'));
    await tester.pumpAndSettle();

    expect(find.text('Time Remaining'), findsNothing);
  });

  testWidgets('ActivitiesScreen validates interactive ATM safety drills', (
    tester,
  ) async {
    String? completedId;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: ActivitiesScreen(
          onActivityCompleted: (id) => completedId = id,
        ),
      ),
    );

    expect(find.text('Spot the Skimmer Drill'), findsOneWidget);
    await tester.tap(
      find.text('Cancel, walk away, and report the ATM ID to the bank'),
    );
    await tester.pumpAndSettle();

    expect(completedId, 'act_skimmer');
    expect(find.textContaining('Never insert a card into a loose'), findsOneWidget);
  });
}
