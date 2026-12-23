import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/json_formatter.dart';
import '../../../shared/widgets/app_svg_icon.dart';
import '../../../shared/widgets/http_method_badge.dart';
import '../../request_builder/presentation/controllers/request_builder_controller.dart';
import '../data/history_repository.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Color _statusColor(AppPalette colors, int? code) {
    if (code == null) {
      return colors.error;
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

  Future<void> _confirmClearAll() async {
    final colors = context.palette;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear History?'),
        content: const Text(
          'Remove all saved request history records from this device?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colors.error,
              foregroundColor: colors.onPrimary,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(historyRepositoryProvider).clearAll();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final historyAsync = ref.watch(historyStreamProvider);
    final textTheme = Theme.of(context).textTheme;
    final dateFormat = DateFormat('MMM d, HH:mm');

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        actions: [
          IconButton(
            tooltip: 'Clear history',
            onPressed: _confirmClearAll,
            icon: const Icon(Icons.delete_sweep_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
              child: TextField(
                key: const Key('history_search_input'),
                controller: _searchController,
                style: AppTypography.monoSmall,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  fillColor: colors.surface,
                  hintText: 'Filter by URL or method...',
                  isDense: true,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12),
                    child: AppSvgIcon(
                      AppSvgAssets.search,
                      size: 16,
                      color: colors.textMuted,
                    ),
                  ),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                          icon: Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: colors.textMuted,
                          ),
                        )
                      : null,
                ),
              ),
            ),
            Expanded(
              child: historyAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(
                  child: Text('Failed to load history: $error'),
                ),
                data: (items) {
                  final q = _query.trim().toLowerCase();
                  final filtered = q.isEmpty
                      ? items
                      : items
                          .where(
                            (e) =>
                                e.url.toLowerCase().contains(q) ||
                                e.method.toLowerCase().contains(q) ||
                                (e.statusCode?.toString().contains(q) ?? false),
                          )
                          .toList();

                  if (filtered.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          q.isEmpty
                              ? 'Executed requests will appear here.'
                              : 'No history records match "$q".',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                      ),
                    );
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 112),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final entry = filtered[index];
                      final statusColor = _statusColor(colors, entry.statusCode);
                      final statusText = entry.statusCode != null
                          ? '${entry.statusCode}'
                          : 'ERR';

                      return Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () {
                            ref
                                .read(requestBuilderControllerProvider.notifier)
                                .loadRequest(entry.toApiRequest());
                            context.push(AppRoutes.requestBuilder);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    HttpMethodBadge(method: entry.method),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            statusColor.withValues(alpha: 0.13),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        statusText,
                                        style: AppTypography.monoSmall.copyWith(
                                          fontSize: 11,
                                          color: statusColor,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      '${entry.durationMs} ms · ${JsonFormatter.formatBytes(entry.responseSize)}',
                                      style: AppTypography.monoSmall.copyWith(
                                        fontSize: 11,
                                        color: colors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  entry.url,
                                  style: AppTypography.monoMedium,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  dateFormat.format(entry.executedAt),
                                  style: textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
