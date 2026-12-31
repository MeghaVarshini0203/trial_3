import 'package:material_ui/material_ui.dart';

import '../models/customer_right.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/responsive_layout.dart';

/// Displays Indian banking customer rights backed by verified RBI circulars.
class CustomerRightsScreen extends StatelessWidget {
  const CustomerRightsScreen({super.key});

  void _showRightDetail(BuildContext context, CustomerRight right) {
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
                    CashoraIconBadge(icon: right.icon),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            right.category,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.secondary,
                            ),
                          ),
                          Text(right.title, style: theme.textTheme.titleMedium),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                for (final point in right.details)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 18,
                          color: colors.secondary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(point, style: theme.textTheme.bodyMedium),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                CashoraCard(
                  color: colors.secondary.withValues(alpha: 0.10),
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Official RBI Reference',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.secondary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(right.sourceTitle, style: theme.textTheme.bodySmall),
                      const SizedBox(height: 2),
                      Text(
                        'Date: ${right.referenceDate}',
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 2),
                      SelectableText(
                        'Source: ${right.referenceUrl}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w600,
                        ),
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
      appBar: AppBar(title: const Text('Indian Banking Customer Rights')),
      body: ResponsiveLayout(
        builder: (context, _) {
          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: CustomerRight.catalog.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final right = CustomerRight.catalog[index];
              return CashoraCard(
                padding: EdgeInsets.zero,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  leading: CashoraIconBadge(icon: right.icon),
                  title: Text(right.title, style: theme.textTheme.titleSmall),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(right.summary, style: theme.textTheme.bodySmall),
                        const SizedBox(height: 4),
                        Text(
                          'Ref: ${right.referenceDate}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.secondary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right,
                    color: colors.onSurfaceVariant,
                  ),
                  onTap: () => _showRightDetail(context, right),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
