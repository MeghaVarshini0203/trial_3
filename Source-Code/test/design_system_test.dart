import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cashora/theme/app_colors.dart';
import 'package:cashora/theme/app_theme.dart';
import 'package:cashora/widgets/cashora_buttons.dart';
import 'package:cashora/widgets/cashora_card.dart';
import 'package:cashora/widgets/cashora_icon_badge.dart';
import 'package:cashora/widgets/cashora_section_header.dart';
import 'package:cashora/widgets/responsive_layout.dart';

void main() {
  test('AppTheme configures Material 3 light and dark themes with Navy/Teal', () {
    final light = AppTheme.light;
    final dark = AppTheme.dark;

    expect(light.useMaterial3, isTrue);
    expect(dark.useMaterial3, isTrue);
    expect(light.colorScheme.primary, AppColors.navy);
    expect(light.colorScheme.secondary, AppColors.teal);
    expect(light.scaffoldBackgroundColor, AppColors.lightBackground);
    expect(dark.scaffoldBackgroundColor, AppColors.navyDark);
    expect(light.textTheme.headlineMedium?.fontSize, 24);
    expect(dark.textTheme.bodyMedium?.color, AppColors.white);
  });

  test('ResponsiveLayout computes columns for mobile, tablet, and desktop', () {
    expect(ResponsiveLayout.columnsForWidth(360), 1);
    expect(ResponsiveLayout.columnsForWidth(600), 2);
    expect(ResponsiveLayout.columnsForWidth(900), 3);
  });

  testWidgets('Reusable Cashora widgets render and respond to taps', (
    tester,
  ) async {
    var primaryTapped = false;
    var secondaryTapped = false;
    var cardTapped = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: ResponsiveLayout(
            builder: (context, columns) {
              return Column(
                children: [
                  const CashoraSectionHeader(title: 'Safety Tools'),
                  CashoraCard(
                    onTap: () => cardTapped = true,
                    child: const Row(
                      children: [
                        CashoraIconBadge(icon: Icons.shield_outlined),
                        SizedBox(width: 12),
                        Text('Shielded Card'),
                      ],
                    ),
                  ),
                  CashoraPrimaryButton(
                    label: 'Primary Action',
                    icon: Icons.check,
                    onPressed: () => primaryTapped = true,
                  ),
                  CashoraSecondaryButton(
                    label: 'Secondary Action',
                    onPressed: () => secondaryTapped = true,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );

    expect(find.text('Safety Tools'), findsOneWidget);
    expect(find.text('Shielded Card'), findsOneWidget);
    expect(find.byIcon(Icons.shield_outlined), findsOneWidget);

    await tester.tap(find.text('Shielded Card'));
    await tester.tap(find.text('Primary Action'));
    await tester.tap(find.text('Secondary Action'));
    await tester.pumpAndSettle();

    expect(cardTapped, isTrue);
    expect(primaryTapped, isTrue);
    expect(secondaryTapped, isTrue);
  });
}
