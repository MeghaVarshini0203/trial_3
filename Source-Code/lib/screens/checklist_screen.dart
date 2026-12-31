import 'package:material_ui/material_ui.dart';

import '../providers/cashora_progress_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_card.dart';
import '../widgets/responsive_layout.dart';

class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({
    super.key,
    required this.progress,
  });

  final CashoraProgressController progress;

  static const List<String> _items = [
    'ATM is in a well-lit, visible area with no suspicious loiterers.',
    'Card reader slot is firm, flush, and free of loose attachments.',
    'Keypad feels normal and has no raised overlay or hidden camera.',
    'Free hand shields the keypad while entering PIN.',
    'Transaction receipt and card are collected before stepping away.',
    'Cash is secured before leaving the ATM kiosk.',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: progress,
      builder: (context, _) {
        final checked = progress.checkedChecklistItems;
        final ratio = checked.length / _items.length;

        return Scaffold(
          appBar: AppBar(
            title: const Text('ATM Safety Checklist'),
            actions: [
              if (checked.isNotEmpty)
                TextButton(
                  onPressed: progress.resetChecklist,
                  child: const Text(
                    'Reset',
                    style: TextStyle(color: AppColors.white),
                  ),
                ),
            ],
          ),
          body: ResponsiveLayout(
            builder: (context, _) {
              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  CashoraCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Pre-Transaction Readiness',
                              style: theme.textTheme.titleSmall,
                            ),
                            Text(
                              '${checked.length} / ${_items.length}',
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
                            value: ratio,
                            minHeight: 8,
                            color: colors.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (var i = 0; i < _items.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: CashoraCard(
                        padding: EdgeInsets.zero,
                        child: CheckboxListTile(
                          value: checked.contains(i),
                          activeColor: colors.secondary,
                          title: Text(
                            _items[i],
                            style: theme.textTheme.bodyMedium,
                          ),
                          onChanged: (value) => progress.toggleChecklistItem(
                            i,
                            value ?? false,
                          ),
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
