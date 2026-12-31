import 'package:material_ui/material_ui.dart';

/// Represents an ATM fraud threat with warning signs and prevention tips.
class FraudThreat {
  const FraudThreat({
    required this.id,
    required this.title,
    required this.severity,
    required this.icon,
    required this.summary,
    required this.warningSigns,
    required this.preventionTips,
  });

  final String id;
  final String title;
  final String severity;
  final IconData icon;
  final String summary;
  final List<String> warningSigns;
  final List<String> preventionTips;

  static const List<String> severities = ['All', 'Critical', 'High Risk'];

  static const List<FraudThreat> catalog = [
    FraudThreat(
      id: 'card_trapping',
      title: 'Card Trapping',
      severity: 'Critical',
      icon: Icons.credit_card_off_outlined,
      summary:
          'Physical sleeves or hooks inserted inside the ATM slot to trap your card.',
      warningSigns: [
        'Card slot feels abnormally tight, sticky, or resists card insertion.',
        'Small plastic tabs, tape, or metal strips visible at the slot opening.',
        'ATM screen shows an error or stalls while your card stays inside.',
      ],
      preventionTips: [
        'Never force your card into a tight or misaligned reader slot.',
        'Do not re-enter your PIN if a stranger suggests "unlocking" the card.',
        'Block or freeze your card immediately via your official banking app.',
      ],
    ),
    FraudThreat(
      id: 'skimming',
      title: 'Card Skimming',
      severity: 'Critical',
      icon: Icons.scanner_outlined,
      summary:
          'Counterfeit reader overlays placed over the real slot to copy card data.',
      warningSigns: [
        'Card reader bezel wobbles, protrudes unevenly, or looks newly glued.',
        'Color or texture of the reader does not match the rest of the ATM.',
        'Printed instructions near the slot look tampered with or covered.',
      ],
      preventionTips: [
        'Gently test the card reader bezel for looseness before inserting.',
        'Prefer chip-enabled or contactless ATMs inside bank branches.',
        'Enable instant SMS/app transaction alerts for every debit.',
      ],
    ),
    FraudThreat(
      id: 'shoulder_surfing',
      title: 'Shoulder Surfing',
      severity: 'High Risk',
      icon: Icons.visibility_outlined,
      summary:
          'Nearby individuals watching or filming your keypad entry to steal your PIN.',
      warningSigns: [
        'Someone standing closer than an arm’s length behind you in the queue.',
        'A bystander holding a phone angled toward the ATM keypad.',
        'Distractions such as dropped cash or loud questions while you type.',
      ],
      preventionTips: [
        'Always shield the keypad with your free hand when entering your PIN.',
        'Politely ask anyone standing too close to step back before starting.',
        'Cancel the transaction if someone tries to distract you mid-session.',
      ],
    ),
    FraudThreat(
      id: 'fake_assistance',
      title: 'Fake Assistance',
      severity: 'Critical',
      icon: Icons.person_off_outlined,
      summary:
          'Scammers posing as helpful bystanders or fake bank staff to swap cards or learn PINs.',
      warningSigns: [
        'A stranger immediately approaches when your card is stuck or delayed.',
        'Someone urges you to re-enter your PIN or dial a number taped to the ATM.',
        'Handwritten or crooked "helpline" stickers pasted over official bank labels.',
      ],
      preventionTips: [
        'Never accept help from strangers during an ATM transaction.',
        'Only call the official bank number printed on the back of your card.',
        'Keep your card in sight at all times and never hand it to anyone.',
      ],
    ),
    FraudThreat(
      id: 'suspicious_devices',
      title: 'Suspicious Devices',
      severity: 'Critical',
      icon: Icons.videocam_off_outlined,
      summary:
          'Hidden pinhole cameras, fake keypad overlays, or cash-dispense trap shutters.',
      warningSigns: [
        'Tiny holes or extra plastic trims mounted above the keypad.',
        'Keypad feels spongy, raised, or loose compared to standard metal keys.',
        'Cash dispenser shutter looks jammed, taped, or blocked.',
      ],
      preventionTips: [
        'Inspect the overhead visor above the keypad for pinhole lenses.',
        'Cancel and leave if the keypad feels raised or unresponsive.',
        'Report any suspicious attachment directly to the bank.',
      ],
    ),
    FraudThreat(
      id: 'phishing',
      title: 'ATM & Banking Phishing',
      severity: 'High Risk',
      icon: Icons.phishing_outlined,
      summary:
          'Fraudulent SMS, calls, or QR codes claiming ATM issues to steal OTPs or PINs.',
      warningSigns: [
        'Urgent messages claiming your ATM card is blocked and asking for a link click.',
        'Callers asking for your PIN, CVV, or OTP to "reverse a failed ATM debit".',
        'Unverified QR codes stuck on ATM kiosks promising instant support.',
      ],
      preventionTips: [
        'Banks never ask for your PIN, CVV, or OTP via call, SMS, or email.',
        'Never scan unknown QR codes taped to an ATM kiosk.',
        'Verify any account alert directly inside your official banking app.',
      ],
    ),
  ];
}
