import 'package:material_ui/material_ui.dart';

import '../models/quiz_question.dart';
import '../providers/cashora_progress_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/responsive_layout.dart';
import 'quiz_results_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.progress,
  });

  final CashoraProgressController progress;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  QuizDifficulty _selectedDifficulty = QuizDifficulty.beginner;

  void _selectAnswer(int questionId, int optIndex) {
    final updated = Map<int, int>.from(widget.progress.quizAnswers)
      ..[questionId] = optIndex;
    var score = 0;
    for (final q in QuizQuestion.catalog) {
      if (updated[q.id] == q.correctIndex) {
        score++;
      }
    }
    widget.progress.updateQuizState(updated, score);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.progress,
      builder: (context, _) {
        final selectedAnswers = widget.progress.quizAnswers;
        final questions = QuizQuestion.forDifficulty(_selectedDifficulty);
        final answeredInLevel = questions
            .where((q) => selectedAnswers.containsKey(q.id))
            .length;
        final levelScore = questions
            .where((q) => selectedAnswers[q.id] == q.correctIndex)
            .length;
        final levelCompleted = answeredInLevel == questions.length;
        final pct = questions.isEmpty
            ? 0
            : ((levelScore / questions.length) * 100).round();

        return Scaffold(
          appBar: AppBar(
            title: const Text('ATM Safety Quiz'),
            actions: [
              if (selectedAnswers.isNotEmpty)
                TextButton(
                  onPressed: widget.progress.resetQuiz,
                  child: const Text(
                    'Retake',
                    style: TextStyle(color: AppColors.white),
                  ),
                ),
            ],
          ),
          body: ResponsiveLayout(
            builder: (context, _) {
              return Column(
                children: [
                  SizedBox(
                    height: 54,
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                      scrollDirection: Axis.horizontal,
                      itemCount: QuizDifficulty.values.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final difficulty = QuizDifficulty.values[index];
                        return ChoiceChip(
                          label: Text(difficulty.label),
                          selected: _selectedDifficulty == difficulty,
                          onSelected: (_) {
                            setState(() => _selectedDifficulty = difficulty);
                          },
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        if (levelCompleted) ...[
                          CashoraCard(
                            color: colors.secondary.withValues(alpha: 0.12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.verified_outlined,
                                      color: colors.secondary,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        '${_selectedDifficulty.label} Score: $levelScore / ${questions.length} ($pct%)',
                                        style: theme.textTheme.titleMedium,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                CashoraPrimaryButton(
                                  label: 'View Results & Certificate',
                                  icon: Icons.workspace_premium_outlined,
                                  expand: true,
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => QuizResultsScreen(
                                          difficulty: _selectedDifficulty,
                                          questions: questions,
                                          selectedAnswers: selectedAnswers,
                                          onRetry: widget.progress.resetQuiz,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        for (var i = 0; i < questions.length; i++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: _buildQuestionCard(
                              context,
                              i + 1,
                              questions[i],
                              selectedAnswers[questions[i].id],
                            ),
                          ),
                        if (selectedAnswers.isNotEmpty)
                          CashoraSecondaryButton(
                            label: 'Reset All Answers',
                            icon: Icons.refresh,
                            expand: true,
                            onPressed: widget.progress.resetQuiz,
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildQuestionCard(
    BuildContext context,
    int displayNumber,
    QuizQuestion item,
    int? selected,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isCorrect = selected == item.correctIndex;

    return CashoraCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${item.difficulty.label} • Question $displayNumber',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.secondary,
                ),
              ),
              if (selected != null)
                Text(
                  isCorrect ? 'Correct' : 'Incorrect',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: isCorrect ? colors.secondary : AppColors.error,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(item.question, style: theme.textTheme.titleSmall),
          const SizedBox(height: 10),
          for (var optIndex = 0; optIndex < item.options.length; optIndex++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _selectAnswer(item.id, optIndex),
                  style: OutlinedButton.styleFrom(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    backgroundColor: selected == optIndex
                        ? (optIndex == item.correctIndex
                                ? colors.secondary
                                : AppColors.error)
                            .withValues(alpha: 0.14)
                        : null,
                    side: BorderSide(
                      color: selected == optIndex
                          ? (optIndex == item.correctIndex
                              ? colors.secondary
                              : AppColors.error)
                          : colors.outlineVariant,
                    ),
                  ),
                  child: Text(item.options[optIndex]),
                ),
              ),
            ),
          if (selected != null)
            Container(
              margin: const EdgeInsets.only(top: 4),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: (isCorrect ? colors.secondary : AppColors.error)
                    .withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${isCorrect ? "Correct" : "Explanation"}: ${item.explanation}',
                style: theme.textTheme.bodySmall,
              ),
            ),
        ],
      ),
    );
  }
}
