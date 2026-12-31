import 'package:material_ui/material_ui.dart';

/// Represents an ATM safety learning module with explanation, real-world
/// example, case study, practical activity, and verified Indian banking guidance.
class SafetyModule {
  const SafetyModule({
    required this.id,
    required this.title,
    required this.category,
    required this.icon,
    required this.summary,
    required this.explanation,
    required this.example,
    required this.caseStudy,
    required this.practicalActivity,
    required this.indianGuidance,
    required this.steps,
  });

  final String id;
  final String title;
  final String category;
  final IconData icon;
  final String summary;
  final String explanation;
  final String example;
  final String caseStudy;
  final String practicalActivity;
  final String indianGuidance;
  final List<String> steps;

  static const List<String> categories = [
    'All',
    'ATM Fundamentals',
    'Pre-Visit Prep',
    'Hardware Safety',
    'PIN Protection',
    'Personal Safety',
    'Safe Transactions',
    'Emergency Response',
  ];

  static const List<SafetyModule> catalog = [
    SafetyModule(
      id: 'fundamentals',
      title: 'ATM Safety Fundamentals',
      category: 'ATM Fundamentals',
      icon: Icons.school_outlined,
      summary:
          'Core principles of physical, digital, and personal security at any ATM.',
      explanation:
          'ATMs connect your physical debit card to your bank account. Staying safe requires protecting three things at once: your physical card, your secret PIN, and your personal awareness.',
      example:
          'Example: Before inserting a card at a busy transit kiosk, a cardholder pauses for 5 seconds to check lighting, nearby bystanders, and the card slot—preventing both skimming and shoulder surfing.',
      caseStudy:
          'Case Study (Bengaluru Transit Kiosk): A commuter noticed a crooked sticker over the bank’s helpline label and switched to an inside-branch ATM, avoiding a fake-support card-swap scam.',
      practicalActivity:
          'Activity: Before your next ATM visit, perform a 5-second scan: lighting, CCTV dome, card-slot alignment, and personal space.',
      indianGuidance:
          'RBI Customer Protection (RBI/2017-18/15): Never share PINs, OTPs, or CVVs; customer negligence shifts liability until reported.',
      steps: [
        'Treat every ATM visit like handling cash in public—stay alert from arrival to departure.',
        'Never share your PIN, OTP, or card details with anyone, including people claiming to be bank staff.',
        'Cancel and leave immediately if anything about the machine or surroundings feels unusual.',
      ],
    ),
    SafetyModule(
      id: 'preparation',
      title: 'Preparation Before Visiting an ATM',
      category: 'Pre-Visit Prep',
      icon: Icons.fact_check_outlined,
      summary:
          'Plan your visit, secure your card, and enable bank alerts before leaving.',
      explanation:
          'Most ATM risks can be reduced before you even reach the machine. Preparing your card, transaction amount, and mobile banking alerts minimizes the time you spend exposed at the kiosk.',
      example:
          'Example: Enabling instant SMS/app transaction alerts before a trip ensures that if an unauthorized withdrawal occurs, you are notified within seconds and can freeze the card.',
      caseStudy:
          'Case Study (Pune): A cardholder with instant SMS alerts spotted an unauthorized midnight debit within 2 minutes, froze the card in-app, and reported within the 3-working-day Zero Liability window.',
      practicalActivity:
          'Activity: Open your official banking app today and verify SMS alerts, daily ATM withdrawal limits, and card-lock toggles.',
      indianGuidance:
          'RBI/2017-18/15: Instant bank alerts start the 3-working-day window for Zero Liability on third-party breaches.',
      steps: [
        'Enable instant SMS and app notifications for every card transaction.',
        'Decide your withdrawal amount in advance and have your card ready in hand.',
        'Save your bank’s official emergency helpline number in your phone contacts.',
      ],
    ),
    SafetyModule(
      id: 'surroundings',
      title: 'Safe Surroundings & Timing',
      category: 'Personal Safety',
      icon: Icons.location_on_outlined,
      summary:
          'Choose secure locations and stay alert before and after withdrawing cash.',
      explanation:
          'Isolated or poorly lit ATMs make it easier for thieves to tamper with hardware or target cardholders after a withdrawal. Bank-branch ATMs have better lighting, cameras, and security monitoring.',
      example:
          'Example: At night, choosing an ATM inside a well-lit bank lobby with a working security camera is far safer than using an unmonitored standalone kiosk on a quiet street.',
      caseStudy:
          'Case Study (Delhi NCR): Two loiterers inside a dimly lit cabin tried to distract a user by dropping ₹100 notes; the user cancelled, retrieved the card, and stepped into a nearby bank branch.',
      practicalActivity:
          'Activity: Identify two well-lit bank-branch ATMs near your home or workplace for regular use.',
      indianGuidance:
          'Emergency Safety: Call 112 if you face physical threats or active tampering at an ATM kiosk.',
      steps: [
        'Use ATMs in busy, well-lit areas or inside bank branches.',
        'Scan the area for anyone loitering too close or watching the keypad.',
        'Put cash and your card away immediately before stepping away from the machine.',
      ],
    ),
    SafetyModule(
      id: 'pin',
      title: 'PIN Privacy & Shoulder Surfing',
      category: 'PIN Protection',
      icon: Icons.password_outlined,
      summary:
          'Keep your PIN private from nearby bystanders and pinhole cameras.',
      explanation:
          'Shoulder surfing occurs when someone watches you enter your PIN, and pinhole cameras are tiny lenses hidden above keypads to record finger movements. Shielding the keypad blocks both threats.',
      example:
          'Example: Even when waiting alone in an ATM vestibule, cupping your free hand closely over the keypad prevents a hidden camera on the upper bezel from recording your PIN.',
      caseStudy:
          'Case Study (Mumbai): Police dismantled a hidden pinhole-camera strip glued under an ATM visor; cardholders who cupped their hand over the keypad kept their PINs unreadable.',
      practicalActivity:
          'Activity: Practice cupping your non-dominant hand directly over the keypad so the top and sides are shielded.',
      indianGuidance:
          'RBI Security Advisory: Never write your PIN on the card, wallet, or phone notes, and never re-enter it for bystanders.',
      steps: [
        'Always cup your free hand over the keypad while entering your PIN.',
        'Ask anyone standing too close to step back before starting.',
        'Inspect the top overhang above the keypad for suspicious pinhole cameras.',
      ],
    ),
    SafetyModule(
      id: 'hardware',
      title: 'Inspecting the ATM & Card Reader',
      category: 'Hardware Safety',
      icon: Icons.credit_card_outlined,
      summary:
          'Detect skimming overlays and tampered slots for strong card protection.',
      explanation:
          'Card skimmers are counterfeit readers attached over the real ATM slot to steal magnetic stripe data. They often look bulky, misaligned, or loosely attached with tape or glue.',
      example:
          'Example: A user gently tugs the green plastic card slot and notices it wobbles slightly—recognizing a possible skimmer, they cancel, walk away, and notify the bank.',
      caseStudy:
          'Case Study (Chennai): A loose green card bezel with glue residue was spotted during a routine pre-insert tug test, preventing cloning of dozens of cards at a busy market ATM.',
      practicalActivity:
          'Activity: Gently check the card bezel alignment and keypad firmness (no raised edges) before inserting your card.',
      indianGuidance:
          'RBI EMV Mandate & Cardless Cash: Prefer EMV chip/PIN or UPI cardless cash withdrawals where supported.',
      steps: [
        'Gently check if the card slot bezel feels loose, bulky, or misaligned.',
        'Look for mismatched colors, glue residue, or taped edges around the reader.',
        'Use contactless/tap-to-ATM where supported to reduce physical card insertion risk.',
      ],
    ),
    SafetyModule(
      id: 'transactions',
      title: 'Safe Transactions & Completion',
      category: 'Safe Transactions',
      icon: Icons.payments_outlined,
      summary:
          'Follow safe steps during cash dispensing, receipt handling, and session exit.',
      explanation:
          'Rushing at the end of a transaction is a common reason people leave cards or cash behind, or fall for distraction scams. Always confirm the session has fully closed.',
      example:
          'Example: After taking cash, a user waits for the welcome screen to reappear, takes their card and receipt, and verifies the SMS alert matches the exact amount withdrawn.',
      caseStudy:
          'Case Study (Hyderabad): After a ₹3,000 withdrawal failed to dispense cash, a user saved the Terminal ID and SMS alert; the bank auto-reversed the debit within T + 4 days.',
      practicalActivity:
          'Activity: Always wait for the idle welcome screen and match your SMS alert before stepping away.',
      indianGuidance:
          'RBI/2019-20/67 (Sept 20, 2019): Failed ATM debits must auto-reverse within T + 5 days, with ₹100/day suo moto delay compensation.',
      steps: [
        'Count cash discreetly at the machine and never display large bills in public.',
        'Press Cancel after finishing to ensure your session returns to the welcome screen.',
        'Take or shred your printed receipt—never leave it in the kiosk bin.',
      ],
    ),
    SafetyModule(
      id: 'emergency',
      title: 'Card Retention & Failed Dispense',
      category: 'Emergency Response',
      icon: Icons.support_agent_outlined,
      summary:
          'Know what to do if the ATM keeps your card or does not dispense cash.',
      explanation:
          'Fraudsters sometimes jam card slots and then offer "help" to trick you into entering your PIN again. Never accept assistance from strangers or call numbers taped to the machine.',
      example:
          'Example: When an ATM fails to dispense cash after debiting the account, the user photographs the screen error/ATM ID, leaves the kiosk, and reports it through the official bank app.',
      caseStudy:
          'Case Study (Jaipur): A card was retained by a trapped slot; the owner froze the card in-app within 90 seconds and escalated an unresolved dispute after 30 days via cms.rbi.org.in.',
      practicalActivity:
          'Activity: Memorize India’s official helplines: 1930 (Cyber Crime), 14448 (RBI Ombudsman), and 112 (Emergency Police).',
      indianGuidance:
          'RB-IOS 2021 (Nov 12, 2021): Escalate unresolved bank complaints after 30 days at https://cms.rbi.org.in; report fraud at 1930 / https://cybercrime.gov.in.',
      steps: [
        'Never accept help from strangers offering to "fix" or restart the ATM.',
        'Call your bank using the official number on the back of your card or banking app.',
        'Freeze or block the card immediately through your bank app if it is retained.',
      ],
    ),
  ];
}
