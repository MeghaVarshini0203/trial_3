import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/app.dart';
import 'package:cashora/models/auth_user.dart';
import 'package:cashora/screens/auth_screen.dart';
import 'package:cashora/services/auth_service.dart';
import 'package:cashora/theme/app_theme.dart';

class _FakeGoogleProvider implements ExternalAuthProvider {
  @override
  Future<AuthUser?> signInWithGoogle() async {
    return const AuthUser(
      uid: 'google_123',
      displayName: 'Google Learner',
      email: 'google.learner@example.com',
      emailVerified: true,
      provider: 'google',
    );
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test(
    'AuthService registers, hashes passwords (no plain-text), verifies email, resets password, and restores session',
    () async {
      final auth = AuthService();
      addTearDown(auth.dispose);

      const secretPass = 'CashoraSafe2026';
      final reg = await auth.register(
        displayName: 'Megha',
        email: 'megha@example.com',
        password: secretPass,
        rememberMe: true,
      );

      expect(reg.success, isTrue);
      expect(auth.isSignedIn, isTrue);
      expect(auth.currentUser?.emailVerified, isFalse);

      // Verify plain-text password is never stored in SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      final rawAccounts = prefs.getString('cashora_auth_accounts_v1') ?? '';
      expect(rawAccounts.contains(secretPass), isFalse);

      // Verify email
      final verified = await auth.sendEmailVerification();
      expect(verified.success, isTrue);
      expect(auth.currentUser?.emailVerified, isTrue);

      // Logout and restore empty session
      await auth.logout();
      expect(auth.isSignedIn, isFalse);

      // Reset password and login
      const newPass = 'CashoraNew99';
      final reset = await auth.resetPassword(
        email: 'megha@example.com',
        newPassword: newPass,
      );
      expect(reset.success, isTrue);

      final login = await auth.login(
        email: 'megha@example.com',
        password: newPass,
        rememberMe: true,
      );
      expect(login.success, isTrue);

      // Restore session in fresh AuthService
      final restored = AuthService();
      addTearDown(restored.dispose);
      await restored.restoreSession();
      expect(restored.isSignedIn, isTrue);
      expect(restored.currentUser?.email, 'megha@example.com');
    },
  );

  testWidgets(
    'AuthScreen supports validation, password visibility toggle, and Google Sign-In',
    (tester) async {
      final auth = AuthService(externalProvider: _FakeGoogleProvider());
      addTearDown(auth.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: AuthScreen(authService: auth),
        ),
      );

      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();
      expect(find.text('Email is required.'), findsOneWidget);

      await tester.tap(find.byTooltip('Show password'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Hide password'), findsOneWidget);

      await tester.tap(find.text('Continue with Google (Optional)'));
      await tester.pumpAndSettle();

      expect(find.text('Google Learner'), findsOneWidget);
      expect(find.text('Email Verified'), findsOneWidget);
      expect(find.text('Sign Out'), findsOneWidget);
    },
  );

  testWidgets(
    'CashoraApp gates entry with AuthScreen until user registers/signs in',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        'cashora_onboarding_completed': true,
      });

      await tester.pumpWidget(const CashoraApp(showSplash: false));
      await tester.pumpAndSettle();

      // Entry gate shows Login / Register screen first
      expect(find.text('Account & Session'), findsOneWidget);
      expect(find.text('Stay Safe at Every ATM'), findsNothing);

      // Register a new user
      await tester.tap(find.text('Register'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).at(0), 'Megha');
      await tester.enterText(
        find.byType(TextFormField).at(1),
        'megha.entry@example.com',
      );
      await tester.enterText(
        find.byType(TextFormField).at(2),
        'CashoraSafe2026',
      );
      await tester.ensureVisible(find.text('Create Account'));
      await tester.tap(find.text('Create Account'));
      await tester.pumpAndSettle();

      // Automatically transitions into Home dashboard after sign-in
      expect(find.text('Stay Safe at Every ATM'), findsOneWidget);
    },
  );
}
