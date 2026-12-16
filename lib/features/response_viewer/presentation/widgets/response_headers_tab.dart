import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class ResponseHeadersTab extends StatelessWidget {
  const ResponseHeadersTab({
    super.key,
    required this.headers,
    required this.onCopyHeaders,
  });

  final Map<String, List<String>> headers;
  final VoidCallback onCopyHeaders;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final textTheme = Theme.of(context).textTheme;

    if (headers.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'No response headers returned.',
            style: textTheme.bodyMedium?.copyWith(color: colors.textMuted),
          ),
        ),
      );
    }

    final entries = headers.entries.toList()
      ..sort((a, b) => a.key.toLowerCase().compareTo(b.key.toLowerCase()));

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${entries.length} headers',
              style: textTheme.titleSmall?.copyWith(color: colors.textMuted),
            ),
            TextButton.icon(
              key: const Key('copy_headers_button'),
              onPressed: onCopyHeaders,
              icon: const Icon(Icons.copy_rounded, size: 16),
              label: const Text('Copy Headers'),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Card(
          child: Column(
            children: [
              for (var i = 0; i < entries.length; i++) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entries[i].key,
                        style: AppTypography.monoSmall.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      SelectableText(
                        entries[i].value.join(', '),
                        style: AppTypography.monoMedium,
                      ),
                    ],
                  ),
                ),
                if (i < entries.length - 1) const Divider(),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
