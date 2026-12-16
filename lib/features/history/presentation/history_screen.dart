import 'package:flutter/material.dart';

import '../../../shared/widgets/feature_placeholder_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderScreen(
      title: 'History',
      subtitle:
          'Executed requests with status codes, latency, and masked headers will be stored locally here.',
      icon: Icons.history_rounded,
    );
  }
}
