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
  final Color success;
  final Color warning;
  final Color error;
  final Color info;
  final Color textPrimary;
  final Color textMuted;

  static const AppPalette dark = AppPalette(
    background: Color(0xFF13161C),
    surface: Color(0xFF1C2029),
    surfaceElevated: Color(0xFF242936),
    divider: Color(0xFF252A36),
    primary: Color(0xFFA496FA),
    primaryContainer: Color(0xFF282542),
    onPrimary: Color(0xFF13161C),
    success: Color(0xFF4CD4A5),
    warning: Color(0xFFF2C078),
    error: Color(0xFFF2848E),
    info: Color(0xFF7BB5FA),
    textPrimary: Color(0xFFE4E8F0),
    textMuted: Color(0xFF8E97A8),
  );

  static const AppPalette light = AppPalette(
    background: Color(0xFFF5F7FB),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFEEF1F7),
    divider: Color(0xFFE6EAF2),
    primary: Color(0xFF6E5DE8),
    primaryContainer: Color(0xFFECE9FE),
    onPrimary: Color(0xFFFFFFFF),
    success: Color(0xFF1FA377),
    warning: Color(0xFFC98424),
    error: Color(0xFFD95362),
    info: Color(0xFF3B82D6),
    textPrimary: Color(0xFF1D2433),
    textMuted: Color(0xFF6B7487),
  );

  Color methodColor(String method) {
    switch (method.toUpperCase()) {
      case 'GET':
        return success;
      case 'POST':
        return warning;
      case 'PUT':
        return primary;
      case 'PATCH':
        return info;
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
      Theme.of(this).extension<AppPalette>() ?? AppPalette.dark;
}
