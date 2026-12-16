import 'package:flutter/material.dart';

import '../../../shared/widgets/feature_placeholder_screen.dart';

class EnvironmentsScreen extends StatelessWidget {
  const EnvironmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderScreen(
      title: 'Environments',
      subtitle:
          'Create local environments and secret variables stored in Android Keystore. Scheduled for Sprint 5.',
      icon: Icons.layers_outlined,
    );
  }
}
