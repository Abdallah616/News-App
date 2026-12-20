import 'package:flutter/material.dart';

abstract class AppColors {
  // Core monochrome palette
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF171717);
  static const Color darkCard = Color(0xFF1D1D1D);

  // Neutral / secondary tones
  static const Color grey = Color(
    0xFF808080,
  ); // "View All" pill & secondary icons
  static const Color mutedGrey = Color(
    0xFFA0A0A0,
  ); // Author/time text, hints & inactive tabs
  static const Color transparent = Colors.transparent;

  // Semantic fallbacks (for form validation / snackbars)
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF2E7D32);
}
