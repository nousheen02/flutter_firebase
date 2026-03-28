import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../utils/app_constants.dart';
import '../utils/glass_auth_theme.dart';
import '../utils/snackbar_helper.dart';
import '../widgets/glass_auth_shell.dart';
import '../widgets/glass_gradient_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _authService = AuthService();
  bool _loggingOut = false;

  Future<void> _logout() async {
    setState(() => _loggingOut = true);
    try {
      await _authService.signOut();
      if (!mounted) {
        return;
      }
      SnackBarHelper.success(context, 'Signed out successfully');
    } catch (e) {
      if (!mounted) {
        return;
      }
      SnackBarHelper.error(context, 'Could not sign out. Try again.');
    } finally {
      if (mounted) {
        setState(() => _loggingOut = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final email =
        FirebaseAuth.instance.currentUser?.email ?? 'Signed-in user';

    return GlassAuthShell(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppConstants.paddingXl),
          GlassCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(AppConstants.paddingLg),
                  decoration: BoxDecoration(
                    color: GlassAuthTheme.glassFill,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.verified_user_rounded,
                    size: 64,
                    color: GlassAuthTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingXl),
                Text(
                  'You are signed in',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.4,
                    color: GlassAuthTheme.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppConstants.paddingSm),
                Text(
                  email,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.45,
                    color: GlassAuthTheme.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppConstants.paddingXl * 2),
                GlassGradientButton(
                  label: 'Sign out',
                  isLoading: _loggingOut,
                  onPressed: _logout,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.paddingXl),
        ],
      ),
    );
  }
}
