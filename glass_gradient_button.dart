import 'package:flutter/material.dart';

import '../utils/glass_auth_theme.dart';

/// Full-width pill button with indigo–violet gradient and loading state.
class GlassGradientButton extends StatelessWidget {
  const GlassGradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final canTap = !isLoading && onPressed != null;
    final showFullGradient = canTap || isLoading;

    final gradient = showFullGradient
        ? const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: GlassAuthTheme.buttonGradient,
          )
        : LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              GlassAuthTheme.buttonGradient[0].withValues(alpha: 0.38),
              GlassAuthTheme.buttonGradient[2].withValues(alpha: 0.32),
            ],
          );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: showFullGradient
            ? [
                BoxShadow(
                  color: const Color(0xFF6366F1).withValues(alpha: 0.38),
                  blurRadius: 24,
                  offset: const Offset(0, 14),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: canTap ? onPressed : null,
            splashColor: Colors.white.withValues(alpha: 0.2),
            highlightColor: Colors.white.withValues(alpha: 0.08),
            child: Ink(
              height: 54,
              decoration: BoxDecoration(gradient: gradient),
              child: Center(
                child: isLoading
                    ? SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white.withValues(alpha: 0.95),
                        ),
                      )
                    : Text(
                        label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Inline “Already have… Sign in” style link for glass auth screens.
class GlassLinkButton extends StatelessWidget {
  const GlassLinkButton({
    super.key,
    required this.leadingText,
    required this.actionLabel,
    required this.onPressed,
  });

  final String leadingText;
  final String actionLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 2,
        children: [
          Text(
            leadingText,
            style: TextStyle(
              color: GlassAuthTheme.textSecondary,
              fontSize: 14,
              height: 1.35,
            ),
          ),
          TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFC4B5FD),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              actionLabel,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
                decorationColor: Color(0x66C4B5FD),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
