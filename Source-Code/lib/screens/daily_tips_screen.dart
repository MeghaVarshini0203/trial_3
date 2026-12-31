import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/bookmark_item.dart';
import '../models/daily_safety_tip.dart';
import '../providers/cashora_progress_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/cashora_section_header.dart';
import '../widgets/responsive_layout.dart';

/// Categorized Daily ATM Safety Tips module with previous tips, bookmarks, and sharing.
class DailyTipsScreen extends StatefulWidget {
  const DailyTipsScreen({
    super.key,
    required this.progress,
  });

  final CashoraProgressController progress;

  @override
  State<DailyTipsScreen> createState() => _DailyTipsScreenState();
}

class _DailyTipsScreenState extends State<DailyTipsScreen> {
  String _selectedCategory = 'All';

  Future<void> _shareTip(DailySafetyTip tip) async {
    await Clipboard.setData(ClipboardData(text: tip.shareText));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Copied tip "${tip.title}" to share.'),
        ),
      );
    }
  }

  void _toggleBookmark(DailySafetyTip tip) {
    widget.progress.toggleBookmark(
      BookmarkItem(
        id: tip.id,
        type: BookmarkType.safetyTip,
        title: tip.title,
        subtitle: tip.category,
        detail: tip.tip,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final todayTip = DailySafetyTip.catalog.first;
    final previousTips = DailySafetyTip.catalog.skip(1).where((t) {
      return _selectedCategory == 'All' || t.category == _selectedCategory;
    }).toList();

    return ListenableBuilder(
      listenable: widget.progress,
      builder: (context, _) {
        final todaySaved = widget.progress.isBookmarked(todayTip.id);

        return Scaffold(
          appBar: AppBar(title: const Text('Daily ATM Safety Tips')),
          body: ResponsiveLayout(
            builder: (context, _) {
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
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.white.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                '${todayTip.dateLabel} • ${todayTip.category}',
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              tooltip: todaySaved
                                  ? 'Remove bookmark'
                                  : 'Bookmark tip',
                              onPressed: () => _toggleBookmark(todayTip),
                              icon: Icon(
                                todaySaved
                                    ? Icons.bookmark
                                    : Icons.bookmark_border,
                                color: AppColors.white,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Share today tip',
                              onPressed: () => _shareTip(todayTip),
                              icon: const Icon(
                                Icons.share_outlined,
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          todayTip.title,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          todayTip.tip,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const CashoraSectionHeader(title: 'Browse Previous Tips'),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 44,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: DailySafetyTip.categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final category = DailySafetyTip.categories[index];
                        return ChoiceChip(
                          label: Text(category),
                          selected: _selectedCategory == category,
                          onSelected: (_) {
                            setState(() => _selectedCategory = category);
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 14),
                  for (final item in previousTips)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: CashoraCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CashoraIconBadge(icon: item.icon),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${item.category} • ${item.dateLabel}',
                                        style: theme.textTheme.labelMedium
                                            ?.copyWith(color: colors.secondary),
                                      ),
                                      Text(
                                        item.title,
                                        style: theme.textTheme.titleSmall,
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: widget.progress.isBookmarked(item.id)
                                      ? 'Remove bookmark'
                                      : 'Bookmark tip',
                                  onPressed: () => _toggleBookmark(item),
                                  icon: Icon(
                                    widget.progress.isBookmarked(item.id)
                                        ? Icons.bookmark
                                        : Icons.bookmark_border,
                                    color: widget.progress.isBookmarked(item.id)
                                        ? colors.secondary
                                        : colors.onSurfaceVariant,
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Share tip',
                                  onPressed: () => _shareTip(item),
                                  icon: Icon(
                                    Icons.share_outlined,
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(item.tip, style: theme.textTheme.bodyMedium),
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
