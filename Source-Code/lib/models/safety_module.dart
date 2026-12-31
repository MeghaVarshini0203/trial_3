import 'package:material_ui/material_ui.dart';

/// Represents an ATM safety learning module in Cashora.
class SafetyModule {
  const SafetyModule({
    required this.id,
    required this.title,
    required this.category,
    required this.icon,
    required this.summary,
    required this.steps,
  });

  final String id;
  final String title;
  final String category;
  final IconData icon;
  final String summary;
  final List<String> steps;

  static const List<String> categories = [
    'All',
    'Hardware Safety',
    'PIN Protection',
    'Personal Safety',
    'Emergency Response',
  ];

  static const List<SafetyModule> catalog = [
    SafetyModule(
      id: 'hardware',
      title: 'Inspecting the ATM & Card Reader',
      category: 'Hardware Safety',
      icon: Icons.credit_card_outlined,
      summary:
          'Detect skimming overlays and tampered slots before inserting your card.',
      steps: [
        'Gently check if the card slot bezel feels loose, bulky, or misaligned.',
        'Look for mismatched colors, glue residue, or taped edges around the reader.',
        'Prefer ATMs inside well-lit bank branches over isolated street kiosks.',
      ],
    ),
    SafetyModule(
      id: 'pin',
      title: 'PIN Privacy & Shoulder Surfing',
      category: 'PIN Protection',
      icon: Icons.password_outlined,
      summary:
          'Keep your PIN private from nearby bystanders and pinhole cameras.',
      steps: [
        'Always cup your free hand over the keypad while entering your PIN.',
        'Ask anyone standing too close to step back before starting.',
        'Inspect the top overhang above the keypad for suspicious pinhole cameras.',
      ],
    ),
    SafetyModule(
      id: 'surroundings',
      title: 'Safe Surroundings & Timing',
      category: 'Personal Safety',
      icon: Icons.location_on_outlined,
      summary:
          'Choose secure locations and stay alert before and after withdrawing cash.',
      steps: [
        'Use ATMs in busy, well-lit areas with working security cameras.',
        'Have your card ready before approaching so you spend less time at the kiosk.',
        'Put cash and your card away immediately before stepping away from the machine.',
      ],
    ),
    SafetyModule(
      id: 'emergency',
      title: 'Card Retention & Failed Dispense',
      category: 'Emergency Response',
      icon: Icons.support_agent_outlined,
      summary:
          'Know what to do if the ATM keeps your card or does not dispense cash.',
      steps: [
        'Never accept help from strangers offering to "fix" or restart the ATM.',
        'Call your bank using the official number on the back of your card or banking app.',
        'Freeze or block the card immediately through your bank app if it is retained.',
      ],
    ),
  ];
}
