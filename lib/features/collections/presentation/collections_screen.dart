import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/http_method_badge.dart';
import '../../premium/domain/entitlement_policy.dart';
import '../../request_builder/presentation/controllers/request_builder_controller.dart';
import '../data/collections_repository.dart';

class CollectionsScreen extends ConsumerWidget {
  const CollectionsScreen({super.key});

  Future<void> _showCollectionDialog(
    BuildContext context,
    WidgetRef ref, {
    CollectionSummary? existing,
  }) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final descController = TextEditingController(
      text: existing?.description ?? '',
    );

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            existing == null ? 'New Collection' : 'Edit Collection',
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                key: const Key('collection_name_input'),
                controller: nameController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Collection name',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('collection_desc_input'),
                controller: descController,
                maxLines: 2,
                decoration: const InputDecoration(
                  hintText: 'Description (optional)',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              key: const Key('save_collection_button'),
              onPressed: () {
                if (nameController.text.trim().isEmpty) {
                  return;
                }
                Navigator.of(context).pop(true);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    if (saved != true) {
      return;
    }

    final repo = ref.read(collectionsRepositoryProvider);
    if (existing == null) {
      final policy = ref.read(entitlementPolicyProvider);
      final current = await repo.getCollections();
      if (!policy.canCreateCollection(current.length)) {
        if (context.mounted) {
          _showLimitReachedDialog(context, policy.maxCollections ?? 3);
        }
        return;
      }
      await repo.createCollection(
        name: nameController.text.trim(),
        description: descController.text.trim(),
      );
    } else {
      await repo.updateCollection(
        id: existing.id,
        name: nameController.text.trim(),
        description: descController.text.trim(),
      );
    }
  }

  void _showLimitReachedDialog(BuildContext context, int maxCount) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Free Limit Reached'),
        content: Text(
          'API Pocket Free supports up to $maxCount collections. Upgrade to Pro for unlimited collections.',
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

  Future<void> _confirmDeleteCollection(
    BuildContext context,
    WidgetRef ref,
    CollectionSummary collection,
  ) async {
    final colors = context.palette;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Collection?'),
        content: Text(
          'Delete "${collection.name}" and all ${collection.requestCount} saved requests inside it? This action cannot be undone.',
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
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref
          .read(collectionsRepositoryProvider)
          .deleteCollection(collection.id);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.palette;
    final collectionsAsync = ref.watch(collectionsStreamProvider);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Collections'),
        actions: [
          IconButton(
            key: const Key('add_collection_button'),
            tooltip: 'New Collection',
            onPressed: () => _showCollectionDialog(context, ref),
            icon: const Icon(Icons.create_new_folder_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: collectionsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(
            child: Text('Failed to load collections: $error'),
          ),
          data: (collections) {
            if (collections.isEmpty) {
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
                            Icons.folder_outlined,
                            size: 40,
                            color: colors.primary,
                          ),
                          const SizedBox(height: 14),
                          Text('No collections yet',
                              style: textTheme.titleMedium),
                          const SizedBox(height: 6),
                          Text(
                            'Group your REST API endpoints into local collections for quick reuse.',
                            style: textTheme.bodySmall,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: () =>
                                _showCollectionDialog(context, ref),
                            icon: const Icon(Icons.add_rounded),
                            label: const Text('Create Collection'),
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
              itemCount: collections.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = collections[index];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: colors.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.folder_rounded,
                        color: colors.primary,
                        size: 20,
                      ),
                    ),
                    title: Text(item.name, style: textTheme.titleSmall),
                    subtitle: Text(
                      item.description.isNotEmpty
                          ? item.description
                          : '${item.requestCount} saved requests',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: colors.surfaceElevated,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${item.requestCount}',
                            style: AppTypography.monoSmall.copyWith(
                              fontSize: 11,
                              color: colors.textMuted,
                            ),
                          ),
                        ),
                        PopupMenuButton<String>(
                          onSelected: (action) {
                            if (action == 'edit') {
                              _showCollectionDialog(
                                context,
                                ref,
                                existing: item,
                              );
                            } else if (action == 'delete') {
                              _confirmDeleteCollection(context, ref, item);
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(value: 'edit', child: Text('Edit')),
                            PopupMenuItem(
                              value: 'delete',
                              child: Text('Delete'),
                            ),
                          ],
                        ),
                      ],
                    ),
                    onTap: () => context.push(
                      AppRoutes.collectionDetailPath('${item.id}'),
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

class CollectionDetailScreen extends ConsumerWidget {
  const CollectionDetailScreen({
    super.key,
    required this.collectionId,
  });

  final String collectionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.palette;
    final parsedId = int.tryParse(collectionId) ?? -1;
    final requestsAsync = ref.watch(collectionRequestsStreamProvider(parsedId));
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Collection Requests'),
        actions: [
          IconButton(
            tooltip: 'New Request',
            onPressed: () {
              ref.read(requestBuilderControllerProvider.notifier).reset();
              context.push(AppRoutes.requestBuilder);
            },
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: requestsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(
            child: Text('Failed to load requests: $error'),
          ),
          data: (requests) {
            if (requests.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    'No saved requests in this collection yet.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.textMuted,
                    ),
                  ),
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              itemCount: requests.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final req = requests[index];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    leading: HttpMethodBadge(method: req.method.label),
                    title: Text(
                      req.name.isEmpty ? req.url : req.name,
                      style: textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      req.url,
                      style: AppTypography.monoSmall.copyWith(
                        color: colors.textMuted,
                        fontSize: 11,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (action) async {
                        final repo = ref.read(collectionsRepositoryProvider);
                        if (action == 'duplicate' && req.id != null) {
                          await repo.duplicateRequest(req.id!);
                        } else if (action == 'delete' && req.id != null) {
                          await repo.deleteRequest(req.id!);
                        }
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 'duplicate',
                          child: Text('Duplicate'),
                        ),
                        PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete'),
                        ),
                      ],
                    ),
                    onTap: () {
                      ref
                          .read(requestBuilderControllerProvider.notifier)
                          .loadRequest(req);
                      context.push(AppRoutes.requestBuilder);
                    },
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
