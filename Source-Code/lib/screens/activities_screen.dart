import 'package:material_ui/material_ui.dart';

import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/cashora_section_header.dart';
import '../widgets/responsive_layout.dart';

class _LearningActivity {
  const _LearningActivity({
    required this.id,
    required this.title,
    required this.prompt,
    required this.choices,
    required this.safeIndex,
    required this.feedback,
  });

  final String id;
  final String title;
  final String prompt;
  final List<String> choices;
  final int safeIndex;
  final String feedback;
}

/// Interactive ATM safety learning activities and scenario drills.
class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({
    super.key,
    this.onActivityCompleted,
  });

  final ValueChanged<String>? onActivityCompleted;

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  static const List<_LearningActivity> _activities = [
    _LearningActivity(
      id: 'act_skimmer',
      title: 'Spot the Skimmer Drill',
      prompt:
          'You approach an ATM and notice the green card slot sticks out unevenly and wobbles when lightly touched. What is your safest move?',
      choices: [
        'Insert the card quickly before it locks',
        'Cancel, walk away, and report the ATM ID to the bank',
        'Pull the plastic bezel off yourself',
      ],
      safeIndex: 1,
      feedback:
          'Correct! Never insert a card into a loose or uneven slot, and never tamper with suspected devices yourself.',
    ),
    _LearningActivity(
      id: 'act_pin_shield',
      title: 'PIN Shielding Simulation',
      prompt:
          'The ATM vestibule is empty, and you are about to enter your 4-digit PIN. Should you still cup your free hand over the keypad?',
      choices: [
        'Yes—hidden pinhole cameras can still record unshielded keypads',
        'No—only shield when a queue is behind you',
      ],
      safeIndex: 0,
      feedback:
          'Correct! Cupping your free hand protects your PIN from both bystanders and overhead pinhole cameras.',
    ),
    _LearningActivity(
      id: 'act_retained',
      title: 'Retained Card Triage',
      prompt:
          'Your card is retained by the ATM and a bystander offers a phone with a helpline sticker number. What do you do?',
      choices: [
        'Call the bystander’s number and enter your PIN again',
        'Decline help, freeze the card in your official banking app, and call the card-back helpline',
      ],
      safeIndex: 1,
      feedback:
          'Correct! Never accept help from strangers or call taped stickers. Freeze your card via your official bank app.',
    ),
  ];

  final Map<String, int> _selections = <String, int>{};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Interactive Activities')),
      body: ResponsiveLayout(
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const CashoraSectionHeader(title: 'Hands-On ATM Safety Drills'),
              const SizedBox(height: 10),
              for (final activity in _activities)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: CashoraCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const CashoraIconBadge(
                              icon: Icons.extension_outlined,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                activity.title,
                                style: theme.textTheme.titleSmall,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(activity.prompt, style: theme.textTheme.bodyMedium),
                        const SizedBox(height: 12),
                        for (var i = 0; i < activity.choices.length; i++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () {
                                  setState(() {
                                    _selections[activity.id] = i;
                                  });
                                  if (i == activity.safeIndex) {
                                    widget.onActivityCompleted
                                        ?.call(activity.id);
                                  }
                                },
                                style: OutlinedButton.styleFrom(
                                  alignment: Alignment.centerLeft,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 12,
                                  ),
                                  backgroundColor:
                                      _selections[activity.id] == i
                                          ? colors.secondary
                                              .withValues(alpha: 0.14)
                                          : null,
                                ),
                                child: Text(activity.choices[i]),
                              ),
                            ),
                          ),
                        if (_selections[activity.id] != null)
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: (_selections[activity.id] ==
                                          activity.safeIndex
                                      ? colors.secondary
                                      : colors.error)
                                  .withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              _selections[activity.id] == activity.safeIndex
                                  ? activity.feedback
                                  : 'Not quite — review the safest response and try again.',
                              style: theme.textTheme.bodySmall,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              if (_selections.isNotEmpty)
                CashoraSecondaryButton(
                  label: 'Reset Activities',
                  icon: Icons.refresh,
                  expand: true,
                  onPressed: () => setState(_selections.clear),
                ),
            ],
          );
        },
      ),
    );
  }
}
