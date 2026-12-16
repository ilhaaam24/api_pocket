import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/http_method_badge.dart';
import '../../collections/data/collections_repository.dart';
import '../../history/data/history_repository.dart';
import '../../request_builder/presentation/controllers/request_builder_controller.dart';
import '../../settings/data/settings_repository.dart';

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
    final colors = context.palette;
    final textTheme = Theme.of(context).textTheme;
    final brightness = Theme.of(context).brightness;
    final savedCount = ref.watch(totalSavedRequestsCountProvider).value ?? 0;
    final sentCount = ref.watch(totalHistoryCountProvider).value ?? 0;
    final latestHistory = ref.watch(latestHistoryEntryProvider).value;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.terminal_rounded,
                size: 16,
                color: colors.primary,
              ),
            ),
            const SizedBox(width: 10),
            const Text(AppConstants.appName),
          ],
        ),
        actions: [
          IconButton(
            key: const Key('home_theme_toggle_button'),
            tooltip: brightness == Brightness.dark
                ? 'Switch to Light theme'
                : 'Switch to Dark theme',
            onPressed: () => ref
                .read(appSettingsProvider.notifier)
                .toggleLightDark(brightness),
            icon: Icon(
              brightness == Brightness.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
              size: 21,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          children: [
            Text(
              _greetingText(),
              style: textTheme.headlineMedium,
            ),
            const SizedBox(height: 6),
            Text(
              'Your API workspace is ready.',
              style: textTheme.bodyMedium?.copyWith(
                color: colors.textMuted,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  ref.read(requestBuilderControllerProvider.notifier).reset();
                  context.push(AppRoutes.requestBuilder);
                },
                icon: const Icon(Icons.add_rounded, size: 20),
                label: const Text('New Request'),
              ),
            ),
            const SizedBox(height: 16),
            // Unified quiet metrics bar (no twin hero-metric cards)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _InlineStat(
                      value: '$savedCount',
                      label: 'Saved requests',
                      accent: colors.primary,
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 28,
                    color: colors.divider,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: _InlineStat(
                        value: '$sentCount',
                        label: 'Requests sent',
                        accent: colors.success,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Text(
              latestHistory != null ? 'Recent request' : 'Quick start',
              style: textTheme.titleSmall?.copyWith(
                color: colors.textMuted,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  final controller =
                      ref.read(requestBuilderControllerProvider.notifier);
                  if (latestHistory != null) {
                    controller.loadRequest(latestHistory.toApiRequest());
                  } else {
                    controller.loadQuickSample();
                  }
                  context.push(AppRoutes.requestBuilder);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      HttpMethodBadge(
                        method: latestHistory?.method ?? 'GET',
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          latestHistory?.url ??
                              'https://jsonplaceholder.typicode.com/users',
                          style: AppTypography.monoMedium.copyWith(
                            color: colors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: colors.textMuted,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            Text(
              'Workspace tools',
              style: textTheme.titleSmall?.copyWith(
                color: colors.textMuted,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.layers_outlined,
                      size: 20,
                      color: colors.primary,
                    ),
                    title: const Text('Environments'),
                    subtitle: const Text('Variables and secret tokens'),
                    trailing: Icon(
                      Icons.chevron_right_rounded,
                      color: colors.textMuted,
                    ),
                    onTap: () => context.push(AppRoutes.environments),
                  ),
                  const Divider(indent: 52),
                  ListTile(
                    leading: Icon(
                      Icons.import_export_rounded,
                      size: 20,
                      color: colors.success,
                    ),
                    title: const Text('Import / Export'),
                    subtitle: const Text('Portable JSON backups'),
                    trailing: Icon(
                      Icons.chevron_right_rounded,
                      color: colors.textMuted,
                    ),
                    onTap: () => context.push(AppRoutes.importExport),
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

class _InlineStat extends StatelessWidget {
  const _InlineStat({
    required this.value,
    required this.label,
    required this.accent,
  });

  final String value;
  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Text(
          value,
          style: textTheme.headlineSmall?.copyWith(
            fontFamily: AppTypography.monoFontFamily,
            fontFeatures: const [FontFeature.tabularFigures()],
            color: accent,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: textTheme.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
