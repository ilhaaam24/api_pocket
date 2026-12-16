import 'package:flutter/material.dart';

import '../../../shared/widgets/feature_placeholder_screen.dart';

class ResponseViewerScreen extends StatelessWidget {
  const ResponseViewerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderScreen(
      title: 'Response Viewer',
      subtitle:
          'Syntax-highlighted JSON, status code, duration, size, and headers will be built in Sprint 4.',
      icon: Icons.data_object_rounded,
    );
  }
}
