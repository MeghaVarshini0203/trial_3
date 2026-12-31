import 'package:material_ui/material_ui.dart';

import '../models/achievement.dart';
import '../providers/cashora_progress_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/cashora_section_header.dart';
import '../widgets/responsive_layout.dart';

/// Displays completed lessons, quiz scores, achievements, statistics, and overall progress.
class ProgressDashboardScreen extends StatelessWidget {
  const ProgressDashboardScreen({
    super.key,
    required this.progress,
  });

  final CashoraProgressController progress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: progress,
      builder: (context, _) {
        final overallPct = (progress.overallProgress * 100).round();
        final quizAccuracy = progress.quizAnsweredCount == 0
            ? 0
            : ((progress.quizScore / progress.quizAnsweredCount) * 100).round();
        final achievements = Achievement.evaluate(
          completedLessons: progress.exploredModulesCount,
          totalLessons: CashoraProgressController.totalModules,
          checklistCount: progress.checklistCompletedCount,
          totalChecklist: CashoraProgressController.totalChecklistItems,
          quizScore: progress.quizScore,
          quizAnswered: progress.quizAnsweredCount,
          bookmarkCount: progress.bookmarks.length,
        );
        final unlockedCount =
            achievements.where((a) => a.isUnlocked).length;

        return Scaffold(
          appBar: AppBar(title: const Text('Learning Progress')),
          body: ResponsiveLayout(
            builder: (context, columns) {
              final statCols = columns >= 2 ? 2 : 1;
              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.navy, AppColors.teal],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Overall Readiness',
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '$overallPct%',
                              style: const TextStyle(
                                color: AppColors.tealLight,
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: progress.overallProgress,
                            minHeight: 10,
                            backgroundColor:
                                AppColors.white.withValues(alpha: 0.2),
                            color: AppColors.tealLight,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Achievements unlocked: $unlockedCount / ${achievements.length}',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const CashoraSectionHeader(title: 'Learning Statistics'),
                  const SizedBox(height: 10),
                  GridView.count(
                    crossAxisCount: statCols,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: statCols == 2 ? 2.5 : 3.4,
                    children: [
                      _StatCard(
                        icon: Icons.school_outlined,
                        label: 'Completed Lessons',
                        value:
                            '${progress.exploredModulesCount} / ${CashoraProgressController.totalModules}',
                      ),
                      _StatCard(
                        icon: Icons.quiz_outlined,
                        label: 'Quiz Score',
                        value:
                            '${progress.quizScore} / ${CashoraProgressController.totalQuizQuestions} ($quizAccuracy%)',
                      ),
                      _StatCard(
                        icon: Icons.checklist_rtl,
                        label: 'Safety Checklist',
                        value:
                            '${progress.checklistCompletedCount} / ${CashoraProgressController.totalChecklistItems}',
                      ),
                      _StatCard(
                        icon: Icons.bookmarks_outlined,
                        label: 'Saved Bookmarks',
                        value: '${progress.bookmarks.length} saved',
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const CashoraSectionHeader(title: 'Achievements'),
                  const SizedBox(height: 10),
                  for (final item in achievements)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: CashoraCard(
                        child: Row(
                          children: [
                            CashoraIconBadge(
                              icon: item.icon,
                              color: item.isUnlocked
                                  ? colors.secondary
                                  : colors.onSurfaceVariant,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: theme.textTheme.titleSmall,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item.description,
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              item.isUnlocked
                                  ? Icons.check_circle
                                  : Icons.lock_outline,
                              color: item.isUnlocked
                                  ? colors.secondary
                                  : colors.onSurfaceVariant,
                            ),
                          ],
                        ),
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
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CashoraCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          CashoraIconBadge(icon: icon),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: theme.textTheme.bodySmall),
                Text(value, style: theme.textTheme.titleSmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
