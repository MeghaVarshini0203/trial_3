import 'package:flutter_test/flutter_test.dart';

import 'package:cashora/app.dart';
import 'package:cashora/core/app_constants.dart';
import 'package:cashora/widgets/cashora_logo.dart';

void main() {
  testWidgets(
    'SplashScreen displays logo, branding, tagline, and auto-navigates to Home',
    (tester) async {
      await tester.pumpWidget(
        const CashoraApp(
          splashDuration: Duration(milliseconds: 500),
        ),
      );

      expect(find.byType(CashoraLogo), findsOneWidget);
      expect(find.text(AppConstants.appName), findsOneWidget);
      expect(find.text('Your safety, our priority.'), findsOneWidget);

      // Advance past splashDuration + AnimatedSwitcher transition.
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();

      expect(find.text('Stay Safe at Every ATM'), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Modules'), findsOneWidget);
    },
  );
}
