import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class SaveRequestResult {
  const SaveRequestResult({
    required this.name,
    required this.collectionName,
  });

  final String name;
  final String collectionName;
}

class SaveRequestDialog extends StatefulWidget {
  const SaveRequestDialog({
    super.key,
    required this.initialName,
    required this.collections,
    this.initialCollection,
  });

  final String initialName;
  final List<String> collections;
  final String? initialCollection;

  @override
  State<SaveRequestDialog> createState() => _SaveRequestDialogState();
}

class _SaveRequestDialogState extends State<SaveRequestDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _newCollectionController;
  String? _selectedCollection;
  bool _creatingCollection = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _newCollectionController = TextEditingController();
    _selectedCollection = widget.initialCollection ??
        (widget.collections.isNotEmpty ? widget.collections.first : null);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _newCollectionController.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _errorText = 'Enter a request name.');
      return;
    }

    final collectionName = _creatingCollection
        ? _newCollectionController.text.trim()
        : (_selectedCollection ?? 'General');

    if (collectionName.isEmpty) {
      setState(() => _errorText = 'Enter a collection name.');
      return;
    }

    Navigator.of(context).pop(
      SaveRequestResult(
        name: name,
        collectionName: collectionName,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      title: const Text('Save Request'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Request Name', style: textTheme.labelLarge),
            const SizedBox(height: 8),
            TextField(
              key: const Key('save_request_name_input'),
              controller: _nameController,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'e.g. Get Users List',
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Collection', style: textTheme.labelLarge),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _creatingCollection = !_creatingCollection;
                      _errorText = null;
                    });
                  },
                  child: Text(
                    _creatingCollection ? 'Choose Existing' : '+ New',
                  ),
                ),
              ],
            ),
            if (_creatingCollection)
              TextField(
                key: const Key('new_collection_name_input'),
                controller: _newCollectionController,
                decoration: const InputDecoration(
                  hintText: 'New collection name',
                ),
              )
            else
              DropdownButtonFormField<String>(
                initialValue: _selectedCollection,
                dropdownColor: AppColors.surfaceElevated,
                items: widget.collections.map((name) {
                  return DropdownMenuItem<String>(
                    value: name,
                    child: Text(name),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedCollection = value);
                },
              ),
            if (_errorText != null) ...[
              const SizedBox(height: 10),
              Text(
                _errorText!,
                style: textTheme.bodySmall?.copyWith(color: AppColors.error),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('confirm_save_request_button'),
          onPressed: _submit,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
