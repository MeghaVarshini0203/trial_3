/// Difficulty levels for Cashora's ATM Safety Quiz.
enum QuizDifficulty {
  beginner('Beginner'),
  intermediate('Intermediate'),
  advanced('Advanced');

  const QuizDifficulty(this.label);
  final String label;
}

/// Represents a multiple-choice ATM safety quiz question.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.difficulty,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final int id;
  final QuizDifficulty difficulty;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  static List<QuizQuestion> forDifficulty(QuizDifficulty difficulty) {
    return catalog.where((q) => q.difficulty == difficulty).toList();
  }

  static const List<QuizQuestion> catalog = [
    // Beginner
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

    // Intermediate
    QuizQuestion(
      id: 3,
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
      id: 4,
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
      id: 5,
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

    // Advanced
    QuizQuestion(
      id: 6,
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
      id: 7,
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
      id: 8,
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
}
