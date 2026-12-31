import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/bookmark_item.dart';
import '../models/safety_module.dart';
import '../providers/cashora_progress_controller.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/cashora_section_header.dart';
import '../widgets/responsive_layout.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onNavigateTab,
    required this.themeMode,
    required this.onToggleTheme,
    required this.progress,
  });

  final ValueChanged<CashoraTab> onNavigateTab;
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  final CashoraProgressController progress;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const List<String> _dailyTips = [
    'Always tug gently on the card reader bezel before inserting your card to spot loose skimming overlays.',
    'Cup your free hand over the keypad when entering your PIN—even if nobody is standing behind you.',
    'If an ATM retains your card, never accept help from strangers; block the card immediately via your bank app.',
    'Prefer ATMs inside well-lit bank branches over isolated street kiosks, especially after dark.',
  ];

  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _tipIndex = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openCategory(String category) {
    widget.progress.selectCategory(category);
    widget.onNavigateTab(CashoraTab.modules);
  }

  void _nextTip() {
    setState(() {
      _tipIndex = (_tipIndex + 1) % _dailyTips.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final query = _searchQuery.trim().toLowerCase();
    final searchResults = query.isEmpty
        ? const <SafetyModule>[]
        : SafetyModule.catalog
            .where(
              (m) =>
                  m.title.toLowerCase().contains(query) ||
                  m.category.toLowerCase().contains(query) ||
                  m.summary.toLowerCase().contains(query),
            )
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.shield_rounded, size: 22),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                AppConstants.appName,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Global Search',
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.search),
            icon: const Icon(Icons.search),
          ),
          IconButton(
            tooltip: 'Saved Bookmarks',
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.bookmarks),
            icon: const Icon(Icons.bookmarks_outlined),
          ),
          IconButton(
            tooltip: 'Profile & Settings',
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
          IconButton(
            tooltip: widget.themeMode == ThemeMode.dark
                ? 'Switch to light mode'
                : 'Switch to dark mode',
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.themeMode == ThemeMode.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      body: ResponsiveLayout(
        builder: (context, columns) {
          final gridColumns = columns >= 2 ? 2 : 1;
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _buildWelcomeSection(),
              const SizedBox(height: 16),
              _buildSearchBar(colors),
              if (query.isNotEmpty) ...[
                const SizedBox(height: 12),
                _buildSearchResults(theme, colors, searchResults),
              ],
              const SizedBox(height: 20),
              _buildProgressSummary(theme, colors),
              const SizedBox(height: 20),
              _buildDailyTipCard(theme, colors),
              const SizedBox(height: 20),
              CashoraSectionHeader(
                title: 'Learning Categories',
                trailing: TextButton(
                  onPressed: () => _openCategory('All'),
                  child: const Text('View All'),
                ),
              ),
              const SizedBox(height: 10),
              GridView.count(
                crossAxisCount: gridColumns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: gridColumns == 2 ? 2.4 : 3.0,
                children: [
                  _CategoryCard(
                    icon: Icons.credit_card_outlined,
                    title: 'Hardware Safety',
                    subtitle: 'Inspect card slots & keypads',
                    onTap: () => _openCategory('Hardware Safety'),
                  ),
                  _CategoryCard(
                    icon: Icons.lock_outline,
                    title: 'PIN Protection',
                    subtitle: 'Block shoulder surfing & cameras',
                    onTap: () => _openCategory('PIN Protection'),
                  ),
                  _CategoryCard(
                    icon: Icons.location_on_outlined,
                    title: 'Personal Safety',
                    subtitle: 'Choose secure ATM locations',
                    onTap: () => _openCategory('Personal Safety'),
                  ),
                  _CategoryCard(
                    icon: Icons.support_agent_outlined,
                    title: 'Emergency Response',
                    subtitle: 'Handle retained cards & errors',
                    onTap: () => _openCategory('Emergency Response'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const CashoraSectionHeader(title: 'Quick Actions'),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  CashoraPrimaryButton(
                    label: 'Pre-Visit Checklist',
                    icon: Icons.checklist_rtl,
                    onPressed: () =>
                        widget.onNavigateTab(CashoraTab.checklist),
                  ),
                  CashoraSecondaryButton(
                    label: 'Fraud Awareness',
                    icon: Icons.gpp_maybe_outlined,
                    onPressed: () => widget.onNavigateTab(CashoraTab.fraud),
                  ),
                  CashoraSecondaryButton(
                    label: 'Customer Rights (RBI)',
                    icon: Icons.account_balance_outlined,
                    onPressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.rights),
                  ),
                  CashoraSecondaryButton(
                    label: 'ATM Issue Solutions',
                    icon: Icons.build_circle_outlined,
                    onPressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.solutions),
                  ),
                  CashoraSecondaryButton(
                    label: 'Emergency Guide',
                    icon: Icons.emergency_outlined,
                    onPressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.emergency),
                  ),
                  CashoraSecondaryButton(
                    label: 'Illustrated Guide',
                    icon: Icons.menu_book_outlined,
                    onPressed: () => Navigator.of(
                      context,
                    ).pushNamed(AppRoutes.learningGuide),
                  ),
                  CashoraSecondaryButton(
                    label: 'Saved Bookmarks',
                    icon: Icons.bookmarks_outlined,
                    onPressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.bookmarks),
                  ),
                  CashoraSecondaryButton(
                    label: 'Daily Safety Tips',
                    icon: Icons.lightbulb_outline,
                    onPressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.dailyTips),
                  ),
                  CashoraSecondaryButton(
                    label: 'Progress Dashboard',
                    icon: Icons.insights_outlined,
                    onPressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.progress),
                  ),
                  CashoraSecondaryButton(
                    label: 'Reference Library',
                    icon: Icons.library_books_outlined,
                    onPressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.references),
                  ),
                  CashoraSecondaryButton(
                    label: 'Learning Activities',
                    icon: Icons.extension_outlined,
                    onPressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.activities),
                  ),
                  CashoraSecondaryButton(
                    label: 'Rewards & Streaks',
                    icon: Icons.emoji_events_outlined,
                    onPressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.rewards),
                  ),
                  CashoraSecondaryButton(
                    label: 'Account & Sign In',
                    icon: Icons.person_outline,
                    onPressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.auth),
                  ),
                  CashoraSecondaryButton(
                    label: 'Take Safety Quiz',
                    icon: Icons.quiz_outlined,
                    onPressed: () => widget.onNavigateTab(CashoraTab.quiz),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              CashoraCard(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(Icons.privacy_tip_outlined, color: colors.secondary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        AppConstants.privacyNotice,
                        style: theme.textTheme.bodySmall,
                      ),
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

  Widget _buildWelcomeSection() {
    return Container(
      padding: const EdgeInsets.all(22),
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
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              AppConstants.appTagline,
              style: TextStyle(
                color: AppColors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Stay Safe at Every ATM',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Learn how to spot skimmers, protect your PIN, verify surroundings, and respond to ATM emergencies.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FilledButton.icon(
                onPressed: () => _openCategory('All'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.white,
                  foregroundColor: AppColors.navy,
                ),
                icon: const Icon(Icons.shield_outlined),
                label: const Text('Safety Modules'),
              ),
              OutlinedButton.icon(
                onPressed: () => widget.onNavigateTab(CashoraTab.quiz),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.white,
                  side: const BorderSide(color: Colors.white54),
                ),
                icon: const Icon(Icons.quiz_outlined),
                label: const Text('Take Quiz'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(ColorScheme colors) {
    return TextField(
      controller: _searchController,
      onChanged: (value) => setState(() => _searchQuery = value),
      decoration: InputDecoration(
        hintText: 'Search ATM safety topics, skimmers, PIN...',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _searchQuery.isNotEmpty
            ? IconButton(
                tooltip: 'Clear search',
                onPressed: () {
                  _searchController.clear();
                  setState(() => _searchQuery = '');
                },
                icon: const Icon(Icons.close),
              )
            : null,
        filled: true,
        fillColor: colors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colors.outlineVariant),
        ),
      ),
    );
  }

  Widget _buildSearchResults(
    ThemeData theme,
    ColorScheme colors,
    List<SafetyModule> results,
  ) {
    if (results.isEmpty) {
      return CashoraCard(
        child: Text(
          'No safety topics match "$_searchQuery".',
          style: theme.textTheme.bodyMedium,
        ),
      );
    }

    return CashoraCard(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        children: [
          for (final module in results)
            ListTile(
              leading: CashoraIconBadge(icon: module.icon, size: 38, iconSize: 20),
              title: Text(module.title, style: theme.textTheme.titleSmall),
              subtitle: Text(module.category, style: theme.textTheme.bodySmall),
              trailing: Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
              onTap: () => _openCategory(module.category),
            ),
        ],
      ),
    );
  }

  Widget _buildProgressSummary(ThemeData theme, ColorScheme colors) {
    return ListenableBuilder(
      listenable: widget.progress,
      builder: (context, _) {
        final pct = (widget.progress.overallProgress * 100).round();
        return CashoraCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Your Safety Progress',
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '$pct%',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colors.secondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: widget.progress.overallProgress,
                  minHeight: 8,
                  color: colors.secondary,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  _ProgressChip(
                    label:
                        'Modules ${widget.progress.exploredModulesCount}/${CashoraProgressController.totalModules}',
                    onTap: () => widget.onNavigateTab(CashoraTab.modules),
                  ),
                  _ProgressChip(
                    label:
                        'Checklist ${widget.progress.checklistCompletedCount}/${CashoraProgressController.totalChecklistItems}',
                    onTap: () => widget.onNavigateTab(CashoraTab.checklist),
                  ),
                  _ProgressChip(
                    label:
                        'Quiz ${widget.progress.quizAnsweredCount}/${CashoraProgressController.totalQuizQuestions}',
                    onTap: () => widget.onNavigateTab(CashoraTab.quiz),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDailyTipCard(ThemeData theme, ColorScheme colors) {
    final tip = _dailyTips[_tipIndex];
    final tipId = 'tip_$_tipIndex';

    return ListenableBuilder(
      listenable: widget.progress,
      builder: (context, _) {
        final saved = widget.progress.isBookmarked(tipId);
        return CashoraCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CashoraIconBadge(
                    icon: Icons.lightbulb_outline,
                    size: 38,
                    iconSize: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Daily Safety Tip',
                      style: theme.textTheme.titleSmall,
                    ),
                  ),
                  IconButton(
                    tooltip: saved ? 'Remove tip bookmark' : 'Bookmark tip',
                    onPressed: () {
                      widget.progress.toggleBookmark(
                        BookmarkItem(
                          id: tipId,
                          type: BookmarkType.safetyTip,
                          title: 'Daily Safety Tip #${_tipIndex + 1}',
                          subtitle: 'ATM Safety Tip',
                          detail: tip,
                        ),
                      );
                    },
                    icon: Icon(
                      saved ? Icons.bookmark : Icons.bookmark_border,
                      color: saved ? colors.secondary : colors.onSurfaceVariant,
                    ),
                  ),
                  TextButton(
                    onPressed: _nextTip,
                    child: const Text('Next Tip'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(tip, style: theme.textTheme.bodyMedium),
            ],
          ),
        );
      },
    );
  }
}

class _ProgressChip extends StatelessWidget {
  const _ProgressChip({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: onTap,
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return CashoraCard(
      onTap: onTap,
      semanticsLabel: '$title: $subtitle',
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          CashoraIconBadge(icon: icon),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
        ],
      ),
    );
  }
}
