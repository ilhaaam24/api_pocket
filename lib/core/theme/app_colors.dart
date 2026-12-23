import 'package:flutter/material.dart';

class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceElevated,
    required this.divider,
    required this.primary,
    required this.primaryContainer,
    required this.onPrimary,
    required this.heroBackground,
    required this.heroForeground,
    required this.heroMuted,
    required this.heroPillSurface,
    required this.heroPillForeground,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
    required this.textPrimary,
    required this.textMuted,
  });

  final Color background;
  final Color surface;
  final Color surfaceElevated;
  final Color divider;
  final Color primary;
  final Color primaryContainer;
  final Color onPrimary;
  final Color heroBackground;
  final Color heroForeground;
  final Color heroMuted;
  final Color heroPillSurface;
  final Color heroPillForeground;
  final Color success;
  final Color warning;
  final Color error;
  final Color info;
  final Color textPrimary;
  final Color textMuted;

  static const AppPalette light = AppPalette(
    background: Color(0xFFF7F8FA),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFF1F3F7),
    divider: Color(0xFFE8ECF2),
    primary: Color(0xFF0D0E12),
    primaryContainer: Color(0xFFECEFF5),
    onPrimary: Color(0xFFFFFFFF),
    heroBackground: Color(0xFF0D0E12),
    heroForeground: Color(0xFFFFFFFF),
    heroMuted: Color(0xFF9EA5B4),
    heroPillSurface: Color(0xFFFFFFFF),
    heroPillForeground: Color(0xFF0D0E12),
    success: Color(0xFF1B9A69),
    warning: Color(0xFFC87D1D),
    error: Color(0xFFD64556),
    info: Color(0xFF3A72E8),
    textPrimary: Color(0xFF111318),
    textMuted: Color(0xFF717886),
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xFF0E1014),
    surface: Color(0xFF161920),
    surfaceElevated: Color(0xFF1F242E),
    divider: Color(0xFF262B36),
    primary: Color(0xFFF3F5F9),
    primaryContainer: Color(0xFF252A36),
    onPrimary: Color(0xFF0E1014),
    heroBackground: Color(0xFF1C2029),
    heroForeground: Color(0xFFF3F5F9),
    heroMuted: Color(0xFF9099AA),
    heroPillSurface: Color(0xFFF3F5F9),
    heroPillForeground: Color(0xFF0E1014),
    success: Color(0xFF4AD29F),
    warning: Color(0xFFF2BE72),
    error: Color(0xFFF2808D),
    info: Color(0xFF7BA8FF),
    textPrimary: Color(0xFFF0F2F7),
    textMuted: Color(0xFF8B93A4),
  );

  Color methodColor(String method) {
    switch (method.toUpperCase()) {
      case 'GET':
        return success;
      case 'POST':
        return warning;
      case 'PUT':
        return info;
      case 'PATCH':
        return const Color(0xFF7E6CE8);
      case 'DELETE':
        return error;
      default:
        return textMuted;
    }
  }

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? surfaceElevated,
    Color? divider,
    Color? primary,
    Color? primaryContainer,
    Color? onPrimary,
    Color? heroBackground,
    Color? heroForeground,
    Color? heroMuted,
    Color? heroPillSurface,
    Color? heroPillForeground,
    Color? success,
    Color? warning,
    Color? error,
    Color? info,
    Color? textPrimary,
    Color? textMuted,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      divider: divider ?? this.divider,
      primary: primary ?? this.primary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimary: onPrimary ?? this.onPrimary,
      heroBackground: heroBackground ?? this.heroBackground,
      heroForeground: heroForeground ?? this.heroForeground,
      heroMuted: heroMuted ?? this.heroMuted,
      heroPillSurface: heroPillSurface ?? this.heroPillSurface,
      heroPillForeground: heroPillForeground ?? this.heroPillForeground,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      info: info ?? this.info,
      textPrimary: textPrimary ?? this.textPrimary,
      textMuted: textMuted ?? this.textMuted,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) {
      return this;
    }
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryContainer:
          Color.lerp(primaryContainer, other.primaryContainer, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      heroBackground: Color.lerp(heroBackground, other.heroBackground, t)!,
      heroForeground: Color.lerp(heroForeground, other.heroForeground, t)!,
      heroMuted: Color.lerp(heroMuted, other.heroMuted, t)!,
      heroPillSurface: Color.lerp(heroPillSurface, other.heroPillSurface, t)!,
      heroPillForeground:
          Color.lerp(heroPillForeground, other.heroPillForeground, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      info: Color.lerp(info, other.info, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
    );
  }
}

extension AppThemeContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
