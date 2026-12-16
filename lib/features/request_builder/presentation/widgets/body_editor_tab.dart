import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class BodyEditorTab extends StatefulWidget {
  const BodyEditorTab({
    super.key,
    required this.body,
    required this.bodySyncVersion,
    required this.onBodyChanged,
    required this.onFormatJson,
    required this.onClearBody,
    this.jsonError,
  });

  final String body;
  final int bodySyncVersion;
  final ValueChanged<String> onBodyChanged;
  final VoidCallback onFormatJson;
  final VoidCallback onClearBody;
  final String? jsonError;

  @override
  State<BodyEditorTab> createState() => _BodyEditorTabState();
}

class _BodyEditorTabState extends State<BodyEditorTab> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.body);
  }

  @override
  void didUpdateWidget(covariant BodyEditorTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.bodySyncVersion != oldWidget.bodySyncVersion &&
        _controller.text != widget.body) {
      _controller.value = TextEditingValue(
        text: widget.body,
        selection: TextSelection.collapsed(offset: widget.body.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final hasBody = widget.body.trim().isNotEmpty;
    final hasError = widget.jsonError != null;

    final statusColor = !hasBody
        ? colors.textMuted
        : hasError
            ? colors.error
            : colors.success;
    final statusLabel = !hasBody
        ? 'Empty'
        : hasError
            ? 'Invalid JSON'
            : 'Valid JSON';

    return LayoutBuilder(
      builder: (context, constraints) {
        final compactHeight = constraints.maxHeight < 220;

        final editorField = TextField(
          key: const Key('json_body_input'),
          controller: _controller,
          onChanged: widget.onBodyChanged,
          maxLines: compactHeight ? 6 : null,
          minLines: compactHeight ? 4 : null,
          expands: !compactHeight,
          textAlignVertical: TextAlignVertical.top,
          keyboardType: TextInputType.multiline,
          autocorrect: false,
          enableSuggestions: false,
          style: AppTypography.monoMedium,
          decoration: InputDecoration(
            fillColor: colors.surface,
            hintText:
                '{\n  "name": "Ilham",\n  "email": "ilham@example.com"\n}',
            hintStyle: TextStyle(
              fontFamily: AppTypography.monoFontFamily,
              color: colors.textMuted,
              fontSize: 13,
            ),
            alignLabelWithHint: true,
          ),
        );

        final toolbar = Row(
          children: [
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.monoSmall.copyWith(
                    fontSize: 11,
                    color: statusColor,
                  ),
                ),
              ),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: hasBody ? widget.onFormatJson : null,
              icon: const Icon(Icons.auto_fix_high_rounded, size: 16),
              label: const Text('Format JSON'),
            ),
            if (hasBody)
              IconButton(
                tooltip: 'Clear body',
                onPressed: widget.onClearBody,
                icon: Icon(
                  Icons.clear_rounded,
                  size: 18,
                  color: colors.textMuted,
                ),
              ),
          ],
        );

        final errorBox = hasError
            ? Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: colors.error.withValues(alpha: 0.11),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    widget.jsonError!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.error,
                        ),
                  ),
                ),
              )
            : null;

        if (compactHeight) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            children: [
              toolbar,
              ?errorBox,
              const SizedBox(height: 10),
              editorField,
            ],
          );
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              toolbar,
              ?errorBox,
              const SizedBox(height: 10),
              Expanded(child: editorField),
            ],
          ),
        );
      },
    );
  }
}
