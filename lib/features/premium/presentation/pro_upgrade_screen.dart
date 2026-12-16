import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

class ProUpgradeScreen extends StatelessWidget {
  const ProUpgradeScreen({super.key});

  static const _rows = <_FeatureComparisonRow>[
    _FeatureComparisonRow('HTTP Methods', 'All', 'All'),
    _FeatureComparisonRow('Manual Requests', 'Unlimited', 'Unlimited'),
    _FeatureComparisonRow('Collections', 'Up to 3', 'Unlimited'),
    _FeatureComparisonRow('Request History', 'Last 50', 'Unlimited'),
    _FeatureComparisonRow('Environments', 'Up to 2', 'Unlimited'),
    _FeatureComparisonRow('JSON Syntax Viewer', 'Included', 'Included'),
    _FeatureComparisonRow('Import / Export', 'Basic JSON', 'Advanced'),
    _FeatureComparisonRow('Compare Responses', '—', 'Included'),
    _FeatureComparisonRow('Custom Themes', '—', 'Included'),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('API Pocket Pro'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colors.warning.withValues(alpha: 0.13),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'COMING SOON',
                        style: AppTypography.monoSmall.copyWith(
                          fontSize: 11,
                          color: colors.warning,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Unlock an unlimited mobile workspace',
                      style: textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Planned one-time upgrade around Rp29.000 to Rp49.000 with no ads inside Request Builder or Response Viewer.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Free vs Pro',
              style: textTheme.titleSmall?.copyWith(color: colors.textMuted),
            ),
            const SizedBox(height: 10),
            Card(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 5,
                          child: Text('Feature', style: textTheme.titleSmall),
                        ),
                        Expanded(
                          flex: 3,
                          child: Text(
                            'Free',
                            style: textTheme.titleSmall?.copyWith(
                              color: colors.textMuted,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Text(
                            'Pro',
                            style: textTheme.titleSmall?.copyWith(
                              color: colors.primary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                  for (var i = 0; i < _rows.length; i++) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 5,
                            child: Text(
                              _rows[i].feature,
                              style: textTheme.bodyMedium,
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              _rows[i].freeValue,
                              style: AppTypography.monoSmall.copyWith(
                                color: colors.textMuted,
                                fontSize: 11,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              _rows[i].proValue,
                              style: AppTypography.monoSmall.copyWith(
                                color: colors.success,
                                fontSize: 11,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (i < _rows.length - 1) const Divider(),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 18,
                    color: colors.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Google Play Billing will be enabled after closed testing finishes. Core REST API testing stays free without ads.',
                      style: textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureComparisonRow {
  const _FeatureComparisonRow(this.feature, this.freeValue, this.proValue);

  final String feature;
  final String freeValue;
  final String proValue;
}
