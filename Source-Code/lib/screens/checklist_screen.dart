import 'package:material_ui/material_ui.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  static const List<String> _items = [
    'ATM is in a well-lit, visible area with no suspicious loiterers.',
    'Card reader slot is firm, flush, and free of loose attachments.',
    'Keypad feels normal and has no raised overlay or hidden camera.',
    'Free hand shields the keypad while entering PIN.',
    'Transaction receipt and card are collected before stepping away.',
    'Cash is secured before leaving the ATM kiosk.',
  ];

  final Set<int> _checked = <int>{};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final progress = _checked.length / _items.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ATM Safety Checklist'),
        actions: [
          if (_checked.isNotEmpty)
            TextButton(
              onPressed: () => setState(_checked.clear),
              child: const Text(
                'Reset',
                style: TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 840),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Pre-Transaction Readiness',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '${_checked.length} / ${_items.length}',
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: colors.secondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          color: colors.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < _items.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: CheckboxListTile(
                      value: _checked.contains(i),
                      activeColor: colors.secondary,
                      title: Text(_items[i]),
                      onChanged: (value) {
                        setState(() {
                          if (value ?? false) {
                            _checked.add(i);
                          } else {
                            _checked.remove(i);
                          }
                        });
                      },
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
