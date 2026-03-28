import 'dart:ui';

import 'package:flutter/material.dart';

import '../utils/app_constants.dart';
import '../utils/glass_auth_theme.dart';

/// Full-screen dark gradient with optional soft orbs and a centered glass card.
class GlassAuthShell extends StatelessWidget {
  const GlassAuthShell({
    super.key,
    required this.child,
    this.maxWidth = AppConstants.authFormMaxWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    final bottom = padding.bottom;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(decoration: BoxDecoration(gradient: GlassAuthTheme.backgroundGradient)),
          // Soft light orbs for depth (still visible through glass blur)
          Positioned(
            top: -80,
            right: -60,
            child: _GlowOrb(diameter: 220, color: const Color(0xFF6366F1).withValues(alpha: 0.35)),
          ),
          Positioned(
            bottom: 40,
            left: -50,
            child: _GlowOrb(diameter: 180, color: const Color(0xFF8B5CF6).withValues(alpha: 0.28)),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.35,
            left: MediaQuery.sizeOf(context).width * 0.15,
            child: _GlowOrb(diameter: 120, color: const Color(0xFF38BDF8).withValues(alpha: 0.12)),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    AppConstants.paddingLg,
                    AppConstants.paddingMd,
                    AppConstants.paddingLg,
                    AppConstants.paddingLg + bottom,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight - padding.vertical),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: maxWidth),
                        child: child,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Frosted glass panel with blur, border, and shadow.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppConstants.paddingXl),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(28);

    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: radius,
            color: GlassAuthTheme.glassFill,
            border: Border.all(color: GlassAuthTheme.glassBorder, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.45),
                blurRadius: 48,
                offset: const Offset(0, 28),
                spreadRadius: -8,
              ),
              BoxShadow(
                color: const Color(0xFF6366F1).withValues(alpha: 0.12),
                blurRadius: 60,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.diameter, required this.color});

  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }
}
