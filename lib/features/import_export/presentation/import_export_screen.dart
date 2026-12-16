import 'package:flutter/material.dart';

import '../../../shared/widgets/feature_placeholder_screen.dart';

class ImportExportScreen extends StatelessWidget {
  const ImportExportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderScreen(
      title: 'Import / Export',
      subtitle:
          'Export collections to JSON and import validated backups without exposing secret credentials. Scheduled for Sprint 6.',
      icon: Icons.import_export_rounded,
    );
  }
}
