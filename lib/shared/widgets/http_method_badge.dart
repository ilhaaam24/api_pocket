import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

class HttpMethodBadge extends StatelessWidget {
  const HttpMethodBadge({
    super.key,
    required this.method,
  });

  final String method;

  @override
  Widget build(BuildContext context) {
    final normalized = method.toUpperCase();
    final color = context.palette.methodColor(normalized);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        normalized,
        style: AppTypography.monoSmall.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
