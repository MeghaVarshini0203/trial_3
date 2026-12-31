import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../services/auth_service.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/responsive_layout.dart';

enum _AuthView { login, register, reset }

/// Secure authentication screen with login, registration, password reset,
/// email verification, Remember Me, password visibility, and optional Google Sign-In.
class AuthScreen extends StatefulWidget {
  const AuthScreen({
    super.key,
    required this.authService,
  });

  final AuthService authService;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  _AuthView _view = _AuthView.login;
  bool _obscurePassword = true;
  bool _rememberMe = true;
  bool _busy = false;
  String? _feedback;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _busy = true;
      _feedback = null;
    });

    final AuthResult result;
    switch (_view) {
      case _AuthView.login:
        result = await widget.authService.login(
          email: _emailController.text,
          password: _passwordController.text,
          rememberMe: _rememberMe,
        );
      case _AuthView.register:
        result = await widget.authService.register(
          displayName: _nameController.text,
          email: _emailController.text,
          password: _passwordController.text,
          rememberMe: _rememberMe,
        );
      case _AuthView.reset:
        result = await widget.authService.resetPassword(
          email: _emailController.text,
          newPassword: _passwordController.text,
        );
    }

    if (mounted) {
      setState(() {
        _busy = false;
        _feedback = result.message;
        if (result.success && _view == _AuthView.reset) {
          _view = _AuthView.login;
        }
      });
    }
  }

  Future<void> _googleSignIn() async {
    setState(() {
      _busy = true;
      _feedback = null;
    });
    final result = await widget.authService.signInWithGoogle(
      rememberMe: _rememberMe,
    );
    if (mounted) {
      setState(() {
        _busy = false;
        _feedback = result.message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.authService,
      builder: (context, _) {
        final user = widget.authService.currentUser;

        return Scaffold(
          appBar: AppBar(title: const Text('Account & Session')),
          body: ResponsiveLayout(
            builder: (context, _) {
              if (user != null) {
                return ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    CashoraCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const CashoraIconBadge(
                                icon: Icons.verified_user_outlined,
                                size: 48,
                                iconSize: 26,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      user.displayName,
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    Text(
                                      user.email,
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Chip(
                            avatar: Icon(
                              user.emailVerified
                                  ? Icons.check_circle
                                  : Icons.mark_email_unread_outlined,
                              size: 18,
                              color: colors.secondary,
                            ),
                            label: Text(
                              user.emailVerified
                                  ? 'Email Verified'
                                  : 'Email Not Verified',
                            ),
                          ),
                          if (!user.emailVerified) ...[
                            const SizedBox(height: 12),
                            CashoraPrimaryButton(
                              label: 'Verify Email',
                              icon: Icons.mark_email_read_outlined,
                              expand: true,
                              onPressed: () async {
                                final res = await widget.authService
                                    .sendEmailVerification();
                                if (mounted) {
                                  setState(() => _feedback = res.message);
                                }
                              },
                            ),
                          ],
                          const SizedBox(height: 12),
                          CashoraSecondaryButton(
                            label: 'Sign Out',
                            icon: Icons.logout,
                            expand: true,
                            onPressed: widget.authService.logout,
                          ),
                        ],
                      ),
                    ),
                    if (_feedback != null) ...[
                      const SizedBox(height: 12),
                      CashoraCard(
                        color: colors.secondary.withValues(alpha: 0.10),
                        child: Text(_feedback!, style: theme.textTheme.bodySmall),
                      ),
                    ],
                  ],
                );
              }

              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  SegmentedButton<_AuthView>(
                    segments: const [
                      ButtonSegment(value: _AuthView.login, label: Text('Login')),
                      ButtonSegment(
                        value: _AuthView.register,
                        label: Text('Register'),
                      ),
                      ButtonSegment(value: _AuthView.reset, label: Text('Reset')),
                    ],
                    selected: {_view},
                    onSelectionChanged: (s) {
                      setState(() {
                        _view = s.first;
                        _feedback = null;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  CashoraCard(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (_view == _AuthView.register) ...[
                            TextFormField(
                              controller: _nameController,
                              decoration: const InputDecoration(
                                labelText: 'Full Name',
                                prefixIcon: Icon(Icons.person_outline),
                                border: OutlineInputBorder(),
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            validator: AuthService.validateEmail,
                            decoration: const InputDecoration(
                              labelText: 'Email Address',
                              prefixIcon: Icon(Icons.email_outlined),
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            validator: _view == _AuthView.login
                                ? (v) => (v == null || v.isEmpty)
                                    ? 'Password is required.'
                                    : null
                                : AuthService.validatePassword,
                            decoration: InputDecoration(
                              labelText: _view == _AuthView.reset
                                  ? 'New Password'
                                  : 'Password',
                              prefixIcon: const Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                tooltip: _obscurePassword
                                    ? 'Show password'
                                    : 'Hide password',
                                onPressed: () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                ),
                              ),
                              border: const OutlineInputBorder(),
                            ),
                          ),
                          if (_view != _AuthView.reset) ...[
                            const SizedBox(height: 8),
                            CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              value: _rememberMe,
                              activeColor: colors.secondary,
                              title: const Text('Remember me'),
                              onChanged: (v) =>
                                  setState(() => _rememberMe = v ?? true),
                            ),
                          ],
                          const SizedBox(height: 12),
                          CashoraPrimaryButton(
                            label: switch (_view) {
                              _AuthView.login => 'Sign In',
                              _AuthView.register => 'Create Account',
                              _AuthView.reset => 'Reset Password',
                            },
                            expand: true,
                            onPressed: _busy ? null : _submit,
                          ),
                          const SizedBox(height: 10),
                          CashoraSecondaryButton(
                            label: 'Continue with Google (Optional)',
                            icon: Icons.account_circle_outlined,
                            expand: true,
                            onPressed: _busy ? null : _googleSignIn,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_feedback != null) ...[
                    const SizedBox(height: 12),
                    CashoraCard(
                      color: colors.secondary.withValues(alpha: 0.10),
                      child: Text(_feedback!, style: theme.textTheme.bodySmall),
                    ),
                  ],
                  const SizedBox(height: 12),
                  CashoraCard(
                    child: Text(
                      AppConstants.privacyNotice,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
