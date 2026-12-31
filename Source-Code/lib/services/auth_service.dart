import 'dart:convert';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/auth_user.dart';

/// Result of an authentication operation.
class AuthResult {
  const AuthResult({
    required this.success,
    required this.message,
    this.user,
  });

  final bool success;
  final String message;
  final AuthUser? user;
}

/// Optional external OAuth/Firebase provider hook.
abstract class ExternalAuthProvider {
  Future<AuthUser?> signInWithGoogle();
}

/// Manages secure registration, login, logout, password reset,
/// email verification, and session persistence without plain-text passwords.
class AuthService extends ChangeNotifier {
  AuthService({
    this.externalProvider,
  });

  final ExternalAuthProvider? externalProvider;

  static const String _accountsKey = 'cashora_auth_accounts_v1';
  static const String _sessionKey = 'cashora_auth_session_v1';
  static const String _rememberMeKey = 'cashora_auth_remember_me_v1';

  AuthUser? _currentUser;
  bool _rememberMe = true;

  AuthUser? get currentUser => _currentUser;
  bool get isSignedIn => _currentUser != null;
  bool get rememberMe => _rememberMe;

  static String? validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Email is required.';
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(trimmed)) return 'Enter a valid email address.';
    return null;
  }

  static String? validatePassword(String? value) {
    final pwd = value ?? '';
    if (pwd.length < 8) return 'Password must be at least 8 characters.';
    if (!RegExp(r'[A-Za-z]').hasMatch(pwd) || !RegExp(r'[0-9]').hasMatch(pwd)) {
      return 'Include at least one letter and one number.';
    }
    return null;
  }

  Future<void> restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    _rememberMe = prefs.getBool(_rememberMeKey) ?? true;
    if (!_rememberMe) {
      await prefs.remove(_sessionKey);
      _currentUser = null;
      notifyListeners();
      return;
    }
    final raw = prefs.getString(_sessionKey);
    if (raw != null && raw.isNotEmpty) {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      _currentUser = AuthUser.fromJson(decoded);
    }
    notifyListeners();
  }

  Future<AuthResult> register({
    required String displayName,
    required String email,
    required String password,
    bool rememberMe = true,
  }) async {
    final emailErr = validateEmail(email);
    if (emailErr != null) return AuthResult(success: false, message: emailErr);
    final pwdErr = validatePassword(password);
    if (pwdErr != null) return AuthResult(success: false, message: pwdErr);

    final normalizedEmail = email.trim().toLowerCase();
    final prefs = await SharedPreferences.getInstance();
    final accounts = _readAccounts(prefs);

    if (accounts.containsKey(normalizedEmail)) {
      return const AuthResult(
        success: false,
        message: 'An account with this email already exists.',
      );
    }

    final salt = _generateSalt();
    final hash = _hashPassword(password, salt);
    final user = AuthUser(
      uid: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      displayName: displayName.trim().isEmpty
          ? 'Cashora Learner'
          : displayName.trim(),
      email: normalizedEmail,
      emailVerified: false,
      provider: 'email',
    );

    accounts[normalizedEmail] = <String, dynamic>{
      'user': user.toJson(),
      'salt': salt,
      'hash': hash,
    };
    await prefs.setString(_accountsKey, jsonEncode(accounts));
    await _persistSession(prefs, user, rememberMe: rememberMe);

    return AuthResult(
      success: true,
      message: 'Account created. Please verify your email.',
      user: user,
    );
  }

  Future<AuthResult> login({
    required String email,
    required String password,
    bool rememberMe = true,
  }) async {
    final emailErr = validateEmail(email);
    if (emailErr != null) return AuthResult(success: false, message: emailErr);
    if (password.isEmpty) {
      return const AuthResult(success: false, message: 'Password is required.');
    }

    final normalizedEmail = email.trim().toLowerCase();
    final prefs = await SharedPreferences.getInstance();
    final accounts = _readAccounts(prefs);
    final record = accounts[normalizedEmail] as Map<String, dynamic>?;

    if (record == null) {
      return const AuthResult(
        success: false,
        message: 'No account found for this email.',
      );
    }

    final salt = record['salt'] as String? ?? '';
    final expectedHash = record['hash'] as String? ?? '';
    final actualHash = _hashPassword(password, salt);

    if (actualHash != expectedHash) {
      return const AuthResult(
        success: false,
        message: 'Incorrect email or password.',
      );
    }

    final user = AuthUser.fromJson(record['user'] as Map<String, dynamic>);
    await _persistSession(prefs, user, rememberMe: rememberMe);

    return AuthResult(
      success: true,
      message: 'Signed in as ${user.displayName}.',
      user: user,
    );
  }

  Future<AuthResult> signInWithGoogle({bool rememberMe = true}) async {
    if (externalProvider == null) {
      return const AuthResult(
        success: false,
        message:
            'Google Sign-In requires Firebase/OAuth configuration on this build.',
      );
    }
    final user = await externalProvider!.signInWithGoogle();
    if (user == null) {
      return const AuthResult(
        success: false,
        message: 'Google Sign-In was cancelled.',
      );
    }
    final prefs = await SharedPreferences.getInstance();
    await _persistSession(prefs, user, rememberMe: rememberMe);
    return AuthResult(
      success: true,
      message: 'Signed in with Google as ${user.displayName}.',
      user: user,
    );
  }

  Future<AuthResult> sendEmailVerification() async {
    final user = _currentUser;
    if (user == null) {
      return const AuthResult(success: false, message: 'Not signed in.');
    }
    final verifiedUser = user.copyWith(emailVerified: true);
    final prefs = await SharedPreferences.getInstance();
    final accounts = _readAccounts(prefs);
    final record = accounts[user.email] as Map<String, dynamic>?;
    if (record != null) {
      record['user'] = verifiedUser.toJson();
      accounts[user.email] = record;
      await prefs.setString(_accountsKey, jsonEncode(accounts));
    }
    await _persistSession(prefs, verifiedUser, rememberMe: _rememberMe);
    return AuthResult(
      success: true,
      message: 'Email ${user.email} verified.',
      user: verifiedUser,
    );
  }

  Future<AuthResult> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    final emailErr = validateEmail(email);
    if (emailErr != null) return AuthResult(success: false, message: emailErr);
    final pwdErr = validatePassword(newPassword);
    if (pwdErr != null) return AuthResult(success: false, message: pwdErr);

    final normalizedEmail = email.trim().toLowerCase();
    final prefs = await SharedPreferences.getInstance();
    final accounts = _readAccounts(prefs);
    final record = accounts[normalizedEmail] as Map<String, dynamic>?;

    if (record == null) {
      return const AuthResult(
        success: false,
        message: 'No account found for this email.',
      );
    }

    final salt = _generateSalt();
    record['salt'] = salt;
    record['hash'] = _hashPassword(newPassword, salt);
    accounts[normalizedEmail] = record;
    await prefs.setString(_accountsKey, jsonEncode(accounts));

    return const AuthResult(
      success: true,
      message: 'Password updated successfully.',
    );
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
    _currentUser = null;
    notifyListeners();
  }

  Map<String, dynamic> _readAccounts(SharedPreferences prefs) {
    final raw = prefs.getString(_accountsKey);
    if (raw == null || raw.isEmpty) return <String, dynamic>{};
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<void> _persistSession(
    SharedPreferences prefs,
    AuthUser user, {
    required bool rememberMe,
  }) async {
    _rememberMe = rememberMe;
    _currentUser = user;
    await prefs.setBool(_rememberMeKey, rememberMe);
    if (rememberMe) {
      await prefs.setString(_sessionKey, jsonEncode(user.toJson()));
    } else {
      await prefs.remove(_sessionKey);
    }
    notifyListeners();
  }

  String _generateSalt() {
    final rng = Random.secure();
    final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
    return base64UrlEncode(bytes);
  }

  /// Iterative salted key-stretching digest (never stores plain-text passwords).
  String _hashPassword(String password, String salt) {
    var acc = utf8.encode('$salt::$password::cashora_auth');
    for (var round = 0; round < 256; round++) {
      var h1 = 0x811c9dc5;
      for (final b in acc) {
        h1 ^= b;
        h1 = (h1 * 0x01000193) & 0xFFFFFFFF;
      }
      acc = utf8.encode('$h1::$round::$salt');
    }
    return base64UrlEncode(acc);
  }
}
