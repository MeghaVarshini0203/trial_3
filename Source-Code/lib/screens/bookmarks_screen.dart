import 'package:material_ui/material_ui.dart';

import '../models/bookmark_item.dart';
import '../providers/cashora_progress_controller.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/responsive_layout.dart';

/// Displays locally saved Cashora bookmarks with filtering, detail view, and removal.
class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({
    super.key,
    required this.progress,
  });

  final CashoraProgressController progress;

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  BookmarkType? _filterType;

  void _showDetail(BuildContext context, BookmarkItem item) {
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
                    CashoraIconBadge(icon: item.type.icon),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.type.label,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.secondary,
                            ),
                          ),
                          Text(item.title, style: theme.textTheme.titleMedium),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(item.detail, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 16),
                CashoraPrimaryButton(
                  label: 'Close',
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
      listenable: widget.progress,
      builder: (context, _) {
        final all = widget.progress.bookmarks;
        final filtered = _filterType == null
            ? all
            : all.where((b) => b.type == _filterType).toList();

        return Scaffold(
          appBar: AppBar(title: const Text('Saved Bookmarks')),
          body: ResponsiveLayout(
            builder: (context, _) {
              return Column(
                children: [
                  SizedBox(
                    height: 54,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                      scrollDirection: Axis.horizontal,
                      children: [
                        ChoiceChip(
                          label: const Text('All'),
                          selected: _filterType == null,
                          onSelected: (_) => setState(() => _filterType = null),
                        ),
                        const SizedBox(width: 8),
                        for (final type in BookmarkType.values) ...[
                          ChoiceChip(
                            label: Text(type.label),
                            selected: _filterType == type,
                            onSelected: (_) =>
                                setState(() => _filterType = type),
                          ),
                          const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ),
                  Expanded(
                    child: filtered.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: CashoraCard(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const CashoraIconBadge(
                                      icon: Icons.bookmark_border,
                                      size: 56,
                                      iconSize: 28,
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      'No saved bookmarks yet',
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Tap the bookmark icon on lessons, safety tips, or customer rights to save them here.',
                                      textAlign: TextAlign.center,
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.all(20),
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final item = filtered[index];
                              return CashoraCard(
                                padding: EdgeInsets.zero,
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  leading: CashoraIconBadge(
                                    icon: item.type.icon,
                                  ),
                                  title: Text(
                                    item.title,
                                    style: theme.textTheme.titleSmall,
                                  ),
                                  subtitle: Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Text(
                                      '${item.type.label} • ${item.subtitle}',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ),
                                  trailing: IconButton(
                                    tooltip: 'Remove bookmark',
                                    icon: Icon(
                                      Icons.delete_outline,
                                      color: colors.error,
                                    ),
                                    onPressed: () => widget.progress
                                        .removeBookmark(item.id),
                                  ),
                                  onTap: () => _showDetail(context, item),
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
