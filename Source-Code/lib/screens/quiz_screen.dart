import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/quiz_question.dart';
import '../providers/cashora_progress_controller.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/responsive_layout.dart';
import 'quiz_results_screen.dart';

enum _QuizMode { standard, timed, daily }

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
  _QuizMode _mode = _QuizMode.standard;
  Timer? _timer;
  int _secondsRemaining = 180;
  bool _timeExpired = false;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() {
      _secondsRemaining = 180;
      _timeExpired = false;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining <= 1) {
        timer.cancel();
        setState(() {
          _secondsRemaining = 0;
          _timeExpired = true;
        });
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  void _setMode(_QuizMode mode) {
    if (_mode == mode) return;
    _timer?.cancel();
    setState(() {
      _mode = mode;
      _timeExpired = false;
    });
    if (mode == _QuizMode.timed) {
      _startTimer();
    }
  }

  void _selectAnswer(int questionId, int optIndex) {
    if (_mode == _QuizMode.timed && _timeExpired) return;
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

  String _formatTimer(int seconds) {
    final mins = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.progress,
      builder: (context, _) {
        final selectedAnswers = widget.progress.quizAnswers;
        final questions = _mode == _QuizMode.daily
            ? QuizQuestion.dailyQuestions(DateTime.now())
            : QuizQuestion.forDifficulty(_selectedDifficulty);
        final answeredInLevel = questions
            .where((q) => selectedAnswers.containsKey(q.id))
            .length;
        final levelScore = questions
            .where((q) => selectedAnswers[q.id] == q.correctIndex)
            .length;
        final levelCompleted =
            questions.isNotEmpty &&
            (answeredInLevel == questions.length || _timeExpired);
        final pct = questions.isEmpty
            ? 0
            : ((levelScore / questions.length) * 100).round();

        return Scaffold(
          appBar: AppBar(
            title: const Text('ATM Safety Quiz'),
            actions: [
              IconButton(
                tooltip: 'Learning Activities',
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.activities),
                icon: const Icon(Icons.extension_outlined),
              ),
              if (selectedAnswers.isNotEmpty)
                TextButton(
                  onPressed: () {
                    widget.progress.resetQuiz();
                    if (_mode == _QuizMode.timed) {
                      _startTimer();
                    }
                  },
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
                    height: 52,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 4),
                      scrollDirection: Axis.horizontal,
                      children: [
                        ChoiceChip(
                          label: const Text('Standard'),
                          selected: _mode == _QuizMode.standard,
                          onSelected: (_) => _setMode(_QuizMode.standard),
                        ),
                        const SizedBox(width: 8),
                        ChoiceChip(
                          label: const Text('Timed Quiz'),
                          selected: _mode == _QuizMode.timed,
                          onSelected: (_) => _setMode(_QuizMode.timed),
                        ),
                        const SizedBox(width: 8),
                        ChoiceChip(
                          label: const Text('Daily Quiz'),
                          selected: _mode == _QuizMode.daily,
                          onSelected: (_) => _setMode(_QuizMode.daily),
                        ),
                        const SizedBox(width: 12),
                        if (_mode != _QuizMode.daily)
                          for (final difficulty in QuizDifficulty.values) ...[
                            ChoiceChip(
                              label: Text(difficulty.label),
                              selected: _selectedDifficulty == difficulty,
                              onSelected: (_) {
                                setState(
                                  () => _selectedDifficulty = difficulty,
                                );
                              },
                            ),
                            const SizedBox(width: 8),
                          ],
                      ],
                    ),
                  ),
                  if (_mode == _QuizMode.timed)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
                      child: CashoraCard(
                        color: (_secondsRemaining <= 30
                                ? AppColors.error
                                : colors.secondary)
                            .withValues(alpha: 0.10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _timeExpired ? 'Time Up!' : 'Time Remaining',
                              style: theme.textTheme.titleSmall,
                            ),
                            Text(
                              _formatTimer(_secondsRemaining),
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: _secondsRemaining <= 30
                                    ? AppColors.error
                                    : colors.secondary,
                              ),
                            ),
                          ],
                        ),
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
                                        '${_mode == _QuizMode.daily ? "Daily" : _selectedDifficulty.label} Score: $levelScore / ${questions.length} ($pct%)',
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
              Expanded(
                child: Text(
                  '${item.difficulty.label}${item.isScenario ? " • Scenario" : ""} • Question $displayNumber',
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.secondary,
                  ),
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
