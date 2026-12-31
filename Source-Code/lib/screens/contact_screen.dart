import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/cashora_section_header.dart';
import '../widgets/responsive_layout.dart';

/// Contact & Official Support Channels screen (zero-credential safe).
class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  Future<void> _copy(BuildContext context, String label, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Copied $label ($value)')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Contact & Support')),
      body: ResponsiveLayout(
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              CashoraCard(
                color: colors.secondary.withValues(alpha: 0.10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.privacy_tip_outlined, color: colors.secondary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        AppConstants.privacyNotice,
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const CashoraSectionHeader(title: 'Official Support & Escalation'),
              const SizedBox(height: 10),
              _ContactTile(
                icon: Icons.phone_in_talk_outlined,
                title: 'National Cyber Crime Helpline',
                value: '1930',
                subtitle: '24x7 toll-free financial fraud reporting (India)',
                onCopy: () => _copy(context, 'Cyber Crime Helpline', '1930'),
              ),
              const SizedBox(height: 10),
              _ContactTile(
                icon: Icons.language_outlined,
                title: 'Cyber Crime Reporting Portal',
                value: 'https://cybercrime.gov.in',
                subtitle: 'Official Government of India portal',
                onCopy: () => _copy(
                  context,
                  'Cyber Crime Portal',
                  'https://cybercrime.gov.in',
                ),
              ),
              const SizedBox(height: 10),
              _ContactTile(
                icon: Icons.account_balance_outlined,
                title: 'RBI Integrated Ombudsman (CMS)',
                value: 'https://cms.rbi.org.in',
                subtitle: 'Toll-free RBI assistance: 14448',
                onCopy: () =>
                    _copy(context, 'RBI CMS Portal', 'https://cms.rbi.org.in'),
              ),
              const SizedBox(height: 10),
              _ContactTile(
                icon: Icons.support_agent_outlined,
                title: 'Cashora App Support',
                value: 'support@cashora.edu.in',
                subtitle: 'Educational feedback & content suggestions only',
                onCopy: () => _copy(
                  context,
                  'Cashora Support Email',
                  'support@cashora.edu.in',
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.onCopy,
  });

  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return CashoraCard(
      child: Row(
        children: [
          CashoraIconBadge(icon: icon),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleSmall),
                SelectableText(
                  value,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colors.secondary,
                  ),
                ),
                Text(subtitle, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Copy contact',
            onPressed: onCopy,
            icon: Icon(Icons.copy_outlined, color: colors.secondary),
          ),
        ],
      ),
    );
  }
}
