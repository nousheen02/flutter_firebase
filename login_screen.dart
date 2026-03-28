import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../utils/app_constants.dart';
import '../utils/auth_page_route.dart';
import '../utils/glass_auth_theme.dart';
import '../utils/snackbar_helper.dart';
import '../utils/validators.dart';
import '../widgets/glass_auth_shell.dart';
import '../widgets/glass_gradient_button.dart';
import '../widgets/glass_text_field.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authService = AuthService();

  bool _loading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    setState(() => _loading = true);
    try {
      // Login → auth state updates → [main.dart] / [_AuthGate] navigates to [HomeScreen].
      await _authService.signInWithEmail(
        email: _emailController.text,
        password: _passwordController.text,
      );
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

  void _openSignup() {
    Navigator.of(context).push<void>(
      AuthPageRoute.fadeSlide(const SignupScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GlassAuthShell(
      child: GlassCard(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.lock_rounded,
                size: 52,
                color: GlassAuthTheme.textPrimary.withValues(alpha: 0.95),
              ),
              const SizedBox(height: AppConstants.paddingMd),
              Text(
                'Welcome back',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                  color: GlassAuthTheme.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.paddingXs),
              Text(
                'Sign in to continue your journey',
                style: TextStyle(
                  fontSize: 15,
                  height: 1.4,
                  color: GlassAuthTheme.textSecondary,
                ),
                textAlign: TextAlign.center,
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
                autofillHints: const [AutofillHints.password],
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                validator: Validators.password,
              ),
              const SizedBox(height: AppConstants.paddingLg),
              GlassGradientButton(
                label: 'Sign in',
                isLoading: _loading,
                onPressed: _submit,
              ),
              const SizedBox(height: AppConstants.paddingSm),
              GlassLinkButton(
                leadingText: "Don't have an account?",
                actionLabel: 'Sign up',
                onPressed: _loading ? null : _openSignup,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
