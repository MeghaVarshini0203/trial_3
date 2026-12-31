import 'package:material_ui/material_ui.dart';

import '../widgets/cashora_card.dart';
import '../widgets/responsive_layout.dart';

class _FaqEntry {
  const _FaqEntry({
    required this.question,
    required this.answer,
  });

  final String question;
  final String answer;
}

/// Help and Frequently Asked Questions screen for Cashora.
class HelpFaqScreen extends StatelessWidget {
  const HelpFaqScreen({super.key});

  static const List<_FaqEntry> _faqs = [
    _FaqEntry(
      question: 'Does Cashora ever ask for my ATM PIN, OTP, or card number?',
      answer:
          'No. Cashora is strictly an educational app. It never requests, collects, or stores ATM PINs, OTPs, CVVs, card numbers, or banking credentials.',
    ),
    _FaqEntry(
      question: 'Can I use Cashora offline at an ATM?',
      answer:
          'Yes. All safety modules, pre-visit checklists, step-by-step solutions, quizzes, bookmarks, and RBI customer-rights references work offline.',
    ),
    _FaqEntry(
      question: 'Where are my bookmarks, quiz scores, and progress saved?',
      answer:
          'Your progress, bookmarks, onboarding status, and theme/text-size preferences are stored locally on your device using SharedPreferences.',
    ),
    _FaqEntry(
      question: 'How do I download a quiz completion certificate?',
      answer:
          'Complete all questions in any quiz difficulty level (Beginner, Intermediate, or Advanced), tap "View Results & Certificate", optionally enter your display name, and tap "Download Certificate (SVG)".',
    ),
    _FaqEntry(
      question: 'How do I report an unresolved ATM debit in India?',
      answer:
          'First lodge a written complaint with your bank and track the T + 5 calendar day auto-reversal window. If unresolved after 30 days, escalate for free at https://cms.rbi.org.in or call 14448. For financial fraud, call 1930 immediately.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Help & FAQ')),
      body: ResponsiveLayout(
        builder: (context, _) {
          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: _faqs.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final faq = _faqs[index];
              return CashoraCard(
                padding: EdgeInsets.zero,
                child: ExpansionTile(
                  title: Text(faq.question, style: theme.textTheme.titleSmall),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    Text(faq.answer, style: theme.textTheme.bodyMedium),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
