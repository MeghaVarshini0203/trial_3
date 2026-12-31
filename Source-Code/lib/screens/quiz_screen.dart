import 'package:material_ui/material_ui.dart';

import '../providers/cashora_progress_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/responsive_layout.dart';

class _QuizQuestion {
  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class QuizScreen extends StatelessWidget {
  const QuizScreen({
    super.key,
    required this.progress,
  });

  final CashoraProgressController progress;

  static const List<_QuizQuestion> _questions = [
    _QuizQuestion(
      question: 'What should you do if the ATM card slot feels loose or bulky?',
      options: [
        'Push the card in harder',
        'Cancel and use another trusted ATM',
        'Ask a stranger nearby to check it',
      ],
      correctIndex: 1,
      explanation:
          'A loose or bulky bezel can indicate a card skimmer. Walk away and report it to the bank.',
    ),
    _QuizQuestion(
      question: 'What is the safest way to enter your PIN at an ATM?',
      options: [
        'Cover the keypad with your free hand',
        'Say the digits softly to remember them',
        'Enter it quickly without looking',
      ],
      correctIndex: 0,
      explanation:
          'Shielding the keypad blocks both shoulder surfers and hidden pinhole cameras.',
    ),
    _QuizQuestion(
      question: 'If an ATM retains your card, what should you do first?',
      options: [
        'Leave the kiosk and wait until tomorrow',
        'Accept help from a stranger offering a phone',
        'Contact your bank via the official app or helpline to block the card',
      ],
      correctIndex: 2,
      explanation:
          'Immediately freeze or block your card using your bank’s official app or verified helpline.',
    ),
  ];

  void _selectAnswer(int qIndex, int optIndex) {
    final updated = Map<int, int>.from(progress.quizAnswers)
      ..[qIndex] = optIndex;
    var score = 0;
    for (var i = 0; i < _questions.length; i++) {
      if (updated[i] == _questions[i].correctIndex) {
        score++;
      }
    }
    progress.updateQuizState(updated, score);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: progress,
      builder: (context, _) {
        final selectedAnswers = progress.quizAnswers;
        final allAnswered = selectedAnswers.length == _questions.length;

        return Scaffold(
          appBar: AppBar(
            title: const Text('ATM Safety Quiz'),
            actions: [
              if (selectedAnswers.isNotEmpty)
                TextButton(
                  onPressed: progress.resetQuiz,
                  child: const Text(
                    'Retake',
                    style: TextStyle(color: AppColors.white),
                  ),
                ),
            ],
          ),
          body: ResponsiveLayout(
            builder: (context, _) {
              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  if (allAnswered)
                    CashoraCard(
                      color: colors.secondary.withValues(alpha: 0.12),
                      child: Row(
                        children: [
                          Icon(
                            Icons.verified_outlined,
                            color: colors.secondary,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Score: ${progress.quizScore} / ${_questions.length} correct',
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (allAnswered) const SizedBox(height: 12),
                  for (var qIndex = 0; qIndex < _questions.length; qIndex++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _buildQuestionCard(
                        context,
                        qIndex,
                        _questions[qIndex],
                        selectedAnswers[qIndex],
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
    int qIndex,
    _QuizQuestion item,
    int? selected,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return CashoraCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Question ${qIndex + 1}',
            style: theme.textTheme.labelMedium?.copyWith(color: colors.secondary),
          ),
          const SizedBox(height: 4),
          Text(item.question, style: theme.textTheme.titleSmall),
          const SizedBox(height: 10),
          for (var optIndex = 0; optIndex < item.options.length; optIndex++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _selectAnswer(qIndex, optIndex),
                  style: OutlinedButton.styleFrom(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    backgroundColor: selected == optIndex
                        ? colors.secondary.withValues(alpha: 0.14)
                        : null,
                    side: BorderSide(
                      color: selected == optIndex
                          ? colors.secondary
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
                color: (selected == item.correctIndex
                        ? colors.secondary
                        : colors.error)
                    .withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${selected == item.correctIndex ? "Correct" : "Review"}: ${item.explanation}',
                style: theme.textTheme.bodySmall,
              ),
            ),
          if (selected != null && qIndex == _questions.length - 1) ...[
            const SizedBox(height: 12),
            CashoraSecondaryButton(
              label: 'Reset Answers',
              icon: Icons.refresh,
              expand: true,
              onPressed: progress.resetQuiz,
            ),
          ],
        ],
      ),
    );
  }
}
