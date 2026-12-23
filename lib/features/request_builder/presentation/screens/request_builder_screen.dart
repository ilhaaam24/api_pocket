import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/app_svg_icon.dart';
import '../../../collections/data/collections_repository.dart';
import '../controllers/request_builder_controller.dart';
import '../widgets/auth_editor_tab.dart';
import '../widgets/body_editor_tab.dart';
import '../widgets/key_value_editor.dart';
import '../widgets/request_url_bar.dart';
import '../widgets/save_request_dialog.dart';

class RequestBuilderScreen extends ConsumerStatefulWidget {
  const RequestBuilderScreen({super.key});

  @override
  ConsumerState<RequestBuilderScreen> createState() =>
      _RequestBuilderScreenState();
}

class _RequestBuilderScreenState extends ConsumerState<RequestBuilderScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const _headerPresets = <HeaderPreset>[
    HeaderPreset(
      label: 'Content-Type: JSON',
      key: 'Content-Type',
      value: 'application/json',
    ),
    HeaderPreset(
      label: 'Accept: JSON',
      key: 'Accept',
      value: 'application/json',
    ),
    HeaderPreset(
      label: 'No-Cache',
      key: 'Cache-Control',
      value: 'no-cache',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _openSaveDialog() async {
    final state = ref.read(requestBuilderControllerProvider);
    var collectionNames = state.availableCollections;
    try {
      final persisted =
          await ref.read(collectionsRepositoryProvider).getCollections();
      if (persisted.isNotEmpty) {
        collectionNames = persisted.map((c) => c.name).toList();
      }
    } catch (_) {
      // Fallback to in-memory collection names in isolated widget tests.
    }

    if (!mounted) {
      return;
    }

    final result = await showDialog<SaveRequestResult>(
      context: context,
      builder: (context) => SaveRequestDialog(
        initialName: state.request.name,
        collections: collectionNames,
        initialCollection: state.savedCollectionName,
      ),
    );

    if (result == null || !mounted) {
      return;
    }

    await ref.read(requestBuilderControllerProvider.notifier).persistRequest(
          name: result.name,
          collectionName: result.collectionName,
        );

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Saved "${result.name}" to ${result.collectionName}.',
        ),
      ),
    );
  }

  Future<void> _onSendPressed() async {
    final controller = ref.read(requestBuilderControllerProvider.notifier);
    final error = controller.validateForSend();

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }

    final response = await controller.sendRequest();
    if (!mounted || response == null) {
      return;
    }

    context.push(AppRoutes.responseViewer);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final state = ref.watch(requestBuilderControllerProvider);
    final controller = ref.read(requestBuilderControllerProvider.notifier);
    final title = state.request.name.trim().isEmpty
        ? 'New Request'
        : state.request.name.trim();

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (state.savedCollectionName != null)
              Text(
                state.savedCollectionName!,
                style: AppTypography.monoSmall.copyWith(
                  fontSize: 11,
                  color: colors.textMuted,
                ),
              ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Reset request',
            onPressed: controller.reset,
            icon: const Icon(Icons.refresh_rounded),
          ),
          IconButton(
            key: const Key('appbar_save_request_button'),
            tooltip: 'Save request',
            onPressed: _openSaveDialog,
            icon: AppSvgIcon(
              AppSvgAssets.save,
              size: 20,
              color: colors.textPrimary,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          RequestUrlBar(
            method: state.request.method,
            url: state.request.url,
            urlSyncVersion: state.urlSyncVersion,
            urlError: state.urlError,
            onMethodChanged: controller.setMethod,
            onUrlChanged: controller.setUrl,
          ),
          TabBar(
            controller: _tabController,
            labelPadding: const EdgeInsets.symmetric(horizontal: 6),
            tabs: [
              _TabLabel(
                label: 'Params',
                count: state.activeParamsCount,
              ),
              _TabLabel(
                label: 'Headers',
                count: state.activeHeadersCount,
              ),
              _TabLabel(
                label: 'Body',
                hasIndicator: state.hasBody,
                hasError: state.jsonError != null,
              ),
              _TabLabel(
                label: 'Auth',
                hasIndicator: state.hasAuth,
              ),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                KeyValueEditor(
                  items: state.request.queryParams,
                  keyHint: 'Parameter key',
                  valueHint: 'Parameter value',
                  addButtonLabel: 'Add Parameter',
                  emptyTitle: 'No query parameters',
                  emptySubtitle:
                      'Add query parameters here or type them directly in the URL.',
                  onAdd: controller.addParam,
                  onUpdate: controller.updateParam,
                  onRemove: controller.removeParam,
                ),
                KeyValueEditor(
                  items: state.request.headers,
                  keyHint: 'Header name (e.g. Accept)',
                  valueHint: 'Header value (e.g. application/json)',
                  addButtonLabel: 'Add Header',
                  emptyTitle: 'No custom headers',
                  emptySubtitle:
                      'Add headers manually or tap a quick preset above.',
                  errorText: state.headerError,
                  presets: _headerPresets,
                  onPresetTap: controller.applyHeaderPreset,
                  onAdd: controller.addHeader,
                  onUpdate: controller.updateHeader,
                  onRemove: controller.removeHeader,
                ),
                BodyEditorTab(
                  body: state.request.body,
                  bodySyncVersion: state.bodySyncVersion,
                  jsonError: state.jsonError,
                  onBodyChanged: controller.setBody,
                  onFormatJson: controller.formatJsonBody,
                  onClearBody: controller.clearBody,
                ),
                AuthEditorTab(
                  auth: state.request.auth,
                  onAuthTypeChanged: controller.setAuthType,
                  onBearerTokenChanged: controller.setBearerToken,
                  onBasicUsernameChanged: controller.setBasicUsername,
                  onBasicPasswordChanged: controller.setBasicPassword,
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          color: colors.background,
          child: Row(
            children: [
              if (state.isSending) ...[
                OutlinedButton.icon(
                  key: const Key('cancel_request_button'),
                  onPressed: controller.cancelRequest,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: colors.error.withValues(alpha: 0.12),
                    foregroundColor: colors.error,
                    side: BorderSide.none,
                  ),
                  icon: const Icon(Icons.close_rounded, size: 18),
                  label: const Text(
                    'Cancel',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: FilledButton.icon(
                  key: const Key('send_request_button'),
                  onPressed: state.isSending ? null : _onSendPressed,
                  icon: state.isSending
                      ? SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.onPrimary,
                          ),
                        )
                      : AppSvgIcon(
                          AppSvgAssets.send,
                          size: 18,
                          color: colors.onPrimary,
                        ),
                  label: Text(
                    state.isSending ? 'Sending...' : 'Send Request',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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

class _TabLabel extends StatelessWidget {
  const _TabLabel({
    required this.label,
    this.count = 0,
    this.hasIndicator = false,
    this.hasError = false,
  });

  final String label;
  final int count;
  final bool hasIndicator;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;

    return Tab(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (count > 0) ...[
            const SizedBox(width: 5),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$count',
                style: AppTypography.monoSmall.copyWith(
                  fontSize: 10,
                  color: colors.primary,
                ),
              ),
            ),
          ] else if (hasError) ...[
            const SizedBox(width: 5),
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: colors.error,
                shape: BoxShape.circle,
              ),
            ),
          ] else if (hasIndicator) ...[
            const SizedBox(width: 5),
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: colors.success,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
