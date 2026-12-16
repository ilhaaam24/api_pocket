import 'package:flutter/material.dart';

import '../../../shared/widgets/feature_placeholder_screen.dart';

class ProUpgradeScreen extends StatelessWidget {
  const ProUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderScreen(
      title: 'API Pocket Pro',
      subtitle:
          'Unlimited collections, environments, and history comparison details will be finalized in Sprint 6.',
      icon: Icons.workspace_premium_outlined,
    );
  }
}
