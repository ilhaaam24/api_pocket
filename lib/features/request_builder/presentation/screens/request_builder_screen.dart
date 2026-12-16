import 'package:flutter/material.dart';

import '../../../../shared/widgets/feature_placeholder_screen.dart';

class RequestBuilderScreen extends StatelessWidget {
  const RequestBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderScreen(
      title: 'Request Builder',
      subtitle:
          'HTTP method selector, URL input, Params, Headers, Body, and Auth tabs will be built in Sprint 2.',
      icon: Icons.bolt_rounded,
    );
  }
}
