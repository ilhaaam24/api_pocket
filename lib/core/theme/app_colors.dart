import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color background = Color(0xFF111318);
  static const Color surface = Color(0xFF1B1F27);
  static const Color surfaceElevated = Color(0xFF232833);
  static const Color border = Color(0xFF2A303C);

  static const Color primary = Color(0xFF9B8AFB);
  static const Color primaryContainer = Color(0xFF2A2444);
  static const Color onPrimary = Color(0xFF111318);

  static const Color success = Color(0xFF36C995);
  static const Color warning = Color(0xFFF0B65A);
  static const Color error = Color(0xFFF06C78);
  static const Color info = Color(0xFF60A5FA);

  static const Color textPrimary = Color(0xFFDDE2EC);
  static const Color textMuted = Color(0xFF858D9D);

  static Color methodColor(String method) {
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
}
