import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/security/sensitive_data_masker.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../premium/domain/entitlement_policy.dart';
import '../data/environments_repository.dart';

class EnvironmentsScreen extends ConsumerWidget {
  const EnvironmentsScreen({super.key});

  Future<void> _showCreateEnvironmentDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final controller = TextEditingController();
    final created = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Environment'),
        content: TextField(
          key: const Key('environment_name_input'),
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'e.g. Staging, Production, Local',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const Key('save_environment_button'),
            onPressed: () {
              if (controller.text.trim().isEmpty) {
                return;
              }
              Navigator.of(context).pop(true);
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );

    if (created == true) {
      final policy = ref.read(entitlementPolicyProvider);
      final currentEnvs = ref.read(environmentsStreamProvider).value ?? const [];
      if (!policy.canCreateEnvironment(currentEnvs.length)) {
        if (context.mounted) {
          _showEnvironmentLimitDialog(context, policy.maxEnvironments ?? 2);
        }
        return;
      }
      await ref
          .read(environmentsRepositoryProvider)
          .createEnvironment(controller.text.trim(), activate: true);
    }
  }

  void _showEnvironmentLimitDialog(BuildContext context, int maxCount) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Free Limit Reached'),
        content: Text(
          'API Pocket Free supports up to $maxCount environments. Upgrade to Pro for unlimited environments.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.push(AppRoutes.proUpgrade);
            },
            child: const Text('View Pro'),
          ),
        ],
      ),
    );
  }

  Future<void> _showAddVariableDialog(
    BuildContext context,
    WidgetRef ref,
    int environmentId,
  ) async {
    final colors = context.palette;
    final keyController = TextEditingController();
    final valueController = TextEditingController();
    var isSecret = false;

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Add Variable'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                key: const Key('env_var_key_input'),
                controller: keyController,
                autofocus: true,
                style: AppTypography.monoSmall,
                decoration: const InputDecoration(
                  hintText: 'Key (e.g. base_url)',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('env_var_value_input'),
                controller: valueController,
                obscureText: isSecret,
                style: AppTypography.monoSmall,
                decoration: const InputDecoration(
                  hintText: 'Value',
                ),
              ),
              const SizedBox(height: 10),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Secret variable'),
                subtitle: const Text('Store encrypted in Android Keystore'),
                value: isSecret,
                activeThumbColor: colors.primary,
                onChanged: (val) => setState(() => isSecret = val),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              key: const Key('save_env_var_button'),
              onPressed: () {
                if (keyController.text.trim().isEmpty) {
                  return;
                }
                Navigator.of(context).pop(true);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );

    if (saved == true) {
      await ref.read(environmentsRepositoryProvider).addVariable(
            environmentId: environmentId,
            key: keyController.text.trim(),
            value: valueController.text,
            isSecret: isSecret,
          );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.palette;
    final envsAsync = ref.watch(environmentsStreamProvider);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Environments'),
        actions: [
          IconButton(
            key: const Key('add_environment_button'),
            tooltip: 'New Environment',
            onPressed: () => _showCreateEnvironmentDialog(context, ref),
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: envsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(
            child: Text('Failed to load environments: $error'),
          ),
          data: (environments) {
            if (environments.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.layers_outlined,
                            size: 40,
                            color: colors.primary,
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'No environments yet',
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Define reusable variables like {{base_url}} and secret tokens per environment.',
                            style: textTheme.bodySmall,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: () =>
                                _showCreateEnvironmentDialog(context, ref),
                            icon: const Icon(Icons.add_rounded),
                            label: const Text('Create Environment'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              itemCount: environments.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final env = environments[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      env.name,
                                      style: textTheme.titleMedium,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (env.isActive) ...[
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: colors.success
                                            .withValues(alpha: 0.13),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        'Active',
                                        style: AppTypography.monoSmall.copyWith(
                                          fontSize: 11,
                                          color: colors.success,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            if (!env.isActive)
                              TextButton(
                                onPressed: () => ref
                                    .read(environmentsRepositoryProvider)
                                    .setActiveEnvironment(env.id),
                                child: const Text('Activate'),
                              )
                            else
                              TextButton(
                                onPressed: () => ref
                                    .read(environmentsRepositoryProvider)
                                    .setActiveEnvironment(null),
                                child: const Text('Deactivate'),
                              ),
                            IconButton(
                              tooltip: 'Delete environment',
                              onPressed: () => ref
                                  .read(environmentsRepositoryProvider)
                                  .deleteEnvironment(env.id),
                              icon: Icon(
                                Icons.delete_outline_rounded,
                                size: 20,
                                color: colors.textMuted,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 18),
                        if (env.variables.isEmpty)
                          Text(
                            'No variables yet.',
                            style: textTheme.bodySmall,
                          )
                        else
                          ...env.variables.map(
                            (v) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              '{{${v.key}}}',
                                              style: AppTypography.monoSmall
                                                  .copyWith(
                                                color: colors.primary,
                                              ),
                                            ),
                                            if (v.isSecret) ...[
                                              const SizedBox(width: 6),
                                              Icon(
                                                Icons.lock_outline_rounded,
                                                size: 13,
                                                color: colors.warning,
                                              ),
                                            ],
                                          ],
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          v.isSecret
                                              ? SensitiveDataMasker
                                                  .maskedPlaceholder
                                              : v.value,
                                          style: AppTypography.monoSmall
                                              .copyWith(
                                            color: colors.textMuted,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Remove variable',
                                    onPressed: () => ref
                                        .read(environmentsRepositoryProvider)
                                        .deleteVariable(v.id),
                                    icon: Icon(
                                      Icons.close_rounded,
                                      size: 18,
                                      color: colors.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        const SizedBox(height: 6),
                        OutlinedButton.icon(
                          onPressed: () =>
                              _showAddVariableDialog(context, ref, env.id),
                          icon: const Icon(Icons.add_rounded, size: 16),
                          label: const Text('Add Variable'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
