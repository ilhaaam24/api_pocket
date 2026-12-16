import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/key_value_item.dart';

class HeaderPreset {
  const HeaderPreset({
    required this.label,
    required this.key,
    required this.value,
  });

  final String label;
  final String key;
  final String value;
}

class KeyValueEditor extends StatelessWidget {
  const KeyValueEditor({
    super.key,
    required this.items,
    required this.keyHint,
    required this.valueHint,
    required this.addButtonLabel,
    required this.emptyTitle,
    required this.emptySubtitle,
    required this.onAdd,
    required this.onUpdate,
    required this.onRemove,
    this.errorText,
    this.presets = const [],
    this.onPresetTap,
  });

  final List<KeyValueItem> items;
  final String keyHint;
  final String valueHint;
  final String addButtonLabel;
  final String emptyTitle;
  final String emptySubtitle;
  final VoidCallback onAdd;
  final void Function(
    String id, {
    String? key,
    String? value,
    bool? enabled,
  }) onUpdate;
  final ValueChanged<String> onRemove;
  final String? errorText;
  final List<HeaderPreset> presets;
  final void Function(String key, String value)? onPresetTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        if (presets.isNotEmpty && onPresetTap != null) ...[
          Text(
            'QUICK PRESETS',
            style: AppTypography.monoSmall.copyWith(
              color: AppColors.textMuted,
              fontSize: 11,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: presets.map((preset) {
              return ActionChip(
                backgroundColor: AppColors.surface,
                side: const BorderSide(color: AppColors.border),
                label: Text(
                  preset.label,
                  style: AppTypography.monoSmall.copyWith(
                    fontSize: 11,
                    color: AppColors.textPrimary,
                  ),
                ),
                onPressed: () => onPresetTap!(preset.key, preset.value),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
        ],
        if (errorText != null) ...[
          Container(
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: AppColors.error.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.error.withValues(alpha: 0.4),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.error_outline_rounded,
                  size: 16,
                  color: AppColors.error,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    errorText!,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        if (items.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(emptyTitle, style: textTheme.titleSmall),
                  const SizedBox(height: 6),
                  Text(
                    emptySubtitle,
                    style: textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          )
        else
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _KeyValueRow(
                key: ValueKey(item.id),
                item: item,
                keyHint: keyHint,
                valueHint: valueHint,
                onChanged: (
                    {String? key, String? value, bool? enabled}) {
                  onUpdate(
                    item.id,
                    key: key,
                    value: value,
                    enabled: enabled,
                  );
                },
                onRemove: () => onRemove(item.id),
              ),
            ),
          ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: onAdd,
          icon: const Icon(Icons.add_rounded, size: 18),
          label: Text(addButtonLabel),
        ),
      ],
    );
  }
}

class _KeyValueRow extends StatefulWidget {
  const _KeyValueRow({
    super.key,
    required this.item,
    required this.keyHint,
    required this.valueHint,
    required this.onChanged,
    required this.onRemove,
  });

  final KeyValueItem item;
  final String keyHint;
  final String valueHint;
  final void Function({String? key, String? value, bool? enabled}) onChanged;
  final VoidCallback onRemove;

  @override
  State<_KeyValueRow> createState() => _KeyValueRowState();
}

class _KeyValueRowState extends State<_KeyValueRow> {
  late final TextEditingController _keyController;
  late final TextEditingController _valueController;

  @override
  void initState() {
    super.initState();
    _keyController = TextEditingController(text: widget.item.key);
    _valueController = TextEditingController(text: widget.item.value);
  }

  @override
  void didUpdateWidget(covariant _KeyValueRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_keyController.text != widget.item.key) {
      _keyController.value = TextEditingValue(
        text: widget.item.key,
        selection: TextSelection.collapsed(offset: widget.item.key.length),
      );
    }
    if (_valueController.text != widget.item.value) {
      _valueController.value = TextEditingValue(
        text: widget.item.value,
        selection: TextSelection.collapsed(offset: widget.item.value.length),
      );
    }
  }

  @override
  void dispose() {
    _keyController.dispose();
    _valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mutedOpacity = widget.item.enabled ? 1.0 : 0.55;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          children: [
            Checkbox(
              value: widget.item.enabled,
              activeColor: AppColors.primary,
              checkColor: AppColors.onPrimary,
              visualDensity: VisualDensity.compact,
              onChanged: (value) {
                widget.onChanged(enabled: value ?? true);
              },
            ),
            Expanded(
              child: Opacity(
                opacity: mutedOpacity,
                child: Column(
                  children: [
                    TextField(
                      controller: _keyController,
                      style: AppTypography.monoSmall,
                      autocorrect: false,
                      onChanged: (value) => widget.onChanged(key: value),
                      decoration: InputDecoration(
                        hintText: widget.keyHint,
                        isDense: true,
                        fillColor: AppColors.background,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _valueController,
                      style: AppTypography.monoSmall,
                      autocorrect: false,
                      onChanged: (value) => widget.onChanged(value: value),
                      decoration: InputDecoration(
                        hintText: widget.valueHint,
                        isDense: true,
                        fillColor: AppColors.background,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              tooltip: 'Remove',
              onPressed: widget.onRemove,
              icon: const Icon(
                Icons.delete_outline_rounded,
                size: 20,
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
