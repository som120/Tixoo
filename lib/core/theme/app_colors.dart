import 'package:flutter/material.dart';

/// Centralized color constants for the Tixoo app.
/// All colors are extracted from the Figma design.
class AppColors {
  AppColors._();

  // Primary
  static const Color primary = Color(0xFF1B5E20);
  static const Color primaryLight = Color(0xFF4CAF50);
  static const Color primaryDark = Color(0xFF0D3B11);

  // Backgrounds
  static const Color scaffoldBg = Color(0xFFFAFFF5);
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color surfaceBg = Color(0xFFF5F5F5);

  // Text
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF616161);
  static const Color textHint = Color(0xFF9E9E9E);
  static const Color textWhite = Color(0xFFFFFFFF);

  // Banner / Promo
  static const Color bannerGreenLight = Color(0xFFE8F5E9);
  static const Color bannerGreenAccent = Color(0xFFA5D6A7);
  static const Color bannerPink = Color(0xFFFFCDD2);
  static const Color bannerPinkLight = Color(0xFFFFF0F0);
  static const Color assuredGreen = Color(0xFF2E7D32);

  // Category chip
  static const Color chipBgDark = Color(0xFF1A1A1A);

  // Borders & Dividers
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFEEEEEE);

  // Misc
  static const Color heartRed = Color(0xFFE53935);
  static const Color starYellow = Color(0xFFFFC107);
  static const Color shadow = Color(0x1A000000);
}
