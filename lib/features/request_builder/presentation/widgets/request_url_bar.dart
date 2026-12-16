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
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: widget.urlError != null
                    ? AppColors.error
                    : AppColors.border,
                width: widget.urlError != null ? 1.4 : 1,
              ),
            ),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<HttpMethod>(
                      key: const Key('http_method_dropdown'),
                      value: widget.method,
                      dropdownColor: AppColors.surfaceElevated,
                      borderRadius: BorderRadius.circular(12),
                      icon: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 18,
                        color: AppColors.textMuted,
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
                  height: 28,
                  color: AppColors.border,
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
                    decoration: const InputDecoration(
                      hintText: 'https://api.example.com/users',
                      hintStyle: TextStyle(
                        fontFamily: AppTypography.monoFontFamily,
                        color: AppColors.textMuted,
                        fontSize: 13,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      filled: false,
                      contentPadding: EdgeInsets.symmetric(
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
                const Icon(
                  Icons.error_outline_rounded,
                  size: 14,
                  color: AppColors.error,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    widget.urlError!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.error,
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
