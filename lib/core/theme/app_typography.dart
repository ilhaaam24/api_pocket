import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTypography {
  static const String uiFontFamily = 'Inter';
  static const String monoFontFamily = 'JetBrainsMono';

  static TextTheme textThemeFor(AppPalette palette) => TextTheme(
        displaySmall: TextStyle(
          fontFamily: uiFontFamily,
          fontSize: 28,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
          color: palette.textPrimary,
        ),
        headlineMedium: TextStyle(
          fontFamily: uiFontFamily,
          fontSize: 24,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: palette.textPrimary,
        ),
        headlineSmall: TextStyle(
          fontFamily: uiFontFamily,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
          color: palette.textPrimary,
        ),
        titleLarge: TextStyle(
          fontFamily: uiFontFamily,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
        ),
        titleMedium: TextStyle(
          fontFamily: uiFontFamily,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
        ),
        titleSmall: TextStyle(
          fontFamily: uiFontFamily,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
        ),
        bodyLarge: TextStyle(
          fontFamily: uiFontFamily,
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: palette.textPrimary,
        ),
        bodyMedium: TextStyle(
          fontFamily: uiFontFamily,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: palette.textPrimary,
        ),
        bodySmall: TextStyle(
          fontFamily: uiFontFamily,
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: palette.textMuted,
        ),
        labelLarge: TextStyle(
          fontFamily: uiFontFamily,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
        ),
        labelMedium: TextStyle(
          fontFamily: uiFontFamily,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.4,
          color: palette.textMuted,
        ),
        labelSmall: TextStyle(
          fontFamily: uiFontFamily,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.8,
          color: palette.textMuted,
        ),
      );

  static const TextStyle monoLarge = TextStyle(
    fontFamily: monoFontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.5,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle monoMedium = TextStyle(
    fontFamily: monoFontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.5,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle monoSmall = TextStyle(
    fontFamily: monoFontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.4,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
