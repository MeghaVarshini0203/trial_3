import 'package:material_ui/material_ui.dart';

/// Represents an emergency scenario with immediate, non-credential action steps.
class EmergencyScenario {
  const EmergencyScenario({
    required this.id,
    required this.title,
    required this.icon,
    required this.summary,
    required this.immediateActions,
    required this.bankContactGuidance,
  });

  final String id;
  final String title;
  final IconData icon;
  final String summary;
  final List<String> immediateActions;
  final String bankContactGuidance;

  static const List<EmergencyScenario> scenarios = [
    EmergencyScenario(
      id: 'suspected_fraud',
      title: 'Suspected ATM Fraud',
      icon: Icons.warning_amber_rounded,
      summary:
          'You suspect a skimmer, phishing call, or fake assistance attempt.',
      immediateActions: [
        'Stop immediately and do not enter your PIN or share any OTP.',
        'Call the National Cyber Crime Helpline 1930 within the golden hour if money was debited.',
        'File a formal report at https://cybercrime.gov.in and save the acknowledgement number.',
      ],
      bankContactGuidance:
          'Contact your bank only via its official mobile app or the verified number printed on the back of your card—never call numbers taped to an ATM.',
    ),
    EmergencyScenario(
      id: 'lost_card',
      title: 'Lost or Stolen Card',
      icon: Icons.credit_card_off_outlined,
      summary:
          'Your debit or credit card is missing, stolen, or retained inside an ATM.',
      immediateActions: [
        'Freeze or hotlist the card immediately using your official banking app or internet banking.',
        'If app access is unavailable, call your bank’s official 24x7 card-blocking helpline.',
        'Request a replacement card and monitor recent SMS/app alerts for any unauthorized activity.',
      ],
      bankContactGuidance:
          'When calling your bank, verify your identity through official bank prompts—never read out your ATM PIN or full card CVV.',
    ),
    EmergencyScenario(
      id: 'suspicious_activity',
      title: 'Suspicious ATM Activity',
      icon: Icons.visibility_outlined,
      summary:
          'Loose card slot, raised keypad, pinhole camera, or loiterers watching you.',
      immediateActions: [
        'Press Cancel, retrieve your card (if inserted), and step away to a safe, well-lit place.',
        'Do not confront suspicious individuals or remove suspected tampering devices.',
        'Call 112 if you feel physically threatened at or near the ATM kiosk.',
      ],
      bankContactGuidance:
          'Report the ATM Terminal ID and location to your bank’s official customer care or branch manager so the machine can be inspected.',
    ),
    EmergencyScenario(
      id: 'unauthorized_transactions',
      title: 'Unauthorized Transactions',
      icon: Icons.gpp_bad_outlined,
      summary:
          'You received an SMS or email alert for a withdrawal or debit you did not authorize.',
      immediateActions: [
        'Block your card immediately via your bank app or official bank helpline.',
        'Notify your bank in writing/email within 3 working days (RBI Zero Liability rule for third-party breaches).',
        'Call 1930 and log the incident on https://cybercrime.gov.in; escalate to https://cms.rbi.org.in if unresolved after 30 days.',
      ],
      bankContactGuidance:
          'Share only the transaction date, amount, and reference ID from your SMS/statement—never share your PIN, OTP, or net-banking password.',
    ),
  ];
}

/// Verified Indian official emergency and banking reporting channel.
class ReportingChannel {
  const ReportingChannel({
    required this.name,
    required this.contact,
    required this.description,
    required this.icon,
  });

  final String name;
  final String contact;
  final String description;
  final IconData icon;

  static const List<ReportingChannel> indianChannels = [
    ReportingChannel(
      name: 'National Cyber Crime Helpline',
      contact: '1930 (24x7 Toll-Free)',
      description:
          'Report financial fraud immediately to help freeze siphoned funds.',
      icon: Icons.phone_in_talk_outlined,
    ),
    ReportingChannel(
      name: 'National Cyber Crime Portal',
      contact: 'https://cybercrime.gov.in',
      description:
          'Official Government of India portal to file and track cybercrime complaints.',
      icon: Icons.language_outlined,
    ),
    ReportingChannel(
      name: 'RBI Integrated Ombudsman Portal',
      contact: 'https://cms.rbi.org.in',
      description:
          'Escalate unresolved bank complaints after 30 days under RB-IOS 2021.',
      icon: Icons.account_balance_outlined,
    ),
    ReportingChannel(
      name: 'RBI Toll-Free Contact Centre',
      contact: '14448',
      description:
          'Guidance on filing or tracking complaints with the RBI Ombudsman.',
      icon: Icons.support_agent_outlined,
    ),
    ReportingChannel(
      name: 'Emergency Police / Public Safety',
      contact: '112',
      description:
          'Call if you face physical danger or active tampering at an ATM.',
      icon: Icons.local_police_outlined,
    ),
  ];
}
