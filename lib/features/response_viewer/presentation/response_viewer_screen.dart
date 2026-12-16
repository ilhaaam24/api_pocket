import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import 'response_controller.dart';

class ResponseViewerScreen extends ConsumerWidget {
  const ResponseViewerScreen({super.key});

  Color _statusColor(int? code) {
    if (code == null) {
      return AppColors.error;
    }
    if (code >= 200 && code < 300) {
      return AppColors.success;
    }
    if (code >= 300 && code < 400) {
      return AppColors.info;
    }
    if (code >= 400 && code < 500) {
      return AppColors.warning;
    }
    return AppColors.error;
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    }
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final response = ref.watch(latestResponseProvider);
    final textTheme = Theme.of(context).textTheme;

    if (response == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Response')),
        body: Center(
          child: Text(
            'Send a request to inspect its response here.',
            style: textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
          ),
        ),
      );
    }

    final statusColor = _statusColor(response.statusCode);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Response'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Expanded(
                  child: _SummaryChip(
                    label: 'Status',
                    value: response.statusCode != null
                        ? '${response.statusCode}'
                        : 'ERR',
                    color: statusColor,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _SummaryChip(
                    label: 'Duration',
                    value: '${response.durationMs} ms',
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _SummaryChip(
                    label: 'Size',
                    value: _formatBytes(response.responseSize),
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            if (response.warningMessage != null) ...[
              const SizedBox(height: 12),
              _BannerCard(
                message: response.warningMessage!,
                color: AppColors.warning,
                icon: Icons.warning_amber_rounded,
              ),
            ],
            if (response.isTruncated) ...[
              const SizedBox(height: 12),
              const _BannerCard(
                message:
                    'Response exceeded the size limit and was truncated to keep the app stable.',
                color: AppColors.warning,
                icon: Icons.content_cut_rounded,
              ),
            ],
            if (response.hasError) ...[
              const SizedBox(height: 16),
              _BannerCard(
                message: response.error!,
                color: AppColors.error,
                icon: Icons.error_outline_rounded,
              ),
            ] else ...[
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: SelectableText(
                    response.body.isEmpty ? '(Empty response body)' : response.body,
                    style: AppTypography.monoMedium,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SummaryChip extends StatelessWidget {
  const _SummaryChip({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: AppTypography.monoLarge.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _BannerCard extends StatelessWidget {
  const _BannerCard({
    required this.message,
    required this.color,
    required this.icon,
  });

  final String message;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textPrimary,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
