import 'package:material_ui/material_ui.dart';

import '../models/fraud_threat.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/responsive_layout.dart';

/// Displays ATM fraud threats with severity filtering, warning signs, and prevention tips.
class FraudAwarenessScreen extends StatefulWidget {
  const FraudAwarenessScreen({super.key});

  @override
  State<FraudAwarenessScreen> createState() => _FraudAwarenessScreenState();
}

class _FraudAwarenessScreenState extends State<FraudAwarenessScreen> {
  String _selectedSeverity = 'All';

  void _showThreatDetail(BuildContext context, FraudThreat threat) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final badgeColor =
        threat.severity == 'Critical' ? AppColors.error : AppColors.warning;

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
                    CashoraIconBadge(icon: threat.icon, color: badgeColor),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            threat.severity,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: badgeColor,
                            ),
                          ),
                          Text(threat.title, style: theme.textTheme.titleMedium),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(threat.summary, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 16),
                Text(
                  'Warning Signs',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: AppColors.error,
                  ),
                ),
                const SizedBox(height: 8),
                for (final sign in threat.warningSigns)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.warning_amber_rounded,
                          size: 18,
                          color: AppColors.error,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(sign, style: theme.textTheme.bodyMedium),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 14),
                Text(
                  'Prevention Tips',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colors.secondary,
                  ),
                ),
                const SizedBox(height: 8),
                for (final tip in threat.preventionTips)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.verified_user_outlined,
                          size: 18,
                          color: colors.secondary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(tip, style: theme.textTheme.bodyMedium),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 10),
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
    final filtered = _selectedSeverity == 'All'
        ? FraudThreat.catalog
        : FraudThreat.catalog
            .where((t) => t.severity == _selectedSeverity)
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('ATM Fraud Awareness')),
      body: ResponsiveLayout(
        builder: (context, _) {
          return Column(
            children: [
              SizedBox(
                height: 54,
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                  scrollDirection: Axis.horizontal,
                  itemCount: FraudThreat.severities.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final severity = FraudThreat.severities[index];
                    return ChoiceChip(
                      label: Text(severity),
                      selected: _selectedSeverity == severity,
                      onSelected: (_) {
                        setState(() => _selectedSeverity = severity);
                      },
                    );
                  },
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final threat = filtered[index];
                    final accent = threat.severity == 'Critical'
                        ? AppColors.error
                        : AppColors.warning;
                    return CashoraCard(
                      padding: EdgeInsets.zero,
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        leading: CashoraIconBadge(
                          icon: threat.icon,
                          color: accent,
                        ),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                threat.title,
                                style: theme.textTheme.titleSmall,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                threat.severity,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: accent,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            threat.summary,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                        trailing: Icon(
                          Icons.chevron_right,
                          color: colors.onSurfaceVariant,
                        ),
                        onTap: () => _showThreatDetail(context, threat),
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
  }
}
