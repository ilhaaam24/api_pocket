import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/http_method_badge.dart';
import '../../domain/entities/http_method.dart';

class RequestUrlBar extends StatefulWidget {
  const RequestUrlBar({
    super.key,
    required this.method,
    required this.url,
    required this.urlSyncVersion,
    required this.onMethodChanged,
    required this.onUrlChanged,
    this.urlError,
  });

  final HttpMethod method;
  final String url;
  final int urlSyncVersion;
  final ValueChanged<HttpMethod> onMethodChanged;
  final ValueChanged<String> onUrlChanged;
  final String? urlError;

  @override
  State<RequestUrlBar> createState() => _RequestUrlBarState();
}

class _RequestUrlBarState extends State<RequestUrlBar> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.url);
  }

  @override
  void didUpdateWidget(covariant RequestUrlBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.urlSyncVersion != oldWidget.urlSyncVersion &&
        _controller.text != widget.url) {
      _controller.value = TextEditingValue(
        text: widget.url,
        selection: TextSelection.collapsed(offset: widget.url.length),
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

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(14),
              border: widget.urlError != null
                  ? Border.all(
                      color: colors.error.withValues(alpha: 0.7),
                      width: 1.2,
                    )
                  : null,
            ),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<HttpMethod>(
                      key: const Key('http_method_dropdown'),
                      value: widget.method,
                      dropdownColor: colors.surface,
                      borderRadius: BorderRadius.circular(14),
                      icon: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 18,
                        color: colors.textMuted,
                      ),
                      items: HttpMethod.values.map((method) {
                        return DropdownMenuItem<HttpMethod>(
                          value: method,
                          child: HttpMethodBadge(method: method.label),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          widget.onMethodChanged(value);
                        }
                      },
                    ),
                  ),
                ),
                Container(
                  width: 1,
                  height: 24,
                  color: colors.divider,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                ),
                Expanded(
                  child: TextField(
                    key: const Key('request_url_input'),
                    controller: _controller,
                    style: AppTypography.monoMedium,
                    keyboardType: TextInputType.url,
                    autocorrect: false,
                    enableSuggestions: false,
                    textInputAction: TextInputAction.done,
                    onChanged: widget.onUrlChanged,
                    decoration: InputDecoration(
                      hintText: 'https://api.example.com/users',
                      hintStyle: TextStyle(
                        fontFamily: AppTypography.monoFontFamily,
                        color: colors.textMuted,
                        fontSize: 13,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      filled: false,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (widget.urlError != null) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(
                  Icons.error_outline_rounded,
                  size: 14,
                  color: colors.error,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    widget.urlError!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.error,
                        ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
