import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import 'app_svg_icon.dart';

class LifecycleStage {
  const LifecycleStage({
    required this.label,
    this.caption = '',
    this.completed = false,
  });

  final String label;
  final String caption;
  final bool completed;
}

class RequestLifecycleStepper extends StatelessWidget {
  const RequestLifecycleStepper({
    super.key,
    required this.stages,
  });

  final List<LifecycleStage> stages;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final textTheme = Theme.of(context).textTheme;

    if (stages.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        Row(
          children: [
            for (var i = 0; i < stages.length; i++) ...[
              _StageNode(completed: stages[i].completed),
              if (i < stages.length - 1)
                Expanded(
                  child: Container(
                    height: 2,
                    color: stages[i + 1].completed
                        ? colors.primary
                        : colors.divider,
                  ),
                ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < stages.length; i++)
              Expanded(
                child: Column(
                  crossAxisAlignment: i == 0
                      ? CrossAxisAlignment.start
                      : i == stages.length - 1
                          ? CrossAxisAlignment.end
                          : CrossAxisAlignment.center,
                  children: [
                    Text(
                      stages[i].label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        color: stages[i].completed
                            ? colors.textPrimary
                            : colors.textMuted,
                        fontWeight: stages[i].completed
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                    if (stages[i].caption.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        stages[i].caption,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.monoSmall.copyWith(
                          fontSize: 10.5,
                          color: colors.textMuted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _StageNode extends StatelessWidget {
  const _StageNode({required this.completed});

  final bool completed;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;

    if (completed) {
      return AppSvgIcon(
        AppSvgAssets.checkCircle,
        size: 20,
        color: colors.primary,
      );
    }

    return Container(
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        color: colors.divider,
        shape: BoxShape.circle,
      ),
    );
  }
}
