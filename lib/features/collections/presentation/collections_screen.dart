import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../shared/widgets/feature_placeholder_screen.dart';

class CollectionsScreen extends StatelessWidget {
  const CollectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderScreen(
      title: 'Collections',
      subtitle:
          'Organize saved REST API requests into local collections. Full database persistence arrives in Sprint 5.',
      icon: Icons.folder_outlined,
      actions: [
        IconButton(
          tooltip: 'New Request',
          onPressed: () => context.push(AppRoutes.requestBuilder),
          icon: const Icon(Icons.add_rounded),
        ),
      ],
    );
  }
}

class CollectionDetailScreen extends StatelessWidget {
  const CollectionDetailScreen({
    super.key,
    required this.collectionId,
  });

  final String collectionId;

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderScreen(
      title: 'Collection #$collectionId',
      subtitle: 'Saved requests inside this collection will appear here.',
      icon: Icons.folder_open_rounded,
    );
  }
}
