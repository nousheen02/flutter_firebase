import 'package:flutter/material.dart';

/// Dark gradient and glass tokens for premium auth screens.
class GlassAuthTheme {
  GlassAuthTheme._();

  static const List<Color> gradientStops = [
    Color(0xFF0A0E1A),
    Color(0xFF14182E),
    Color(0xFF1A1035),
    Color(0xFF0D1528),
  ];

  static LinearGradient get backgroundGradient => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: gradientStops,
        stops: [0.0, 0.35, 0.65, 1.0],
      );

  static Color get glassFill => Colors.white.withValues(alpha: 0.10);
  static Color get glassBorder => Colors.white.withValues(alpha: 0.22);
  static Color get glassHighlight => Colors.white.withValues(alpha: 0.06);

  static Color get textPrimary => Colors.white.withValues(alpha: 0.95);
  static Color get textSecondary => Colors.white.withValues(alpha: 0.62);

  static Color get fieldFill => Colors.white.withValues(alpha: 0.07);
  static Color get fieldBorder => Colors.white.withValues(alpha: 0.18);
  static Color get fieldBorderFocused => const Color(0xFF7C9EFF);

  static const List<Color> buttonGradient = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
    Color(0xFFA78BFA),
  ];
}
