import 'package:material_ui/material_ui.dart';

/// Represents a categorized daily ATM safety tip.
class DailySafetyTip {
  const DailySafetyTip({
    required this.id,
    required this.category,
    required this.title,
    required this.tip,
    required this.dateLabel,
    required this.icon,
  });

  final String id;
  final String category;
  final String title;
  final String tip;
  final String dateLabel;
  final IconData icon;

  String get shareText => 'Cashora ATM Safety Tip — $title ($category): $tip';

  static const List<String> categories = [
    'All',
    'Hardware Check',
    'PIN & Keypad',
    'Surroundings',
    'Post-Transaction',
  ];

  static const List<DailySafetyTip> catalog = [
    DailySafetyTip(
      id: 'tip_0',
      category: 'Hardware Check',
      title: 'Tug the Card Reader Bezel',
      tip:
          'Always tug gently on the card reader bezel before inserting your card to spot loose skimming overlays.',
      dateLabel: 'Today',
      icon: Icons.credit_card_outlined,
    ),
    DailySafetyTip(
      id: 'tip_1',
      category: 'PIN & Keypad',
      title: 'Shield the Keypad Every Time',
      tip:
          'Cup your free hand over the keypad when entering your PIN—even if nobody is standing behind you.',
      dateLabel: 'Yesterday',
      icon: Icons.lock_outline,
    ),
    DailySafetyTip(
      id: 'tip_2',
      category: 'Surroundings',
      title: 'Prefer Bank-Branch ATMs',
      tip:
          'Prefer ATMs inside well-lit bank branches over isolated street kiosks, especially after dark.',
      dateLabel: '2 days ago',
      icon: Icons.location_on_outlined,
    ),
    DailySafetyTip(
      id: 'tip_3',
      category: 'Post-Transaction',
      title: 'Verify Your SMS Alert',
      tip:
          'Wait for the welcome screen to return, secure your card and cash, and verify your SMS debit alert matches the exact withdrawal.',
      dateLabel: '3 days ago',
      icon: Icons.sms_outlined,
    ),
    DailySafetyTip(
      id: 'tip_4',
      category: 'PIN & Keypad',
      title: 'Check Above the Keypad',
      tip:
          'Look at the upper visor above the keypad for tiny pinholes or extra plastic trims that could hide a camera.',
      dateLabel: '4 days ago',
      icon: Icons.videocam_off_outlined,
    ),
    DailySafetyTip(
      id: 'tip_5',
      category: 'Hardware Check',
      title: 'Reject Unsolicited ATM Help',
      tip:
          'If your card gets stuck or delayed, never accept help from strangers; freeze your card via your official banking app.',
      dateLabel: '5 days ago',
      icon: Icons.person_off_outlined,
    ),
  ];
}
