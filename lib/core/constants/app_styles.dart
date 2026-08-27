import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppStyles {
  // Border Radius System (Large rounded cards)
  static const double radiusSmall = 10.0;
  static const double radiusMedium = 16.0;
  static const double radiusLarge = 24.0;
  static const double radiusXLarge = 32.0;

  static final BorderRadius cardBorderRadius = BorderRadius.circular(radiusMedium);
  static final BorderRadius buttonBorderRadius = BorderRadius.circular(radiusXLarge);
  static final BorderRadius inputBorderRadius = BorderRadius.circular(radiusSmall + 4);

  // Soft Shadows
  static const BoxShadow softShadow = BoxShadow(
    color: Color(0x0A08765B),
    blurRadius: 20,
    offset: Offset(0, 6),
    spreadRadius: 0,
  );

  static const BoxShadow cardShadow = BoxShadow(
    color: Color(0x0D1E2933),
    blurRadius: 16,
    offset: Offset(0, 4),
  );

  static const BoxShadow glowShadow = BoxShadow(
    color: Color(0x3339C9C2),
    blurRadius: 24,
    spreadRadius: 2,
    offset: Offset(0, 8),
  );

  // Typography
  static const TextStyle heading1 = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryText,
    letterSpacing: -0.5,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryText,
    letterSpacing: -0.3,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
  );

  static const TextStyle bodyText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.primaryText,
    height: 1.45,
  );

  static const TextStyle subtext = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.normal,
    color: AppColors.secondaryText,
  );
}
