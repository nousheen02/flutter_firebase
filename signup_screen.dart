import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../utils/app_constants.dart';
import '../utils/glass_auth_theme.dart';
import '../utils/snackbar_helper.dart';
import '../utils/validators.dart';
import '../widgets/glass_auth_shell.dart';
import '../widgets/glass_gradient_button.dart';
import '../widgets/glass_text_field.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _authService = AuthService();

  bool _loading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    setState(() => _loading = true);
    try {
      // Signup → signed-in user → pop route → [_AuthGate] shows [HomeScreen].
      await _authService.signUpWithEmail(
        email: _emailController.text,
        password: _passwordController.text,
      );
      if (!mounted) {
        return;
      }
      Navigator.of(context).popUntil((route) => route.isFirst);
    } on FirebaseAuthException catch (e) {
      if (!mounted) {
        return;
      }
      SnackBarHelper.error(context, AuthService.mapAuthException(e));
    } catch (e) {
      if (!mounted) {
        return;
      }
      SnackBarHelper.error(context, 'Something went wrong. Please try again.');
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GlassAuthShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: _loading ? null : () => Navigator.of(context).maybePop(),
              style: IconButton.styleFrom(
                foregroundColor: GlassAuthTheme.textPrimary,
              ),
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
            ),
          ),
          const SizedBox(height: AppConstants.paddingXs),
          GlassCard(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Create account',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.4,
                      color: GlassAuthTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppConstants.paddingXs),
                  Text(
                    'Join with your email — it only takes a minute',
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.45,
                      color: GlassAuthTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppConstants.paddingXl),
                  GlassTextField(
                    controller: _emailController,
                    label: 'Email',
                    hint: 'you@example.com',
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    textInputAction: TextInputAction.next,
                    validator: Validators.email,
                    prefixIcon: const Icon(Icons.alternate_email_rounded),
                  ),
                  const SizedBox(height: AppConstants.paddingMd),
                  GlassPasswordField(
                    controller: _passwordController,
                    label: 'Password',
                    autofillHints: const [AutofillHints.newPassword],
                    textInputAction: TextInputAction.next,
                    validator: Validators.password,
                  ),
                  const SizedBox(height: AppConstants.paddingMd),
                  GlassPasswordField(
                    controller: _confirmController,
                    label: 'Confirm password',
                    autofillHints: const [AutofillHints.newPassword],
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    validator: (v) => Validators.confirmPassword(
                      v,
                      _passwordController.text,
                    ),
                    prefixIcon: const Icon(Icons.verified_user_outlined),
                  ),
                  const SizedBox(height: AppConstants.paddingLg),
                  GlassGradientButton(
                    label: 'Create account',
                    isLoading: _loading,
                    onPressed: _submit,
                  ),
                  const SizedBox(height: AppConstants.paddingSm),
                  GlassLinkButton(
                    leadingText: 'Already have an account?',
                    actionLabel: 'Sign in',
                    onPressed: _loading ? null : () => Navigator.of(context).maybePop(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
