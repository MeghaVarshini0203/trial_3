import 'package:material_ui/material_ui.dart';

import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/responsive_layout.dart';

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.highlights,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> highlights;
}

/// Three-page onboarding flow covering ATM Safety, Fraud Prevention, and Customer Rights.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onComplete,
  });

  final Future<void> Function() onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const List<_OnboardingPageData> _pages = [
    _OnboardingPageData(
      title: 'ATM Safety Essentials',
      subtitle:
          'Verify your surroundings and inspect the ATM before inserting your card.',
      icon: Icons.shield_outlined,
      highlights: [
        'Choose well-lit, busy bank-branch ATMs whenever possible.',
        'Check that the card slot and keypad are firm and free of loose parts.',
        'Shield the keypad with your free hand every time you enter your PIN.',
      ],
    ),
    _OnboardingPageData(
      title: 'Fraud Prevention',
      subtitle:
          'Recognize common ATM scams, skimming devices, and social-engineering tricks.',
      icon: Icons.security_outlined,
      highlights: [
        'Never accept help from strangers offering to fix a stuck card or machine.',
        'Watch for pinhole cameras or unusual attachments above the keypad.',
        'Keep your card, receipt, and cash secured before stepping away.',
      ],
    ),
    _OnboardingPageData(
      title: 'Know Your Customer Rights',
      subtitle:
          'Act quickly if a transaction fails, a card is retained, or fraud occurs.',
      icon: Icons.gavel_outlined,
      highlights: [
        'Banks must investigate failed cash dispenses and reverse wrongful debits.',
        'Report lost cards or unauthorized transactions immediately via official channels.',
        'Cashora never asks for or stores real PINs, OTPs, or card numbers.',
      ],
    ),
  ];

  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _submitting = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    if (_submitting) return;
    setState(() => _submitting = true);
    await widget.onComplete();
    if (mounted) {
      setState(() => _submitting = false);
    }
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isLastPage = _currentPage == _pages.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome to Cashora'),
        actions: [
          if (!isLastPage)
            TextButton(
              onPressed: _submitting ? null : _finishOnboarding,
              child: const Text(
                'Skip',
                style: TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: ResponsiveLayout(
          builder: (context, _) {
            return Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _pages.length,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemBuilder: (context, index) {
                      final page = _pages[index];
                      return SingleChildScrollView(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(height: 12),
                            CashoraIconBadge(
                              icon: page.icon,
                              size: 84,
                              iconSize: 42,
                            ),
                            const SizedBox(height: 20),
                            Text(
                              page.title,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              page.subtitle,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 24),
                            CashoraCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  for (var i = 0;
                                      i < page.highlights.length;
                                      i++)
                                    Padding(
                                      padding: EdgeInsets.only(
                                        bottom:
                                            i < page.highlights.length - 1
                                                ? 12
                                                : 0,
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Icon(
                                            Icons.check_circle_outline,
                                            size: 20,
                                            color: colors.secondary,
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              page.highlights[i],
                                              style: theme.textTheme.bodyMedium,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_pages.length, (index) {
                          final active = index == _currentPage;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: active ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: active
                                  ? colors.secondary
                                  : colors.onSurfaceVariant.withValues(
                                      alpha: 0.3,
                                    ),
                              borderRadius: BorderRadius.circular(999),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 18),
                      CashoraPrimaryButton(
                        label: isLastPage ? 'Get Started' : 'Next',
                        icon: isLastPage
                            ? Icons.arrow_forward_rounded
                            : Icons.navigate_next_rounded,
                        expand: true,
                        onPressed: _submitting ? null : _nextPage,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
