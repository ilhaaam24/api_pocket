import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../history/data/history_repository.dart';
import '../data/settings_repository.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  static const _timeoutOptions = [10, 15, 30, 60];

  Future<void> _confirmClearHistory(BuildContext context, WidgetRef ref) async {
    final colors = context.palette;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Request History?'),
        content: const Text(
          'All recorded request history snapshots will be permanently removed from this device.',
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
            child: const Text('Clear History'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(historyRepositoryProvider).clearAll();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Request history cleared.')),
        );
      }
    }
  }

  Future<void> _confirmDeleteAllData(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final colors = context.palette;
    final firstConfirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete All Local Data?'),
        content: const Text(
          'This removes all collections, saved requests, environments, history, and encrypted credentials from this device.',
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
            child: const Text('Continue'),
          ),
        ],
      ),
    );

    if (firstConfirm != true || !context.mounted) {
      return;
    }

    final secondConfirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Permanent Wipe'),
        content: const Text(
          'This action cannot be undone. Are you sure you want to wipe all API Pocket local data?',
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
            child: const Text('Wipe Everything'),
          ),
        ],
      ),
    );

    if (secondConfirm == true) {
      await ref.read(appSettingsProvider.notifier).clearAllLocalData();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('All local data has been erased.')),
        );
      }
    }
  }

  void _showPrivacyDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Privacy & Local Storage'),
        content: const Text(
          'API Pocket is offline-first with no mandatory backend. '
          'HTTP requests are sent directly from your device to the endpoints you enter. '
          'Collections, environments, and history stay in local SQLite, while tokens and passwords stay in Android Keystore secure storage.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.palette;
    final settings = ref.watch(appSettingsProvider);
    final controller = ref.read(appSettingsProvider.notifier);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            Text(
              'Appearance',
              style: textTheme.titleSmall?.copyWith(color: colors.textMuted),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<ThemeMode>(
                    key: const Key('theme_mode_selector'),
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment<ThemeMode>(
                        value: ThemeMode.dark,
                        icon: Icon(Icons.dark_mode_outlined, size: 18),
                        label: Text('Dark'),
                      ),
                      ButtonSegment<ThemeMode>(
                        value: ThemeMode.light,
                        icon: Icon(Icons.light_mode_outlined, size: 18),
                        label: Text('Light'),
                      ),
                      ButtonSegment<ThemeMode>(
                        value: ThemeMode.system,
                        icon: Icon(Icons.brightness_auto_outlined, size: 18),
                        label: Text('System'),
                      ),
                    ],
                    selected: {settings.themeMode},
                    onSelectionChanged: (selection) {
                      controller.setThemeMode(selection.first);
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Network',
              style: textTheme.titleSmall?.copyWith(color: colors.textMuted),
            ),
            const SizedBox(height: 10),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.timer_outlined,
                      color: colors.primary,
                    ),
                    title: const Text('Default Request Timeout'),
                    subtitle: Text('${settings.timeoutSeconds} seconds'),
                    trailing: DropdownButtonHideUnderline(
                      child: DropdownButton<int>(
                        key: const Key('timeout_dropdown'),
                        value: _timeoutOptions.contains(settings.timeoutSeconds)
                            ? settings.timeoutSeconds
                            : 30,
                        dropdownColor: colors.surface,
                        items: _timeoutOptions
                            .map(
                              (sec) => DropdownMenuItem<int>(
                                value: sec,
                                child: Text(
                                  '${sec}s',
                                  style: AppTypography.monoSmall,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            controller.setTimeoutSeconds(value);
                          }
                        },
                      ),
                    ),
                  ),
                  const Divider(),
                  SwitchListTile(
                    key: const Key('allow_local_http_switch'),
                    secondary: Icon(
                      Icons.router_outlined,
                      color: colors.warning,
                    ),
                    title: const Text('Allow Local Network HTTP'),
                    subtitle: const Text(
                      'Permit unencrypted HTTP requests to localhost and 192.168.x.x dev servers',
                    ),
                    value: settings.allowLocalNetworkHttp,
                    activeThumbColor: colors.primary,
                    onChanged: controller.setAllowLocalNetworkHttp,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Workspace',
              style: textTheme.titleSmall?.copyWith(color: colors.textMuted),
            ),
            const SizedBox(height: 10),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.layers_outlined,
                      color: colors.primary,
                    ),
                    title: const Text('Environments'),
                    subtitle: const Text('Manage base URLs and secret variables'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => context.push(AppRoutes.environments),
                  ),
                  const Divider(),
                  ListTile(
                    leading: Icon(
                      Icons.import_export_rounded,
                      color: colors.success,
                    ),
                    title: const Text('Import / Export'),
                    subtitle: const Text('Backup or restore JSON collections'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => context.push(AppRoutes.importExport),
                  ),
                  const Divider(),
                  ListTile(
                    leading: Icon(
                      Icons.workspace_premium_outlined,
                      color: colors.warning,
                    ),
                    title: const Text('API Pocket Pro'),
                    subtitle: const Text('Compare Free and Pro workspace limits'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => context.push(AppRoutes.proUpgrade),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Data & privacy',
              style: textTheme.titleSmall?.copyWith(color: colors.textMuted),
            ),
            const SizedBox(height: 10),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.history_toggle_off_rounded,
                      color: colors.textMuted,
                    ),
                    title: const Text('Clear Request History'),
                    onTap: () => _confirmClearHistory(context, ref),
                  ),
                  const Divider(),
                  ListTile(
                    leading: Icon(
                      Icons.delete_forever_outlined,
                      color: colors.error,
                    ),
                    title: Text(
                      'Delete All Local Data',
                      style: textTheme.bodyLarge?.copyWith(
                        color: colors.error,
                      ),
                    ),
                    onTap: () => _confirmDeleteAllData(context, ref),
                  ),
                  const Divider(),
                  ListTile(
                    leading: Icon(
                      Icons.privacy_tip_outlined,
                      color: colors.success,
                    ),
                    title: const Text('Privacy Policy'),
                    subtitle: const Text('Offline-first, zero mandatory backend'),
                    onTap: () => _showPrivacyDialog(context),
                  ),
                  const Divider(),
                  ListTile(
                    title: const Text('Version'),
                    trailing: Text(
                      AppConstants.appVersion,
                      style: AppTypography.monoSmall.copyWith(
                        color: colors.textMuted,
                      ),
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
