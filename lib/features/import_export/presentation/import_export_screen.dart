import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../collections/data/collections_repository.dart';
import '../data/collection_import_export_service.dart';

class ImportExportScreen extends ConsumerStatefulWidget {
  const ImportExportScreen({super.key});

  @override
  ConsumerState<ImportExportScreen> createState() => _ImportExportScreenState();
}

class _ImportExportScreenState extends ConsumerState<ImportExportScreen> {
  bool _busy = false;
  String? _statusMessage;
  bool _isError = false;

  Future<void> _exportCollections() async {
    setState(() {
      _busy = true;
      _statusMessage = null;
      _isError = false;
    });

    try {
      final service = ref.read(collectionImportExportServiceProvider);
      final jsonText = await service.exportCollectionsToJson();
      final tempDir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final filePath = p.join(
        tempDir.path,
        'api_pocket_collections_$timestamp.json',
      );
      final file = File(filePath);
      await file.writeAsString(jsonText);

      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(filePath)],
          subject: 'API Pocket Collections Backup',
        ),
      );

      if (!mounted) {
        return;
      }
      setState(() {
        _statusMessage =
            'Exported collections JSON (secret tokens and passwords excluded).';
        _isError = false;
      });
    } catch (e) {
      if (!mounted) {
        return;
      }
      setState(() {
        _statusMessage = 'Export failed: $e';
        _isError = true;
      });
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _importCollections() async {
    setState(() {
      _busy = true;
      _statusMessage = null;
      _isError = false;
    });

    try {
      final pickedFiles = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['json'],
      );

      if (pickedFiles.isEmpty) {
        return;
      }

      final filePath = pickedFiles.first.path;
      if (filePath == null) {
        throw const ImportValidationException('Unable to read selected file.');
      }

      final file = File(filePath);
      final size = await file.length();
      if (size > CollectionImportExportService.maxImportBytes) {
        throw const ImportValidationException(
          'Selected file exceeds the 2 MB maximum size limit.',
        );
      }

      final rawJson = await file.readAsString();
      final summary = await ref
          .read(collectionImportExportServiceProvider)
          .importCollectionsFromJson(rawJson);

      if (!mounted) {
        return;
      }

      final quotaNote = summary.skippedDueToQuota > 0
          ? ' ${summary.skippedDueToQuota} collection(s) skipped due to Free tier limit.'
          : '';

      setState(() {
        _statusMessage =
            'Imported ${summary.importedCollections} collection(s) and ${summary.importedRequests} request(s).$quotaNote';
        _isError = false;
      });
    } on ImportValidationException catch (e) {
      if (!mounted) {
        return;
      }
      setState(() {
        _statusMessage = e.message;
        _isError = true;
      });
    } catch (e) {
      if (!mounted) {
        return;
      }
      setState(() {
        _statusMessage = 'Import failed: $e';
        _isError = true;
      });
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final collections = ref.watch(collectionsStreamProvider).value ?? const [];
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Import / Export'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.ios_share_rounded,
                          color: colors.primary,
                          size: 22,
                        ),
                        const SizedBox(width: 10),
                        Text('Export Collections', style: textTheme.titleMedium),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Export ${collections.length} local collection(s) as a portable JSON file. Bearer tokens, passwords, and sensitive headers are automatically excluded.',
                      style: textTheme.bodySmall,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        key: const Key('export_collections_button'),
                        onPressed:
                            _busy || collections.isEmpty ? null : _exportCollections,
                        icon: const Icon(Icons.upload_file_rounded, size: 18),
                        label: const Text('Export JSON Backup'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.download_rounded,
                          color: colors.success,
                          size: 22,
                        ),
                        const SizedBox(width: 10),
                        Text('Import Collections', style: textTheme.titleMedium),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Select an API Pocket JSON backup file up to 2 MB. Files are validated before importing into your local workspace.',
                      style: textTheme.bodySmall,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        key: const Key('import_collections_button'),
                        onPressed: _busy ? null : _importCollections,
                        icon: const Icon(Icons.folder_open_rounded, size: 18),
                        label: const Text('Select JSON File'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_busy) ...[
              const SizedBox(height: 16),
              const LinearProgressIndicator(),
            ],
            if (_statusMessage != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: (_isError ? colors.error : colors.success)
                      .withValues(alpha: 0.11),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _statusMessage!,
                      style: AppTypography.monoSmall.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    if (_statusMessage!.contains('Free tier limit')) ...[
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => context.push(AppRoutes.proUpgrade),
                        child: const Text('View Pro Limits'),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
