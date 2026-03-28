import 'package:flutter/material.dart';

/// Central spacing and layout tokens for consistent UI across screens.
class AppConstants {
  AppConstants._();

  static const double paddingXs = 8;
  static const double paddingSm = 12;
  static const double paddingMd = 16;
  static const double paddingLg = 24;
  static const double paddingXl = 32;

  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;

  /// Max width for auth forms on large screens (tablet / desktop web).
  static const double authFormMaxWidth = 440;

  static BorderRadius borderRadiusMd = BorderRadius.circular(radiusMd);
}
