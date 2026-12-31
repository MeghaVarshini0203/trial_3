import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cashora/models/quiz_question.dart';
import 'package:cashora/screens/quiz_results_screen.dart';
import 'package:cashora/theme/app_theme.dart';

void main() {
  testWidgets(
    'QuizResultsScreen displays score, percentage, answer review, retry, and downloads certificate',
    (tester) async {
      final tempDir = Directory.systemTemp.createTempSync('cashora_cert_');
      addTearDown(() {
        if (tempDir.existsSync()) {
          tempDir.deleteSync(recursive: true);
        }
      });

      final questions = QuizQuestion.forDifficulty(
        QuizDifficulty.beginner,
      ).take(3).toList();
      // 2 correct, 1 incorrect
      final answers = <int, int>{
        questions[0].id: questions[0].correctIndex,
        questions[1].id: questions[1].correctIndex,
        questions[2].id: 0,
      };
      var retried = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: QuizResultsScreen(
            difficulty: QuizDifficulty.beginner,
            questions: questions,
            selectedAnswers: answers,
            onRetry: () => retried = true,
            certificateOutputDir: tempDir,
          ),
        ),
      );

      expect(find.text('Score: 2 / 3 (67%)'), findsOneWidget);
      expect(find.text('Correct: 2'), findsOneWidget);
      expect(find.text('Incorrect: 1'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Megha');
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Download Certificate (SVG)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Download Certificate (SVG)'));
      await tester.pumpAndSettle();

      final certFile = File(
        '${tempDir.path}${Platform.pathSeparator}cashora_certificate_beginner.svg',
      );
      expect(certFile.existsSync(), isTrue);
      final content = certFile.readAsStringSync();
      expect(content, contains('Megha'));
      expect(content, contains('Score: 2 / 3 (67%)'));
      expect(find.textContaining('Saved:'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Answer Review'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Answer Review'), findsOneWidget);
      expect(
        find.textContaining('Bank-branch ATMs have better lighting'),
        findsOneWidget,
      );

      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Retry Quiz'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text('Retry Quiz'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Retry Quiz'));
      await tester.pumpAndSettle();

      expect(retried, isTrue);
    },
  );
}
