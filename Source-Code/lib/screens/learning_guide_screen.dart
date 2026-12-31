import 'package:material_ui/material_ui.dart';

import '../models/learning_stage.dart';
import '../services/learning_guide_service.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/responsive_layout.dart';

/// Illustrated step-by-step learning guide covering Before, During, and After ATM use.
class LearningGuideScreen extends StatefulWidget {
  const LearningGuideScreen({
    super.key,
    this.service = const LearningGuideService(),
  });

  final LearningGuideService service;

  @override
  State<LearningGuideScreen> createState() => _LearningGuideScreenState();
}

class _LearningGuideScreenState extends State<LearningGuideScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _loadCompletion();
  }

  Future<void> _loadCompletion() async {
    final completed = await widget.service.isCompleted();
    if (mounted) {
      setState(() => _isCompleted = completed);
    }
  }

  Future<void> _markCompleted() async {
    await widget.service.setCompleted(true);
    if (mounted) {
      setState(() => _isCompleted = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ATM Learning Guide marked as completed.'),
        ),
      );
    }
  }

  void _previousStage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeInOut,
      );
    }
  }

  void _nextStage() {
    if (_currentIndex < LearningStage.stages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeInOut,
      );
    } else {
      _markCompleted();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final total = LearningStage.stages.length;
    final progress = (_currentIndex + 1) / total;
    final isFirst = _currentIndex == 0;
    final isLast = _currentIndex == total - 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Illustrated Learning Guide'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Chip(
              avatar: Icon(
                _isCompleted ? Icons.check_circle : Icons.schedule,
                size: 18,
                color: _isCompleted ? AppColors.white : AppColors.navy,
              ),
              label: Text(
                _isCompleted ? 'Completed' : 'In Progress',
                style: TextStyle(
                  color: _isCompleted ? AppColors.white : AppColors.navy,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
              backgroundColor:
                  _isCompleted ? AppColors.teal : AppColors.white,
            ),
          ),
        ],
      ),
      body: ResponsiveLayout(
        builder: (context, _) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          LearningStage.stages[_currentIndex].phase,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.secondary,
                          ),
                        ),
                        Text(
                          '${(_currentIndex + 1)} / $total',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.secondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        color: colors.secondary,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: total,
                  onPageChanged: (index) {
                    setState(() => _currentIndex = index);
                  },
                  itemBuilder: (context, index) {
                    final stage = LearningStage.stages[index];
                    return SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _StageIllustration(stage: stage),
                          const SizedBox(height: 16),
                          Text(
                            stage.title,
                            style: theme.textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            stage.subtitle,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 16),
                          CashoraCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (var i = 0; i < stage.keyPoints.length; i++)
                                  Padding(
                                    padding: EdgeInsets.only(
                                      bottom:
                                          i < stage.keyPoints.length - 1 ? 12 : 0,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 12,
                                          backgroundColor: colors.primary,
                                          foregroundColor: colors.onPrimary,
                                          child: Text(
                                            '${i + 1}',
                                            style: const TextStyle(fontSize: 12),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            stage.keyPoints[i],
                                            style: theme.textTheme.bodyMedium,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(total, (index) {
                        final active = index == _currentIndex;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: active ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: active
                                ? colors.secondary
                                : colors.onSurfaceVariant.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(999),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: CashoraSecondaryButton(
                            label: 'Previous',
                            icon: Icons.arrow_back_rounded,
                            onPressed: isFirst ? null : _previousStage,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: CashoraPrimaryButton(
                            label: isLast ? 'Complete Guide' : 'Next',
                            icon: isLast
                                ? Icons.check_rounded
                                : Icons.arrow_forward_rounded,
                            onPressed: _nextStage,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StageIllustration extends StatelessWidget {
  const _StageIllustration({required this.stage});

  final LearningStage stage;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.navyDark, AppColors.navy, AppColors.teal],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppColors.navy.withValues(alpha: 0.20),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.16),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.white.withValues(alpha: 0.24),
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  stage.icon,
                  size: 46,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(width: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.tealLight.withValues(alpha: 0.22),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  stage.accentIcon,
                  size: 32,
                  color: AppColors.tealLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              stage.illustrationCaption,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
