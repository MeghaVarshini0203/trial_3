import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../utils/share_helper.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_logo.dart';
import '../widgets/responsive_layout.dart';

/// About Cashora screen detailing mission, version, and zero-credential privacy pledge.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About Cashora')),
      body: ResponsiveLayout(
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              CashoraCard(
                child: Column(
                  children: [
                    const CashoraLogo(size: 84),
                    const SizedBox(height: 14),
                    Text(
                      AppConstants.appName,
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${AppConstants.appTagline} • v${AppConstants.appVersion}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Cashora is an offline-friendly ATM safety education app built to help users spot skimmers, protect their PINs, understand Indian banking customer rights, and respond safely to ATM emergencies.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    CashoraPrimaryButton(
                      label: 'Share Cashora',
                      icon: Icons.share_outlined,
                      expand: true,
                      onPressed: () => ShareHelper.shareText(
                        context,
                        title: 'Cashora — ATM Safety Education',
                        content:
                            'Learn ATM safety, fraud awareness, RBI customer rights, and emergency reporting steps offline.',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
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
            ],
          );
        },
      ),
    );
  }
}
