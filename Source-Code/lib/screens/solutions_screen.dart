import 'package:material_ui/material_ui.dart';

import '../models/atm_solution.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/responsive_layout.dart';

/// Displays step-by-step guided solutions for common ATM issues.
class SolutionsScreen extends StatelessWidget {
  const SolutionsScreen({super.key});

  void _openSolution(BuildContext context, AtmSolution solution) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _SolutionStepsPage(solution: solution),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Step-by-Step Solutions')),
      body: ResponsiveLayout(
        builder: (context, _) {
          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: AtmSolution.catalog.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final solution = AtmSolution.catalog[index];
              final accent = solution.urgency == 'Critical' ||
                      solution.urgency == 'Urgent'
                  ? AppColors.error
                  : colors.secondary;

              return CashoraCard(
                padding: EdgeInsets.zero,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  leading: CashoraIconBadge(
                    icon: solution.icon,
                    color: accent,
                  ),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          solution.title,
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
                          solution.urgency,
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
                      solution.summary,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right,
                    color: colors.onSurfaceVariant,
                  ),
                  onTap: () => _openSolution(context, solution),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _SolutionStepsPage extends StatefulWidget {
  const _SolutionStepsPage({required this.solution});

  final AtmSolution solution;

  @override
  State<_SolutionStepsPage> createState() => _SolutionStepsPageState();
}

class _SolutionStepsPageState extends State<_SolutionStepsPage> {
  final Set<int> _completedSteps = <int>{};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final solution = widget.solution;
    final progress = _completedSteps.length / solution.steps.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(solution.title),
        actions: [
          if (_completedSteps.isNotEmpty)
            TextButton(
              onPressed: () => setState(_completedSteps.clear),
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
                color: colors.secondary.withValues(alpha: 0.10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Action Progress',
                          style: theme.textTheme.titleSmall,
                        ),
                        Text(
                          '${_completedSteps.length} / ${solution.steps.length}',
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: colors.secondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        color: colors.secondary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      solution.timelineHint,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < solution.steps.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: CashoraCard(
                    padding: EdgeInsets.zero,
                    child: CheckboxListTile(
                      value: _completedSteps.contains(i),
                      activeColor: colors.secondary,
                      secondary: CircleAvatar(
                        radius: 13,
                        backgroundColor: colors.primary,
                        foregroundColor: colors.onPrimary,
                        child: Text(
                          '${i + 1}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      title: Text(
                        solution.steps[i],
                        style: theme.textTheme.bodyMedium,
                      ),
                      onChanged: (value) {
                        setState(() {
                          if (value ?? false) {
                            _completedSteps.add(i);
                          } else {
                            _completedSteps.remove(i);
                          }
                        });
                      },
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              CashoraSecondaryButton(
                label: 'View RBI Customer Rights',
                icon: Icons.account_balance_outlined,
                expand: true,
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.rights),
              ),
            ],
          );
        },
      ),
    );
  }
}
