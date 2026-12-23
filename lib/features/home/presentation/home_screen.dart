import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/json_formatter.dart';
import '../../../shared/widgets/app_svg_icon.dart';
import '../../../shared/widgets/http_method_badge.dart';
import '../../../shared/widgets/request_lifecycle_stepper.dart';
import '../../collections/data/collections_repository.dart';
import '../../history/data/history_repository.dart';
import '../../request_builder/presentation/controllers/request_builder_controller.dart';
import '../../settings/data/settings_repository.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  String _greetingText() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good morning, Developer';
    }
    if (hour < 18) {
      return 'Good afternoon, Developer';
    }
    return 'Good evening, Developer';
  }

  Color _statusColor(AppPalette colors, int? code) {
    if (code == null) {
      return colors.info;
    }
    if (code >= 200 && code < 300) {
      return colors.success;
    }
    if (code >= 300 && code < 400) {
      return colors.info;
    }
    if (code >= 400 && code < 500) {
      return colors.warning;
    }
    return colors.error;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.palette;
    final textTheme = Theme.of(context).textTheme;
    final brightness = Theme.of(context).brightness;
    final savedCount = ref.watch(totalSavedRequestsCountProvider).value ?? 0;
    final sentCount = ref.watch(totalHistoryCountProvider).value ?? 0;
    final latestHistory = ref.watch(latestHistoryEntryProvider).value;
    final recentEntries = (ref.watch(historyStreamProvider).value ?? const [])
        .take(2)
        .toList();
    final dateFormat = DateFormat('d MMM yyyy');

    final quickUrl = latestHistory?.url ??
        'https://jsonplaceholder.typicode.com/users';
    final quickMethod = latestHistory?.method ?? 'GET';
    final quickStatus = latestHistory?.statusCode;
    final quickStatusLabel =
        quickStatus != null ? '$quickStatus' : 'Ready';
    final quickStatusColor = _statusColor(colors, quickStatus);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 112),
          children: [
            // Top bar echoing reference profile/header layout
            Row(
              children: [
                ClipOval(
                  child: SvgPicture.asset(
                    AppSvgAssets.logoBrand,
                    width: 44,
                    height: 44,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _greetingText(),
                        style: textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Your API workspace is ready.',
                        style: textTheme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Material(
                  color: colors.surface,
                  shape: const CircleBorder(),
                  child: InkWell(
                    key: const Key('home_theme_toggle_button'),
                    customBorder: const CircleBorder(),
                    onTap: () => ref
                        .read(appSettingsProvider.notifier)
                        .toggleLightDark(brightness),
                    child: SizedBox(
                      width: 44,
                      height: 44,
                      child: Center(
                        child: AppSvgIcon(
                          brightness == Brightness.dark
                              ? AppSvgAssets.themeSun
                              : AppSvgAssets.themeMoon,
                          size: 20,
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Signature High-Contrast Monochrome Hero Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colors.heroBackground,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Workspace Activity',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.heroMuted,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  '$savedCount',
                                  style: textTheme.displaySmall?.copyWith(
                                    color: colors.heroForeground,
                                    fontFamily: AppTypography.monoFontFamily,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    'saved · $sentCount sent',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: colors.heroMuted,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Material(
                        color: colors.heroPillSurface,
                        borderRadius: BorderRadius.circular(22),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(22),
                          onTap: () => context.push(AppRoutes.environments),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AppSvgIcon(
                                  AppSvgAssets.environments,
                                  size: 14,
                                  color: colors.heroPillForeground,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  'Envs',
                                  style: textTheme.labelMedium?.copyWith(
                                    color: colors.heroPillForeground,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _HeroPillButton(
                          svgAsset: AppSvgAssets.newRequest,
                          label: 'New Request',
                          onTap: () {
                            ref
                                .read(requestBuilderControllerProvider.notifier)
                                .reset();
                            context.push(AppRoutes.requestBuilder);
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _HeroPillButton(
                          svgAsset: AppSvgAssets.importExport,
                          label: 'Import / Export',
                          onTap: () => context.push(AppRoutes.importExport),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Pill Search Bar with circular ink action button
            Container(
              padding: const EdgeInsets.fromLTRB(16, 6, 6, 6),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  AppSvgIcon(
                    AppSvgAssets.search,
                    size: 19,
                    color: colors.textMuted,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: InkWell(
                      onTap: () => context.go(AppRoutes.history),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text(
                          'Search endpoints or history...',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.textMuted,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Material(
                    color: colors.primary,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => context.go(AppRoutes.collections),
                      child: SizedBox(
                        width: 40,
                        height: 40,
                        child: Center(
                          child: AppSvgIcon(
                            AppSvgAssets.filter,
                            size: 18,
                            color: colors.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // Quick Request / Current Endpoint Card
            Text(
              latestHistory != null ? 'Latest Request' : 'Quick Request',
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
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
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          HttpMethodBadge(method: quickMethod),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              quickUrl,
                              style: AppTypography.monoSmall.copyWith(
                                color: colors.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: quickStatusColor.withValues(alpha: 0.13),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              quickStatusLabel,
                              style: AppTypography.monoSmall.copyWith(
                                fontSize: 11,
                                color: quickStatusColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Latency', style: textTheme.bodySmall),
                                const SizedBox(height: 2),
                                Text(
                                  latestHistory != null
                                      ? '${latestHistory.durationMs} ms'
                                      : 'Instant local',
                                  style: textTheme.titleSmall,
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('Payload', style: textTheme.bodySmall),
                                const SizedBox(height: 2),
                                Text(
                                  latestHistory != null
                                      ? JsonFormatter.formatBytes(
                                          latestHistory.responseSize,
                                        )
                                      : 'JSON sample',
                                  style: textTheme.titleSmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      RequestLifecycleStepper(
                        stages: [
                          LifecycleStage(
                            label: 'Build',
                            caption: quickMethod,
                            completed: true,
                          ),
                          LifecycleStage(
                            label: 'Send',
                            caption: latestHistory != null
                                ? '${latestHistory.durationMs} ms'
                                : 'Tap to run',
                            completed: latestHistory != null,
                          ),
                          LifecycleStage(
                            label: 'Response',
                            caption: quickStatusLabel,
                            completed: quickStatus != null &&
                                quickStatus >= 200 &&
                                quickStatus < 400,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),

            // Recent Activity Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Recent Activity',
                    style: textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                TextButton(
                  onPressed: () => context.go(AppRoutes.history),
                  child: Text(
                    'See all',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.textMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (recentEntries.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      AppSvgIcon(
                        AppSvgAssets.emptyWorkspace,
                        size: 44,
                        color: colors.textMuted,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'No requests sent yet',
                              style: textTheme.titleSmall,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Tap New Request or Quick Request to send your first API call.',
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...recentEntries.map((entry) {
                final statusColor = _statusColor(colors, entry.statusCode);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        ref
                            .read(requestBuilderControllerProvider.notifier)
                            .loadRequest(entry.toApiRequest());
                        context.push(AppRoutes.requestBuilder);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text('Endpoint',
                                          style: textTheme.bodySmall),
                                      const SizedBox(height: 2),
                                      Text(
                                        entry.url,
                                        style: AppTypography.monoSmall.copyWith(
                                          color: colors.textPrimary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                HttpMethodBadge(method: entry.method),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: statusColor.withValues(alpha: 0.13),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Text(
                                    entry.statusCode != null
                                        ? '${entry.statusCode} · ${entry.durationMs} ms'
                                        : 'Network error',
                                    style: AppTypography.monoSmall.copyWith(
                                      fontSize: 11,
                                      color: statusColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Text(
                                  dateFormat.format(entry.executedAt),
                                  style: textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _HeroPillButton extends StatelessWidget {
  const _HeroPillButton({
    required this.svgAsset,
    required this.label,
    required this.onTap,
  });

  final String svgAsset;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;

    return Material(
      color: colors.heroPillSurface,
      borderRadius: BorderRadius.circular(26),
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppSvgIcon(
                svgAsset,
                size: 17,
                color: colors.heroPillForeground,
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: colors.heroPillForeground,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
