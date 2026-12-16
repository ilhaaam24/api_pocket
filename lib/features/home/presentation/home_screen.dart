import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/http_method_badge.dart';
import '../../request_builder/presentation/controllers/request_builder_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  String _greetingText() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good morning, Developer.';
    }
    if (hour < 18) {
      return 'Good afternoon, Developer.';
    }
    return 'Good evening, Developer.';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.terminal_rounded,
                size: 18,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 10),
            const Text(AppConstants.appName),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Environments',
            onPressed: () => context.push(AppRoutes.environments),
            icon: const Icon(Icons.layers_outlined),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Text(
              'WORKSPACE',
              style: AppTypography.monoSmall.copyWith(
                color: AppColors.primary,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _greetingText(),
              style: textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Your API workspace is ready.',
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 20),
            const Row(
              children: [
                Expanded(
                  child: _MetricCard(
                    value: '0',
                    label: 'Saved requests',
                    icon: Icons.bookmark_border_rounded,
                    accent: AppColors.primary,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _MetricCard(
                    value: '0',
                    label: 'Requests sent',
                    icon: Icons.send_rounded,
                    accent: AppColors.success,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _QuickRequestCard(
              onTap: () {
                ref
                    .read(requestBuilderControllerProvider.notifier)
                    .loadQuickSample();
                context.push(AppRoutes.requestBuilder);
              },
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  ref.read(requestBuilderControllerProvider.notifier).reset();
                  context.push(AppRoutes.requestBuilder);
                },
                icon: const Icon(Icons.add_rounded),
                label: const Text('New Request'),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'QUICK ACCESS',
              style: AppTypography.monoSmall.copyWith(
                color: AppColors.textMuted,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _QuickAccessTile(
                    icon: Icons.layers_outlined,
                    title: 'Environments',
                    subtitle: 'Manage variables',
                    onTap: () => context.push(AppRoutes.environments),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _QuickAccessTile(
                    icon: Icons.import_export_rounded,
                    title: 'Import / Export',
                    subtitle: 'Backup JSON',
                    onTap: () => context.push(AppRoutes.importExport),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.value,
    required this.label,
    required this.icon,
    required this.accent,
  });

  final String value;
  final String label;
  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: accent),
            const SizedBox(height: 14),
            Text(
              value,
              style: textTheme.displaySmall?.copyWith(
                fontFamily: AppTypography.monoFontFamily,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickRequestCard extends StatelessWidget {
  const _QuickRequestCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Quick request',
                    style: textTheme.titleSmall,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Ready',
                      style: AppTypography.monoSmall.copyWith(
                        fontSize: 11,
                        color: AppColors.success,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    const HttpMethodBadge(method: 'GET'),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'https://jsonplaceholder.typicode.com/users',
                        style: AppTypography.monoMedium.copyWith(
                          color: AppColors.textMuted,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: AppColors.textMuted,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickAccessTile extends StatelessWidget {
  const _QuickAccessTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 20, color: AppColors.primary),
              const SizedBox(height: 10),
              Text(title, style: textTheme.titleSmall),
              const SizedBox(height: 2),
              Text(subtitle, style: textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}
