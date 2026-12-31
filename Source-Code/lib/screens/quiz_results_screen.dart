import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../models/quiz_question.dart';
import '../services/certificate_service.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/cashora_section_header.dart';
import '../widgets/responsive_layout.dart';

/// Displays detailed quiz results, answer review with explanations, retry
/// option, and a downloadable completion certificate.
class QuizResultsScreen extends StatefulWidget {
  const QuizResultsScreen({
    super.key,
    required this.difficulty,
    required this.questions,
    required this.selectedAnswers,
    required this.onRetry,
    this.certificateService = const CertificateService(),
    this.certificateOutputDir,
  });

  final QuizDifficulty difficulty;
  final List<QuizQuestion> questions;
  final Map<int, int> selectedAnswers;
  final VoidCallback onRetry;
  final CertificateService certificateService;
  final Directory? certificateOutputDir;

  @override
  State<QuizResultsScreen> createState() => _QuizResultsScreenState();
}

class _QuizResultsScreenState extends State<QuizResultsScreen> {
  final TextEditingController _nameController = TextEditingController();
  bool _generating = false;
  String? _savedCertificatePath;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  int get _correctCount => widget.questions
      .where((q) => widget.selectedAnswers[q.id] == q.correctIndex)
      .length;

  int get _incorrectCount => widget.questions.length - _correctCount;

  int get _percentage => widget.questions.isEmpty
      ? 0
      : ((_correctCount / widget.questions.length) * 100).round();

  Future<void> _downloadCertificate() async {
    if (_generating) return;
    setState(() => _generating = true);
    try {
      final file = await widget.certificateService.generateCertificate(
        learnerName: _nameController.text,
        difficultyLabel: widget.difficulty.label,
        score: _correctCount,
        total: widget.questions.length,
        percentage: _percentage,
        outputDirectory: widget.certificateOutputDir,
      );
      if (mounted) {
        setState(() => _savedCertificatePath = file.path);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Certificate saved to ${file.path}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _generating = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Results & Certificate')),
      body: ResponsiveLayout(
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              CashoraCard(
                color: colors.secondary.withValues(alpha: 0.10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CashoraIconBadge(icon: Icons.emoji_events_outlined),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${widget.difficulty.label} Level Results',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: colors.secondary,
                                ),
                              ),
                              Text(
                                'Score: $_correctCount / ${widget.questions.length} ($_percentage%)',
                                style: theme.textTheme.titleLarge,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        Chip(
                          avatar: const Icon(
                            Icons.check_circle,
                            size: 18,
                            color: AppColors.teal,
                          ),
                          label: Text('Correct: $_correctCount'),
                        ),
                        Chip(
                          avatar: const Icon(
                            Icons.cancel,
                            size: 18,
                            color: AppColors.error,
                          ),
                          label: Text('Incorrect: $_incorrectCount'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const CashoraSectionHeader(title: 'Completion Certificate'),
              const SizedBox(height: 10),
              CashoraCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.navy, AppColors.teal],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.workspace_premium_outlined,
                            color: AppColors.white,
                            size: 36,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'CASHORA CERTIFICATE',
                            style: TextStyle(
                              color: AppColors.tealLight,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _nameController.text.trim().isEmpty
                                ? 'Cashora Learner'
                                : _nameController.text.trim(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${widget.difficulty.label} Quiz • $_correctCount/${widget.questions.length} ($_percentage%)',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _nameController,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        labelText: 'Name on Certificate (Optional)',
                        hintText: 'Enter your display name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    CashoraPrimaryButton(
                      label: _generating
                          ? 'Generating...'
                          : 'Download Certificate (SVG)',
                      icon: Icons.download_rounded,
                      expand: true,
                      onPressed: _generating ? null : _downloadCertificate,
                    ),
                    if (_savedCertificatePath != null) ...[
                      const SizedBox(height: 8),
                      SelectableText(
                        'Saved: $_savedCertificatePath',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.secondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const CashoraSectionHeader(title: 'Answer Review'),
              const SizedBox(height: 10),
              for (var i = 0; i < widget.questions.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _buildReviewCard(
                    context,
                    i + 1,
                    widget.questions[i],
                  ),
                ),
              const SizedBox(height: 8),
              CashoraSecondaryButton(
                label: 'Retry Quiz',
                icon: Icons.refresh,
                expand: true,
                onPressed: () {
                  widget.onRetry();
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildReviewCard(
    BuildContext context,
    int number,
    QuizQuestion question,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final selectedIndex = widget.selectedAnswers[question.id];
    final isCorrect = selectedIndex == question.correctIndex;
    final accent = isCorrect ? colors.secondary : AppColors.error;

    return CashoraCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question $number',
                style: theme.textTheme.labelMedium?.copyWith(color: accent),
              ),
              Text(
                isCorrect ? 'Correct' : 'Incorrect',
                style: theme.textTheme.labelMedium?.copyWith(color: accent),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(question.question, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Text(
            'Your Answer: ${selectedIndex != null ? question.options[selectedIndex] : "Not answered"}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: accent,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (!isCorrect) ...[
            const SizedBox(height: 4),
            Text(
              'Correct Answer: ${question.options[question.correctIndex]}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.secondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const SizedBox(height: 8),
          Text(question.explanation, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
