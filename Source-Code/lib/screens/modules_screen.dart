import 'package:material_ui/material_ui.dart';

import '../models/bookmark_item.dart';
import '../models/safety_module.dart';
import '../providers/cashora_progress_controller.dart';
import '../utils/share_helper.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/responsive_layout.dart';

class ModulesScreen extends StatelessWidget {
  const ModulesScreen({
    super.key,
    required this.progress,
  });

  final CashoraProgressController progress;

  void _showModuleDetail(BuildContext context, SafetyModule module) {
    progress.markModuleExplored(module.id);

    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CashoraIconBadge(icon: module.icon),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            module.category,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.secondary,
                            ),
                          ),
                          Text(module.title, style: theme.textTheme.titleMedium),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  'Explanation',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colors.secondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(module.explanation, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 14),
                CashoraCard(
                  color: colors.secondary.withValues(alpha: 0.10),
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.lightbulb_outline,
                        size: 20,
                        color: colors.secondary,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          module.example,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.textTheme.bodyMedium?.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Case Study',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colors.secondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(module.caseStudy, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 14),
                Text(
                  'Practical Activity',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colors.secondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  module.practicalActivity,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                CashoraCard(
                  color: colors.primary.withValues(alpha: 0.08),
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Verified Indian Banking Guidance',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        module.indianGuidance,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Actionable Steps',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 10),
                for (var i = 0; i < module.steps.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                            module.steps[i],
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                CashoraSecondaryButton(
                  label: 'Share Lesson',
                  icon: Icons.share_outlined,
                  expand: true,
                  onPressed: () => ShareHelper.shareText(
                    context,
                    title: module.title,
                    content: '${module.explanation}\n\n${module.example}',
                  ),
                ),
                const SizedBox(height: 8),
                CashoraPrimaryButton(
                  label: 'Got it',
                  expand: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: progress,
      builder: (context, _) {
        final selectedCategory = progress.selectedCategory;
        final filteredModules = selectedCategory == 'All'
            ? SafetyModule.catalog
            : SafetyModule.catalog
                .where((m) => m.category == selectedCategory)
                .toList();

        return Scaffold(
          appBar: AppBar(title: const Text('Safety Modules')),
          body: ResponsiveLayout(
            builder: (context, _) {
              return Column(
                children: [
                  SizedBox(
                    height: 54,
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                      scrollDirection: Axis.horizontal,
                      itemCount: SafetyModule.categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final category = SafetyModule.categories[index];
                        final selected = category == selectedCategory;
                        return ChoiceChip(
                          label: Text(category),
                          selected: selected,
                          onSelected: (_) => progress.selectCategory(category),
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.all(20),
                      itemCount: filteredModules.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final module = filteredModules[index];
                        final explored =
                            progress.exploredModuleIds.contains(module.id);

                        return CashoraCard(
                          padding: EdgeInsets.zero,
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            leading: CashoraIconBadge(icon: module.icon),
                            title: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    module.title,
                                    style: theme.textTheme.titleSmall,
                                  ),
                                ),
                                if (explored)
                                  Icon(
                                    Icons.check_circle,
                                    size: 18,
                                    color: colors.secondary,
                                  ),
                              ],
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                module.summary,
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: progress.isBookmarked(
                                    'lesson_${module.id}',
                                  )
                                      ? 'Remove bookmark'
                                      : 'Bookmark lesson',
                                  icon: Icon(
                                    progress.isBookmarked('lesson_${module.id}')
                                        ? Icons.bookmark
                                        : Icons.bookmark_border,
                                    color: progress.isBookmarked(
                                      'lesson_${module.id}',
                                    )
                                        ? colors.secondary
                                        : colors.onSurfaceVariant,
                                  ),
                                  onPressed: () {
                                    progress.toggleBookmark(
                                      BookmarkItem(
                                        id: 'lesson_${module.id}',
                                        type: BookmarkType.lesson,
                                        title: module.title,
                                        subtitle: module.category,
                                        detail:
                                            '${module.explanation}\n\n${module.example}',
                                      ),
                                    );
                                  },
                                ),
                                Icon(
                                  Icons.chevron_right,
                                  color: colors.onSurfaceVariant,
                                ),
                              ],
                            ),
                            onTap: () => _showModuleDetail(context, module),
                          ),
                        );
                      },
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
