import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/emergency_guide.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/cashora_section_header.dart';
import '../widgets/responsive_layout.dart';

/// Emergency guide for suspected fraud, lost cards, suspicious activity,
/// and unauthorized transactions with verified Indian reporting channels.
class EmergencyGuideScreen extends StatelessWidget {
  const EmergencyGuideScreen({super.key});

  void _showScenarioDetail(BuildContext context, EmergencyScenario scenario) {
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
                    CashoraIconBadge(
                      icon: scenario.icon,
                      color: AppColors.error,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        scenario.title,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(scenario.summary, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 14),
                Text(
                  'Immediate Actions',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: AppColors.error,
                  ),
                ),
                const SizedBox(height: 8),
                for (var i = 0; i < scenario.immediateActions.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: AppColors.error,
                          foregroundColor: AppColors.white,
                          child: Text(
                            '${i + 1}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            scenario.immediateActions[i],
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 6),
                CashoraCard(
                  color: colors.secondary.withValues(alpha: 0.10),
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bank-Contact Guidance',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.secondary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        scenario.bankContactGuidance,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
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

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Guide')),
      body: ResponsiveLayout(
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              CashoraCard(
                color: AppColors.error.withValues(alpha: 0.08),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.privacy_tip_outlined,
                      color: AppColors.error,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Zero Sensitive Data Rule',
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: AppColors.error,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            AppConstants.privacyNotice,
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const CashoraSectionHeader(title: 'Emergency Scenarios'),
              const SizedBox(height: 10),
              for (final scenario in EmergencyScenario.scenarios)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: CashoraCard(
                    padding: EdgeInsets.zero,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: CashoraIconBadge(
                        icon: scenario.icon,
                        color: AppColors.error,
                      ),
                      title: Text(
                        scenario.title,
                        style: theme.textTheme.titleSmall,
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          scenario.summary,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      trailing: Icon(
                        Icons.chevron_right,
                        color: colors.onSurfaceVariant,
                      ),
                      onTap: () => _showScenarioDetail(context, scenario),
                    ),
                  ),
                ),
              const SizedBox(height: 14),
              const CashoraSectionHeader(
                title: 'Verified Indian Reporting Channels',
              ),
              const SizedBox(height: 10),
              for (final channel in ReportingChannel.indianChannels)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: CashoraCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CashoraIconBadge(icon: channel.icon),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                channel.name,
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              SelectableText(
                                channel.contact,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: colors.secondary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                channel.description,
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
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
  }
}
