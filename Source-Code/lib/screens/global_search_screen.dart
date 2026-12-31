import 'package:material_ui/material_ui.dart';

import '../models/global_search_item.dart';
import '../providers/cashora_progress_controller.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/cashora_section_header.dart';
import '../widgets/responsive_layout.dart';

/// Global search screen across lessons, fraud types, customer rights,
/// ATM problems/solutions, and safety tips.
class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({
    super.key,
    required this.progress,
    this.onNavigateRoute,
  });

  final CashoraProgressController progress;
  final ValueChanged<String>? onNavigateRoute;

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applySuggestion(String suggestion) {
    _controller.text = suggestion;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: suggestion.length),
    );
    setState(() => _query = suggestion);
  }

  void _clearSearch() {
    _controller.clear();
    setState(() => _query = '');
  }

  void _openItem(GlobalSearchItem item) {
    if (item.moduleCategory != null) {
      widget.progress.selectCategory(item.moduleCategory!);
    }
    if (widget.onNavigateRoute != null) {
      widget.onNavigateRoute!(item.route);
    } else {
      Navigator.of(context).pushNamed(item.route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final results = GlobalSearchIndex.search(_query);

    return Scaffold(
      appBar: AppBar(title: const Text('Global Search')),
      body: ResponsiveLayout(
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TextField(
                controller: _controller,
                autofocus: false,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText:
                      'Search lessons, fraud, RBI rights, solutions, tips...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          tooltip: 'Clear search',
                          onPressed: _clearSearch,
                          icon: const Icon(Icons.close),
                        )
                      : null,
                  filled: true,
                  fillColor: colors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (_query.trim().isEmpty) ...[
                const CashoraSectionHeader(title: 'Suggested Searches'),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final suggestion in GlobalSearchIndex.suggestions)
                      ActionChip(
                        avatar: const Icon(Icons.search, size: 16),
                        label: Text(suggestion),
                        onPressed: () => _applySuggestion(suggestion),
                      ),
                  ],
                ),
              ] else if (results.isEmpty) ...[
                CashoraCard(
                  child: Column(
                    children: [
                      const CashoraIconBadge(
                        icon: Icons.search_off_outlined,
                        size: 56,
                        iconSize: 28,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No matching results found',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'No lessons, fraud alerts, customer rights, solutions, or tips matched "$_query". Try a broader keyword.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 14),
                      CashoraSecondaryButton(
                        label: 'Clear Search',
                        icon: Icons.refresh,
                        onPressed: _clearSearch,
                      ),
                    ],
                  ),
                ),
              ] else ...[
                CashoraSectionHeader(
                  title: 'Matching Results (${results.length})',
                ),
                const SizedBox(height: 10),
                for (final item in results)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: CashoraCard(
                      padding: EdgeInsets.zero,
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        leading: CashoraIconBadge(icon: item.type.icon),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: theme.textTheme.titleSmall,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: colors.secondary.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                item.type.label,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: colors.secondary,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            item.subtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                        trailing: Icon(
                          Icons.chevron_right,
                          color: colors.onSurfaceVariant,
                        ),
                        onTap: () => _openItem(item),
                      ),
                    ),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}
