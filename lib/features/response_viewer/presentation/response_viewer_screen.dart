import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/json_formatter.dart';
import '../domain/entities/api_response.dart';
import 'response_controller.dart';
import 'widgets/json_syntax_highlighter.dart';
import 'widgets/response_error_view.dart';
import 'widgets/response_headers_tab.dart';

class ResponseViewerScreen extends ConsumerStatefulWidget {
  const ResponseViewerScreen({super.key});

  @override
  ConsumerState<ResponseViewerScreen> createState() =>
      _ResponseViewerScreenState();
}

class _ResponseViewerScreenState extends ConsumerState<ResponseViewerScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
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

  Future<void> _copyToClipboard(String text, String label) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label copied to clipboard.')),
    );
  }

  String _serializeHeaders(Map<String, List<String>> headers) {
    final entries = headers.entries.toList()
      ..sort((a, b) => a.key.toLowerCase().compareTo(b.key.toLowerCase()));
    return entries.map((e) => '${e.key}: ${e.value.join(', ')}').join('\n');
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final response = ref.watch(latestResponseProvider);
    final textTheme = Theme.of(context).textTheme;

    if (response == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Response')),
        body: Center(
          child: Text(
            'Send a request to inspect its response here.',
            style: textTheme.bodyMedium?.copyWith(color: colors.textMuted),
          ),
        ),
      );
    }

    final statusColor = _statusColor(colors, response.statusCode);
    final statusBadgeText = response.statusCode != null
        ? response.statusMessage.isNotEmpty
            ? '${response.statusCode} ${response.statusMessage}'
            : '${response.statusCode}'
        : 'Error';

    final formatted = JsonFormatter.format(
      response.body,
      isBinary: response.isBinary,
    );
    final matchCount = JsonFormatter.countMatches(
      formatted.formattedText,
      _searchQuery,
    );

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('Response'),
            const SizedBox(width: 10),
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusBadgeText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.monoSmall.copyWith(
                    fontSize: 11,
                    color: statusColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
        actions: [
          if (!response.hasError && response.body.isNotEmpty)
            IconButton(
              key: const Key('copy_response_button'),
              tooltip: 'Copy response',
              onPressed: () => _copyToClipboard(
                formatted.isValidJson ? formatted.formattedText : response.body,
                'Response body',
              ),
              icon: const Icon(Icons.copy_rounded, size: 20),
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _MetricColumn(
                        label: 'Status',
                        value: response.statusCode != null
                            ? '${response.statusCode}'
                            : 'ERR',
                        color: statusColor,
                      ),
                    ),
                    Container(width: 1, height: 28, color: colors.divider),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 14),
                        child: _MetricColumn(
                          label: 'Duration',
                          value: '${response.durationMs} ms',
                          color: colors.primary,
                        ),
                      ),
                    ),
                    Container(width: 1, height: 28, color: colors.divider),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 14),
                        child: _MetricColumn(
                          label: 'Size',
                          value: JsonFormatter.formatBytes(
                            response.responseSize,
                          ),
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (response.warningMessage != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: _BannerCard(
                  message: response.warningMessage!,
                  color: colors.warning,
                  icon: Icons.warning_amber_rounded,
                ),
              ),
            if (response.isTruncated)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: _BannerCard(
                  message:
                      'Response exceeded the size limit and was truncated to keep the app stable.',
                  color: colors.warning,
                  icon: Icons.content_cut_rounded,
                ),
              ),
            if (response.hasError)
              Expanded(
                child: ResponseErrorView(
                  message: response.error!,
                  errorType: response.errorType,
                  url: response.finalUrl,
                ),
              )
            else ...[
              TabBar(
                controller: _tabController,
                labelPadding: const EdgeInsets.symmetric(horizontal: 6),
                tabs: [
                  const Tab(text: 'Pretty JSON'),
                  const Tab(text: 'Raw'),
                  Tab(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Headers'),
                        if (response.headers.isNotEmpty) ...[
                          const SizedBox(width: 5),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: colors.primaryContainer,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${response.headers.length}',
                              style: AppTypography.monoSmall.copyWith(
                                fontSize: 10,
                                color: colors.primary,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildPrettyTab(
                      context: context,
                      response: response,
                      formatted: formatted,
                      matchCount: matchCount,
                    ),
                    _buildRawTab(context, response),
                    ResponseHeadersTab(
                      headers: response.headers,
                      onCopyHeaders: () => _copyToClipboard(
                        _serializeHeaders(response.headers),
                        'Response headers',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPrettyTab({
    required BuildContext context,
    required ApiResponse response,
    required JsonFormatResult formatted,
    required int matchCount,
  }) {
    final colors = context.palette;
    final textTheme = Theme.of(context).textTheme;

    if (formatted.isEmpty) {
      return Center(
        child: Text(
          'Empty response body.',
          style: textTheme.bodyMedium?.copyWith(color: colors.textMuted),
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  key: const Key('response_search_input'),
                  controller: _searchController,
                  style: AppTypography.monoSmall,
                  onChanged: (value) {
                    setState(() => _searchQuery = value);
                  },
                  decoration: InputDecoration(
                    fillColor: colors.surface,
                    hintText: 'Search in response...',
                    isDense: true,
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      size: 18,
                      color: colors.textMuted,
                    ),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            key: const Key('clear_response_search_button'),
                            tooltip: 'Clear search',
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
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
              if (_searchQuery.trim().isNotEmpty) ...[
                const SizedBox(width: 8),
                Container(
                  key: const Key('response_search_match_count'),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: matchCount > 0
                        ? colors.primaryContainer
                        : colors.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    matchCount == 1 ? '1 match' : '$matchCount matches',
                    style: AppTypography.monoSmall.copyWith(
                      fontSize: 11,
                      color: matchCount > 0 ? colors.primary : colors.textMuted,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (!formatted.isValidJson)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: _BannerCard(
              message: formatted.isBinary
                  ? 'Binary content detected. Showing byte summary instead of JSON.'
                  : 'Response is not valid JSON. Showing plain text fallback.',
              color: colors.info,
              icon: Icons.info_outline_rounded,
            ),
          ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: SizedBox(
                  width: double.infinity,
                  child: JsonSyntaxHighlighter(
                    text: formatted.formattedText,
                    isJson: formatted.isValidJson,
                    searchQuery: _searchQuery,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRawTab(BuildContext context, ApiResponse response) {
    final colors = context.palette;
    final textTheme = Theme.of(context).textTheme;

    if (response.body.isEmpty) {
      return Center(
        child: Text(
          'Empty response body.',
          style: textTheme.bodyMedium?.copyWith(color: colors.textMuted),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton.icon(
              key: const Key('copy_raw_response_button'),
              onPressed: () => _copyToClipboard(response.body, 'Raw response'),
              icon: const Icon(Icons.copy_rounded, size: 16),
              label: const Text('Copy Raw'),
            ),
          ],
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: SelectableText(
              response.body,
              style: AppTypography.monoMedium,
            ),
          ),
        ),
      ],
    );
  }
}

class _MetricColumn extends StatelessWidget {
  const _MetricColumn({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.monoLarge.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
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
    final colors = context.palette;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(14),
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
                    color: colors.textPrimary,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
