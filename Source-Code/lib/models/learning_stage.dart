import 'package:material_ui/material_ui.dart';

/// Represents a stage in Cashora's illustrated ATM learning guide.
class LearningStage {
  const LearningStage({
    required this.id,
    required this.phase,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentIcon,
    required this.illustrationCaption,
    required this.keyPoints,
  });

  final String id;
  final String phase;
  final String title;
  final String subtitle;
  final IconData icon;
  final IconData accentIcon;
  final String illustrationCaption;
  final List<String> keyPoints;

  static const List<LearningStage> stages = [
    LearningStage(
      id: 'before_atm',
      phase: 'Stage 1 of 3 • Before ATM Use',
      title: 'Before You Approach the ATM',
      subtitle:
          'Prepare your card, enable bank alerts, and evaluate the ATM location before stepping up.',
      icon: Icons.location_searching_outlined,
      accentIcon: Icons.shield_outlined,
      illustrationCaption:
          'Well-lit bank branch • Working CCTV • Card ready in hand',
      keyPoints: [
        'Choose an ATM in a well-lit, busy area or inside a bank branch.',
        'Confirm instant SMS and mobile app transaction alerts are enabled.',
        'Have your card ready before approaching so you spend less time at the kiosk.',
      ],
    ),
    LearningStage(
      id: 'during_atm',
      phase: 'Stage 2 of 3 • During ATM Use',
      title: 'While Using the ATM',
      subtitle:
          'Inspect hardware for tampering, shield your PIN, and reject unsolicited help.',
      icon: Icons.point_of_sale_outlined,
      accentIcon: Icons.pan_tool_outlined,
      illustrationCaption:
          'Firm card slot • Hand-shielded keypad • Personal space',
      keyPoints: [
        'Check that the card slot and keypad are firm and free of loose overlays.',
        'Cup your free hand closely over the keypad while entering your PIN.',
        'Never accept help from strangers if the screen stalls or a card is delayed.',
      ],
    ),
    LearningStage(
      id: 'after_atm',
      phase: 'Stage 3 of 3 • After ATM Use',
      title: 'After Completing Your Transaction',
      subtitle:
          'Close your session cleanly, secure your card and cash, and verify your SMS alert.',
      icon: Icons.verified_user_outlined,
      accentIcon: Icons.receipt_long_outlined,
      illustrationCaption:
          'Welcome screen restored • Card & cash secured • SMS verified',
      keyPoints: [
        'Wait for the ATM screen to return to the welcome state before stepping away.',
        'Put your card, cash, and printed receipt away before leaving the kiosk.',
        'Verify that your bank SMS alert matches the exact amount withdrawn.',
      ],
    ),
  ];
}
