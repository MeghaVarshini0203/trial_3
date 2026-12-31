/// Difficulty levels for Cashora's ATM Safety Quiz.
enum QuizDifficulty {
  beginner('Beginner'),
  intermediate('Intermediate'),
  advanced('Advanced');

  const QuizDifficulty(this.label);
  final String label;
}

/// Represents a multiple-choice ATM safety or scenario quiz question.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.difficulty,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    this.isScenario = false,
  });

  final int id;
  final QuizDifficulty difficulty;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final bool isScenario;

  static List<QuizQuestion> forDifficulty(QuizDifficulty difficulty) {
    return catalog.where((q) => q.difficulty == difficulty).toList();
  }

  /// Returns a deterministic 5-question Daily Quiz set for [date].
  static List<QuizQuestion> dailyQuestions(DateTime date) {
    final seed = date.year * 10000 + date.month * 100 + date.day;
    final start = seed % catalog.length;
    return List<QuizQuestion>.generate(
      5,
      (i) => catalog[(start + i * 7) % catalog.length],
    );
  }

  static final List<QuizQuestion> catalog = _buildCatalog();

  static List<QuizQuestion> _buildCatalog() {
    const core = <QuizQuestion>[
      // Beginner core (0..11)
      QuizQuestion(
        id: 0,
        difficulty: QuizDifficulty.beginner,
        question: 'What should you do if the ATM card slot feels loose or bulky?',
        options: [
          'Push the card in harder',
          'Cancel and use another trusted ATM',
          'Ask a stranger nearby to check it',
        ],
        correctIndex: 1,
        explanation:
            'A loose or bulky bezel can indicate a card skimmer. Walk away and report it to the bank.',
      ),
      QuizQuestion(
        id: 1,
        difficulty: QuizDifficulty.beginner,
        question: 'What is the safest way to enter your PIN at an ATM?',
        options: [
          'Cover the keypad with your free hand',
          'Say the digits softly to remember them',
          'Enter it quickly without looking',
        ],
        correctIndex: 0,
        explanation:
            'Shielding the keypad blocks both shoulder surfers and hidden pinhole cameras.',
      ),
      QuizQuestion(
        id: 2,
        difficulty: QuizDifficulty.beginner,
        question: 'Which ATM location is generally safest to use?',
        options: [
          'An unlit standalone kiosk on a quiet street',
          'An ATM inside a well-lit bank branch with CCTV',
          'Any ATM with a handwritten helpline sticker',
        ],
        correctIndex: 1,
        explanation:
            'Bank-branch ATMs have better lighting, security cameras, and regular hardware inspections.',
      ),
      QuizQuestion(
        id: 3,
        difficulty: QuizDifficulty.beginner,
        isScenario: true,
        question:
            'Scenario: A stranger standing behind you asks why the ATM is slow and leans closer. What should you do?',
        options: [
          'Continue entering your PIN quickly',
          'Pause, ask them to step back, or cancel and leave',
          'Let them press the buttons for you',
        ],
        correctIndex: 1,
        explanation:
            'Maintain personal space around the ATM keypad and cancel if someone crowds you.',
      ),
      QuizQuestion(
        id: 4,
        difficulty: QuizDifficulty.beginner,
        question: 'What should you do with your printed ATM receipt?',
        options: [
          'Throw it in the open kiosk bin',
          'Take it with you or shred it securely',
          'Leave it on top of the ATM',
        ],
        correctIndex: 1,
        explanation:
            'Receipts contain partial account/transaction details; take or shred them.',
      ),
      QuizQuestion(
        id: 5,
        difficulty: QuizDifficulty.beginner,
        question: 'Before leaving an ATM, what should you confirm on the screen?',
        options: [
          'The screen has returned to the welcome/home state',
          'The card slot light is still blinking',
          'Another person is waiting outside',
        ],
        correctIndex: 0,
        explanation:
            'Confirming the welcome screen ensures your banking session is completely closed.',
      ),

      // Intermediate core (6..11)
      QuizQuestion(
        id: 6,
        difficulty: QuizDifficulty.intermediate,
        question: 'If an ATM retains your card, what should you do first?',
        options: [
          'Leave the kiosk and wait until tomorrow',
          'Accept help from a stranger offering a phone',
          'Contact your bank via the official app or helpline to block the card',
        ],
        correctIndex: 2,
        explanation:
            'Immediately freeze or block your card using your bank’s official app or verified helpline.',
      ),
      QuizQuestion(
        id: 7,
        difficulty: QuizDifficulty.intermediate,
        question:
            'Under RBI guidelines, within how many days must a bank auto-reverse a failed ATM debit where cash was not dispensed?',
        options: [
          'T + 5 calendar days',
          'T + 15 calendar days',
          'T + 30 calendar days',
        ],
        correctIndex: 0,
        explanation:
            'RBI Circular RBI/2019-20/67 mandates auto-reversal within T + 5 calendar days, with ₹100/day compensation for delays beyond that.',
      ),
      QuizQuestion(
        id: 8,
        difficulty: QuizDifficulty.intermediate,
        question:
            'What does a tiny hole or extra plastic trim mounted above the ATM keypad often indicate?',
        options: [
          'A routine ventilation slot',
          'A possible hidden pinhole camera targeting your PIN',
          'A built-in receipt scanner',
        ],
        correctIndex: 1,
        explanation:
            'Fraudsters hide pinhole cameras above keypads to record PIN entries. Always shield the keypad and switch ATMs if anything looks suspicious.',
      ),
      QuizQuestion(
        id: 9,
        difficulty: QuizDifficulty.intermediate,
        isScenario: true,
        question:
            'Scenario: Your account is debited ₹5,000 at an ATM, but no cash comes out. What evidence should you keep?',
        options: [
          'Only a verbal note to a bystander',
          'Printed slip/SMS alert, ATM Terminal ID, date, and exact time',
          'Your ATM PIN written on paper',
        ],
        correctIndex: 1,
        explanation:
            'Keep the ATM ID, timestamp, and SMS/printed record to file an accurate dispute.',
      ),

      // Advanced core (10..12)
      QuizQuestion(
        id: 10,
        difficulty: QuizDifficulty.advanced,
        question:
            'For a third-party breach causing an unauthorized withdrawal, within how many working days must you notify your bank for Zero Liability?',
        options: [
          'Within 3 working days of receiving the bank alert',
          'Within 14 working days',
          'Within 30 working days',
        ],
        correctIndex: 0,
        explanation:
            'Under RBI Circular RBI/2017-18/15, notifying your bank within 3 working days of receiving the alert provides Zero Liability for third-party breaches.',
      ),
      QuizQuestion(
        id: 11,
        difficulty: QuizDifficulty.advanced,
        question:
            'Which official Indian toll-free helpline should you call immediately during the golden hour after financial cyber fraud?',
        options: [
          '1930',
          '1800-000-000',
          '1099',
        ],
        correctIndex: 0,
        explanation:
            '1930 is India’s 24x7 National Cyber Crime Helpline, paired with the official reporting portal https://cybercrime.gov.in.',
      ),
      QuizQuestion(
        id: 12,
        difficulty: QuizDifficulty.advanced,
        question:
            'If your bank does not resolve an ATM complaint within 30 days, where can you escalate it for free?',
        options: [
          'Any social media comment section',
          'RBI Integrated Ombudsman Portal (https://cms.rbi.org.in)',
          'A private third-party recovery agency',
        ],
        correctIndex: 1,
        explanation:
            'Under the Reserve Bank – Integrated Ombudsman Scheme, 2021, you can escalate unresolved complaints after 30 days via https://cms.rbi.org.in or call 14448.',
      ),
    ];

    const beginnerTopics = <(String, String, String, String)>[
      ('lighting around an ATM kiosk', 'Well-lit and visible', 'Dark and isolated', 'Use well-lit ATMs so bystanders and cameras have clear visibility.'),
      ('checking the keypad before typing', 'Firm and flush with the frame', 'Spongy, raised, or loose', 'A raised or spongy keypad can hide a fake PIN overlay.'),
      ('having your card ready before arriving', 'Reduces time spent exposed at the ATM', 'Increases your withdrawal limit', 'Preparing your card beforehand minimizes your time at the kiosk.'),
      ('counting dispensed cash', 'Discreetly at the machine before stepping out', 'Loudly in the parking lot', 'Count cash discreetly and secure it before leaving the kiosk.'),
      ('keeping your ATM PIN secret', 'Never share it with anyone, even bank staff', 'Write it on the back of your card', 'Banks never ask for your PIN; never write it on your card.'),
      ('receiving unsolicited help at an ATM', 'Politely decline and cancel if needed', 'Hand over your card to speed things up', 'Never hand your card or reveal your PIN to helpful strangers.'),
      ('using contactless tap-to-ATM', 'Reduces physical card-skimming risk', 'Disables your bank SMS alerts', 'Tap/NFC where supported avoids inserting the magnetic stripe.'),
      ('checking for glue or tape residue', 'Possible sign of a tampered card slot', 'Normal factory maintenance', 'Glue, tape, or mismatched plastic around the slot is a tampering red flag.'),
      ('choosing an ATM at night', 'Inside a guarded bank lobby or busy area', 'On an empty, unlit side road', 'Prefer guarded bank-branch ATMs after dark.'),
      ('entering a wrong PIN repeatedly', 'May temporarily lock or retain your card', 'Doubles your daily limit', 'Stop and verify rather than guessing after two failed attempts.'),
      ('using an ATM with a cracked screen or error', 'Switch to another trusted ATM', 'Insert your card multiple times', 'Avoid malfunctioning machines that may trap cards or fail mid-session.'),
      ('carrying your debit card safely', 'Keep it in a secure wallet, never loose', 'Lend it to friends for errands', 'Only the cardholder should use the card and know the PIN.'),
      ('setting SMS transaction alerts', 'Alerts you immediately to any debit', 'Slows down ATM cash dispensing', 'Instant SMS/app alerts help you spot unauthorized debits right away.'),
      ('pressing Cancel after a transaction', 'Ensures your session closes cleanly', 'Reverses your last withdrawal', 'Pressing Cancel returns the machine to its idle welcome screen.'),
      ('scanning unknown QR codes stuck on ATMs', 'Avoid—they may be phishing links', 'Always scan for bonus rewards', 'Stickers with QR codes on kiosks are often phishing traps.'),
      ('sharing an OTP received during a call', 'Never share OTPs with any caller', 'Share only if they know your name', 'OTPs authorize debits; legitimate bank staff never ask for them.'),
      ('leaving cash uncollected in the tray', 'Collect cash promptly before the shutter closes', 'Wait 10 minutes outside', 'Collect cash immediately when dispensed so it is not retracted or taken.'),
      ('standing in an ATM queue', 'Wait behind the privacy line', 'Stand directly over the user’s shoulder', 'Respect privacy lines and expect others to stay behind yours.'),
      ('storing bank helpline numbers', 'Save official numbers from your bank app/card', 'Use numbers taped to the ATM wall', 'Tamperers often paste fake helpline stickers on ATM walls.'),
      ('updating your PIN periodically', 'Use a non-obvious combination, not your birth year', 'Use 1234 or 0000 for speed', 'Avoid sequential digits or birthdates for your ATM PIN.'),
      ('noticing a jammed cash shutter', 'Do not pry it open; contact your bank', 'Pull it open with keys', 'Forcing the shutter can damage the machine and complicate disputes.'),
      ('using public Wi-Fi near an ATM for banking', 'Avoid public Wi-Fi for banking apps', 'Always connect to open Wi-Fi', 'Use mobile data or trusted networks when checking your bank app.'),
      ('getting distracted by dropped money near an ATM', 'Secure your card and cancel before looking away', 'Leave your card in the slot while helping', 'Distraction scams use dropped cash to swap cards or read PINs.'),
      ('receiving torn or damaged notes from an ATM', 'Keep the receipt and report to the bank branch', 'Discard the notes', 'Banks replace soiled/mutilated notes when reported with the receipt.'),
      ('using an ATM in an unfamiliar city', 'Prefer major bank-branch ATMs', 'Use any unmarked kiosk', 'Major bank-branch ATMs offer better security and camera coverage.'),
      ('checking your bank balance regularly', 'Helps detect unauthorized debits early', 'Is only needed once a year', 'Regular statement checks help you report discrepancies within RBI timelines.'),
      ('enabling international usage when not traveling', 'Keep it disabled until needed', 'Leave it permanently enabled', 'Disabling unused channels reduces exposure to cross-border card fraud.'),
      ('setting daily ATM withdrawal limits', 'Caps potential loss if a card is compromised', 'Prevents you from checking balance', 'Sensible daily limits protect your account balance.'),
      ('protecting your card magnetic stripe', 'Keep away from strong magnets and skimmers', 'Rub it before every insert', 'Chip + PIN and contactless transactions are far safer than magnetic stripe.'),
      ('noticing two people loitering inside the ATM cabin', 'Wait outside or use another ATM', 'Enter and ask them to hold your bag', 'Avoid entering an enclosed ATM cabin with suspicious loiterers.'),
    ];

    const intermediateTopics = <(String, String, String, String)>[
      ('Scenario: ATM screen freezes after you enter your PIN', 'Press Cancel, wait briefly, and monitor your bank app', 'Leave immediately without checking', 'Wait briefly for timeout/card return and verify your account statement.'),
      ('Scenario: A sticker on the ATM says "Card stuck? Call this number"', 'Ignore the sticker and call the official bank number on your card', 'Call the sticker number immediately', 'Fake helpline stickers connect you to scammers who ask for your PIN.'),
      ('Scenario: You receive ₹4,000 instead of ₹5,000 debited', 'Count under the ATM camera, keep receipt, and report the same day', 'Accept the loss and walk away', 'ATM cassette logs and CCTV help banks verify partial-dispense claims.'),
      ('Card trapping device detection', 'Card slot feels tight or shows plastic/metal tabs', 'ATM prints a normal receipt', 'Physical traps block card ejection; never force a card into a tight slot.'),
      ('Shadow reversal timeline for unauthorized electronic debits (RBI)', '10 working days from customer notification', '60 working days', 'RBI/2017-18/15 requires shadow reversal within 10 working days.'),
      ('Maximum time for bank to resolve an unauthorized-transaction complaint (RBI)', '90 days from receipt of complaint', '365 days', 'Banks must establish liability and resolve within 90 days under RBI rules.'),
      ('Compensation for failed ATM reversal beyond T + 5 days', '₹100 per day of delay credited suo moto', '₹10 per week only if requested', 'RBI/2019-20/67 mandates automatic ₹100/day compensation beyond T + 5.'),
      ('Burden of proving customer liability in unauthorized transactions', 'Lies on the bank', 'Lies on the ATM guard', 'RBI guidelines place the burden of proving customer liability on the bank.'),
      ('Scenario: Someone offers to "clean" your card to make it work', 'Refuse—they may be trying to skim or swap your card', 'Hand them your card for a moment', 'Card-swapping scams often happen when someone handles your card.'),
      ('Phishing SMS claiming your ATM card is blocked with a link', 'Delete it and verify directly in your official banking app', 'Click the link and enter your PIN', 'Never click unknown links or enter card/PIN details on external pages.'),
      ('Limited liability reporting window for third-party breaches (RBI)', '4 to 7 working days after bank alert', '30 to 45 days', 'Reporting within 3 working days gives Zero Liability; 4–7 days is capped.'),
      ('When customer negligence causes an unauthorized debit', 'Customer bears loss until they report it to the bank', 'Bank pays double automatically', 'Report immediately—any loss occurring after reporting shifts to the bank.'),
      ('Scenario: ATM runs out of receipt paper after a failed dispense', 'Note the ATM Terminal ID, time, and SMS alert', 'You cannot file a complaint without paper', 'Electronic logs, ATM ID, and SMS alerts are valid evidence for disputes.'),
      ('Checking for a fake card-reader overlay', 'Compare color, alignment, and wiggle the bezel gently', 'Tap the screen five times', 'Overlay skimmers often protrude or feel slightly loose when tested.'),
      ('PIN pad privacy shield', 'Use your free hand even if the booth is empty', 'Only shield when a crowd is present', 'Overhead pinhole cameras can record unshielded PINs even in empty booths.'),
      ('Scenario: A caller claims to be from RBI asking for your OTP', 'Hang up—RBI never calls asking for OTPs or PINs', 'Read out the OTP to avoid account freeze', 'RBI and banks never request OTPs, PINs, or CVVs over phone or SMS.'),
      ('What "T" stands for in RBI T + 5 reversal rules', 'Calendar date of the transaction', 'Tuesday of the next week', 'T is the calendar date on which the failed ATM transaction occurred.'),
      ('Why you should block a retained card immediately', 'Prevents anyone from retrieving and misusing it later', 'It speeds up cash dispensing', 'Hotlisting via your bank app prevents unauthorized use of a trapped card.'),
      ('Using UPI/cardless cash withdrawal where supported', 'Avoids inserting a physical card into the slot', 'Requires sharing your PIN aloud', 'Cardless/UPI ATM cash eliminates physical card-skimming exposure.'),
      ('Scenario: You see a tiny black dot above the keypad', 'Cancel and use another ATM; report to the bank', 'Cover the dot with your card', 'A tiny lens or pinhole above the keypad may be a covert camera.'),
      ('When should you file a police/cybercrime report for ATM fraud?', 'Promptly alongside notifying your bank and calling 1930', 'Only after 6 months', 'Early reporting via 1930 and cybercrime.gov.in helps freeze funds.'),
      ('What a bank-branch ATM offers over isolated kiosks', 'CCTV monitoring, lighting, and regular staff checks', 'Higher interest rates', 'Branch ATMs are regularly inspected for tampering.'),
      ('Scenario: Two debits appear for one withdrawal', 'Save SMS alerts and raise a duplicate-debit dispute with your bank', 'Wait a year before checking', 'Promptly reporting duplicate debits triggers reversal tracking.'),
      ('Why you should never re-enter your PIN for a stranger', 'They may have jammed the slot and want to capture your PIN', 'It resets the ATM language', 'Fake helpers trick victims into re-typing PINs while watching.'),
      ('Keeping your mobile number updated with your bank', 'Ensures you receive real-time debit alerts within seconds', 'Is optional for ATM safety', 'Without instant alerts, you may miss the 3-working-day Zero Liability window.'),
      ('Scenario: Cash dispenser shutter stays closed after debit sound', 'Wait 60 seconds, save details, and report failed dispense', 'Insert another card immediately', 'Wait briefly to confirm no late dispense, then log a failed-transaction complaint.'),
      ('Why magnetic-stripe-only cards were phased out for EMV chips', 'EMV chips are much harder to clone than magnetic stripes', 'Chips hold more cash', 'EMV chip + PIN significantly reduces card cloning risk.'),
      ('Checking your bank’s official app before calling support', 'Verifies the real customer-care number and card-freeze toggle', 'Deletes your transaction history', 'Always get helpline numbers from your official banking app or card back.'),
      ('Scenario: You spot loose wires under the ATM card reader', 'Do not touch them; leave and alert the bank', 'Pull the wires out', 'Do not tamper with suspected devices—step away and notify the bank.'),
      ('Why you should never write your PIN in your phone notes unencrypted', 'Anyone accessing your unlocked phone could read it', 'It drains the battery', 'Memorize your PIN and never store it in plain text.'),
      ('How long you have to approach the RBI Ombudsman after no bank reply', 'After 30 days from your complaint (within 1 year + 30 days)', 'Within 24 hours of the ATM visit', 'Under RB-IOS 2021, wait 30 days for bank resolution before escalating.'),
      ('What toll-free number connects to the RBI Contact Centre?', '14448', '10000', '14448 is the official RBI toll-free helpline for Ombudsman guidance.'),
    ];

    const advancedTopics = <(String, String, String, String)>[
      ('Official RBI Integrated Ombudsman portal URL', 'https://cms.rbi.org.in', 'https://rbi-help-desk.com', 'Always verify the official .rbi.org.in domain before submitting complaints.'),
      ('Official Government of India cybercrime reporting portal', 'https://cybercrime.gov.in', 'https://cyber-help-india.org', 'Use only the official .gov.in portal to file cybercrime complaints.'),
      ('RBI Circular governing failed-transaction TAT & compensation', 'RBI/2019-20/67 (September 20, 2019)', 'RBI/2010-11/01', 'RBI/2019-20/67 harmonised failed-transaction reversal timelines.'),
      ('RBI Circular governing Zero Liability in unauthorized electronic transactions', 'RBI/2017-18/15 (July 6, 2017)', 'RBI/2005-06/10', 'RBI/2017-18/15 defines Zero, Limited, and Customer liability.'),
      ('Three schemes merged into RB-IOS 2021', 'Banking, NBFC, and Digital Transactions Ombudsman schemes', 'Only Credit Card schemes', 'RB-IOS 2021 created a "One Nation, One Ombudsman" framework.'),
      ('Effective date of RBI failed-transaction TAT circular RBI/2019-20/67', 'October 15, 2019', 'January 1, 2025', 'Issued September 20, 2019 and effective from October 15, 2019.'),
      ('Launch date of Reserve Bank – Integrated Ombudsman Scheme', 'November 12, 2021', 'August 15, 2015', 'RB-IOS 2021 was launched on November 12, 2021.'),
      ('Is a separate claim required for ₹100/day failed ATM delay compensation?', 'No—banks must credit it suo moto (automatically)', 'Yes, via court affidavit', 'Compensation beyond T + 5 days must be credited automatically.'),
      ('What happens if you report a third-party breach after 7 working days?', 'Liability is determined by the bank’s Board-approved policy', 'Automatic 200% refund', 'Prompt reporting within 3 working days is essential for Zero Liability.'),
      ('Scenario: Bank rejects your failed-ATM claim after 30 days', 'Escalate with evidence to https://cms.rbi.org.in or call 14448', 'Accept the rejection as final', 'Rejection or unsatisfactory reply qualifies for RBI Ombudsman escalation.'),
      ('Why golden-hour reporting to 1930 matters in fraud', 'Helps authorities freeze siphoned funds before withdrawal', 'Resets your ATM PIN remotely', 'Rapid 1930 reporting triggers inter-bank lien/hold workflows.'),
      ('Centralised Receipt and Processing Centre (CRPC) email for RBI Ombudsman', 'crpc@rbi.org.in', 'support@rbi-cards.net', 'Complaints can be filed on cms.rbi.org.in or emailed to crpc@rbi.org.in.'),
      ('What does "deficiency in service" mean under RB-IOS 2021?', 'Shortcoming or inadequacy in any financial service by a Regulated Entity', 'Only physical branch closure', 'RB-IOS 2021 uses broad deficiency-in-service grounds.'),
      ('Scenario: Card is skimmed at an ATM and used 2 days later', 'Block card, report within 3 working days for Zero Liability, call 1930', 'Wait 2 weeks to see if it stops', 'Reporting within 3 working days protects you under Zero Liability.'),
      ('Maximum time limit to file with RBI Ombudsman after bank reply', 'Within 1 year of receiving the bank’s reply', 'Within 48 hours', 'Complaints must be filed within 1 year of bank reply (or 1 year + 30 days if no reply).'),
      ('Which entities are covered under RB-IOS 2021?', 'Commercial banks, RRBs, eligible UCBs, NBFCs, and payment participants', 'Only private wallets', 'All major RBI-regulated banks and payment system participants are covered.'),
      ('Why cash-dispense trap shutters are dangerous', 'They physically block cash so scammers can collect it after you leave', 'They erase your PIN', 'If cash does not emerge after debit sounds, wait, check shutter, and report.'),
      ('Best practice when an ATM keypad has an unusual raised rim', 'Cancel immediately and report suspicious hardware', 'Press harder on every key', 'Raised keypad overlays capture PIN keystrokes.'),
      ('Scenario: Bank fails to shadow-reverse an unauthorized debit in 10 working days', 'Cite RBI/2017-18/15 in writing and prepare Ombudsman escalation', 'Delete your bank app', 'Citing the circular and keeping written logs strengthens your escalation.'),
      ('How Cashora protects user privacy during ATM education', 'Zero collection of PINs, OTPs, card numbers, or credentials', 'Cloud-syncing your card CVV', 'Cashora never asks for or stores any banking credentials.'),
      ('Emergency police helpline across India', '112', '999', 'Call 112 if you face physical danger at an ATM.'),
      ('Why you should disable contactless/international limits when unused', 'Reduces attack surface if a card is lost or skimmed', 'Increases ATM cash speed', 'Channel-level card controls limit exposure.'),
      ('What to verify before calling any bank helpline', 'Confirm it is from the card back, official app, or bank website', 'Check if it is written in marker on the ATM', 'Never trust handwritten or taped numbers on an ATM.'),
      ('Scenario: You suspect a fake bank staff member outside an ATM', 'Do not share card or PIN; step inside the branch or leave', 'Show them your card to verify', 'Legitimate bank staff never inspect your PIN or card outside.'),
      ('Why ATM camera coverage matters in disputes', 'CCTV + electronic journal logs resolve disputed cash dispenses', 'It prints color receipts', 'Noting exact time and ATM ID helps banks pull CCTV and EJ logs.'),
      ('What to do if you accidentally shared an OTP on a phishing call', 'Freeze card/account immediately, call 1930, and report on cybercrime.gov.in', 'Turn off your phone for a week', 'Immediate blocking and 1930 reporting limit further loss.'),
      ('Why you should check account statements monthly even with SMS alerts', 'Catches small recurring or missed unauthorized debits', 'Required by ATM hardware', 'Monthly reconciliation ensures nothing slips past missed alerts.'),
      ('What "suo moto" means in RBI compensation rules', 'On its own motion—without the customer needing to file a claim', 'Only after a lawyer’s notice', 'Banks must pay ₹100/day delay compensation automatically.'),
      ('How Cashora’s Progress & Quiz system reinforces safety', 'Tracks lessons, scenarios, checklists, and verified RBI rights offline', 'Stores your bank balance', 'All learning progress stays locally on your device.'),
      ('Best response to a suspicious QR code on an ATM kiosk', 'Do not scan it; report it to the bank branch', 'Scan it to check balance', 'Unknown QR codes can trigger malicious payments or phishing sites.'),
      ('Why you should keep your bank’s official app updated', 'Provides instant card-lock toggles and security patches', 'Changes your ATM PIN automatically', 'Official banking apps give immediate card-freeze control.'),
      ('What to do if an ATM dispenses counterfeit or suspect notes', 'Hold the notes under the ATM camera, keep receipt, and report to the bank immediately', 'Spend them quickly', 'Keeping the receipt and reporting to the bank documents the incident.'),
    ];

    final list = <QuizQuestion>[...core];
    var nextId = list.length;

    for (final item in beginnerTopics) {
      list.add(
        QuizQuestion(
          id: nextId++,
          difficulty: QuizDifficulty.beginner,
          isScenario: item.$1.startsWith('Scenario:'),
          question: item.$1.startsWith('Scenario:')
              ? item.$1
              : 'What is the safest practice regarding ${item.$1}?',
          options: [item.$2, item.$3, 'Ignore it completely'],
          correctIndex: 0,
          explanation: item.$4,
        ),
      );
    }

    for (final item in intermediateTopics) {
      list.add(
        QuizQuestion(
          id: nextId++,
          difficulty: QuizDifficulty.intermediate,
          isScenario: item.$1.startsWith('Scenario:'),
          question: item.$1.startsWith('Scenario:')
              ? item.$1
              : 'Which statement is accurate regarding ${item.$1}?',
          options: [item.$3, item.$2, 'Wait 90 days before taking any action'],
          correctIndex: 1,
          explanation: item.$4,
        ),
      );
    }

    for (final item in advancedTopics) {
      list.add(
        QuizQuestion(
          id: nextId++,
          difficulty: QuizDifficulty.advanced,
          isScenario: item.$1.startsWith('Scenario:'),
          question: item.$1.startsWith('Scenario:')
              ? item.$1
              : 'Identify the verified rule for ${item.$1}:',
          options: [item.$3, 'No official rule applies', item.$2],
          correctIndex: 2,
          explanation: item.$4,
        ),
      );
    }

    return List<QuizQuestion>.unmodifiable(list);
  }
}
