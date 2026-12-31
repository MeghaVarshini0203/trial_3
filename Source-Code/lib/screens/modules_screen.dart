import 'package:material_ui/material_ui.dart';

class _SafetyModule {
  const _SafetyModule({
    required this.title,
    required this.category,
    required this.icon,
    required this.summary,
    required this.steps,
  });

  final String title;
  final String category;
  final IconData icon;
  final String summary;
  final List<String> steps;
}

class ModulesScreen extends StatelessWidget {
  const ModulesScreen({super.key});

  static const List<_SafetyModule> _modules = [
    _SafetyModule(
      title: 'Inspecting the ATM & Card Reader',
      category: 'Hardware Safety',
      icon: Icons.credit_card_outlined,
      summary: 'Detect skimming overlays and tampered slots before inserting your card.',
      steps: [
        'Gently check if the card slot bezel feels loose, bulky, or misaligned.',
        'Look for mismatched colors, glue residue, or taped edges around the reader.',
        'Prefer ATMs inside well-lit bank branches over isolated street kiosks.',
      ],
    ),
    _SafetyModule(
      title: 'PIN Privacy & Shoulder Surfing',
      category: 'PIN Protection',
      icon: Icons.password_outlined,
      summary: 'Keep your PIN private from nearby bystanders and pinhole cameras.',
      steps: [
        'Always cup your free hand over the keypad while entering your PIN.',
        'Ask anyone standing too close to step back before starting.',
        'Inspect the top overhang above the keypad for suspicious pinhole cameras.',
      ],
    ),
    _SafetyModule(
      title: 'Safe Surroundings & Timing',
      category: 'Personal Safety',
      icon: Icons.location_on_outlined,
      summary: 'Choose secure locations and stay alert before and after withdrawing cash.',
      steps: [
        'Use ATMs in busy, well-lit areas with working security cameras.',
        'Have your card ready before approaching so you spend less time at the kiosk.',
        'Put cash and your card away immediately before stepping away from the machine.',
      ],
    ),
    _SafetyModule(
      title: 'Card Retention & Failed Dispense',
      category: 'Emergency Response',
      icon: Icons.support_agent_outlined,
      summary: 'Know what to do if the ATM keeps your card or does not dispense cash.',
      steps: [
        'Never accept help from strangers offering to "fix" or restart the ATM.',
        'Call your bank using the official number on the back of your card or banking app.',
        'Freeze or block the card immediately through your bank app if it is retained.',
      ],
    ),
  ];

  void _showModuleDetail(BuildContext context, _SafetyModule module) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: colors.secondary.withValues(alpha: 0.14),
                      foregroundColor: colors.secondary,
                      child: Icon(module.icon),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            module.category,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.secondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            module.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(module.summary, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 16),
                for (var i = 0; i < module.steps.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: colors.primary,
                          foregroundColor: colors.onPrimary,
                          child: Text(
                            '${i + 1}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            module.steps[i],
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Got it'),
                  ),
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
      appBar: AppBar(title: const Text('Safety Modules')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 840),
          child: ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: _modules.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final module = _modules[index];
              return Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: colors.secondary.withValues(alpha: 0.14),
                    foregroundColor: colors.secondary,
                    child: Icon(module.icon),
                  ),
                  title: Text(
                    module.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(module.summary),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showModuleDetail(context, module),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
