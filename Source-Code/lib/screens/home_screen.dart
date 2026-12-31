import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/cashora_section_header.dart';
import '../widgets/responsive_layout.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onNavigateTab,
    required this.themeMode,
    required this.onToggleTheme,
  });

  final ValueChanged<CashoraTab> onNavigateTab;
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.shield_rounded, size: 24),
            SizedBox(width: 10),
            Text(
              AppConstants.appName,
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: themeMode == ThemeMode.dark
                ? 'Switch to light mode'
                : 'Switch to dark mode',
            onPressed: onToggleTheme,
            icon: Icon(
              themeMode == ThemeMode.dark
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
              Container(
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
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
                          onPressed: () => onNavigateTab(CashoraTab.modules),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.white,
                            foregroundColor: AppColors.navy,
                          ),
                          icon: const Icon(Icons.shield_outlined),
                          label: const Text('Safety Modules'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => onNavigateTab(CashoraTab.quiz),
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
              ),
              const SizedBox(height: 20),
              const CashoraSectionHeader(title: 'Core Safety Pillars'),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: gridColumns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: gridColumns == 2 ? 2.4 : 3.0,
                children: [
                  _PillarCard(
                    icon: Icons.visibility_outlined,
                    title: 'Inspect Hardware',
                    subtitle: 'Check card slot & keypad before inserting',
                    onTap: () => onNavigateTab(CashoraTab.modules),
                  ),
                  _PillarCard(
                    icon: Icons.lock_outline,
                    title: 'Shield Your PIN',
                    subtitle: 'Block shoulder surfing & hidden cameras',
                    onTap: () => onNavigateTab(CashoraTab.modules),
                  ),
                  _PillarCard(
                    icon: Icons.checklist_rtl,
                    title: 'Pre-Visit Checklist',
                    subtitle: 'Verify 6 essential safety checks on site',
                    onTap: () => onNavigateTab(CashoraTab.checklist),
                  ),
                  _PillarCard(
                    icon: Icons.fact_check_outlined,
                    title: 'Knowledge Check',
                    subtitle: 'Test your ATM fraud awareness score',
                    onTap: () => onNavigateTab(CashoraTab.quiz),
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
}

class _PillarCard extends StatelessWidget {
  const _PillarCard({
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
