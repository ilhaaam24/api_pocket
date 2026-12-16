import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class JsonSyntaxHighlighter extends StatelessWidget {
  const JsonSyntaxHighlighter({
    super.key,
    required this.text,
    required this.isJson,
    this.searchQuery = '',
  });

  final String text;
  final bool isJson;
  final String searchQuery;

  static final RegExp _jsonTokenPattern = RegExp(
    r'("(?:\\.|[^"\\])*")\s*:|("(?:\\.|[^"\\])*")|(-?\d+(?:\.\d+)?(?:[eE][+-]?\d+)?)|\b(true|false)\b|\b(null)\b|([{}\[\],:])',
  );

  List<TextSpan> _buildSpans(AppPalette colors) {
    final defaultMono = AppTypography.monoMedium.copyWith(
      color: colors.textPrimary,
    );

    if (!isJson) {
      return _applySearchHighlight(
        text,
        defaultMono,
        searchQuery,
        colors,
      );
    }

    final spans = <TextSpan>[];
    var lastEnd = 0;

    for (final match in _jsonTokenPattern.allMatches(text)) {
      if (match.start > lastEnd) {
        final plain = text.substring(lastEnd, match.start);
        spans.addAll(
          _applySearchHighlight(plain, defaultMono, searchQuery, colors),
        );
      }

      if (match.group(1) != null) {
        final keyToken = match.group(1)!;
        final trailing = text.substring(
          match.start + keyToken.length,
          match.end,
        );
        spans.addAll(
          _applySearchHighlight(
            keyToken,
            defaultMono.copyWith(color: colors.primary),
            searchQuery,
            colors,
          ),
        );
        spans.addAll(
          _applySearchHighlight(
            trailing,
            defaultMono.copyWith(color: colors.textMuted),
            searchQuery,
            colors,
          ),
        );
      } else if (match.group(2) != null) {
        spans.addAll(
          _applySearchHighlight(
            match.group(2)!,
            defaultMono.copyWith(color: colors.success),
            searchQuery,
            colors,
          ),
        );
      } else if (match.group(3) != null) {
        spans.addAll(
          _applySearchHighlight(
            match.group(3)!,
            defaultMono.copyWith(color: colors.warning),
            searchQuery,
            colors,
          ),
        );
      } else if (match.group(4) != null) {
        spans.addAll(
          _applySearchHighlight(
            match.group(4)!,
            defaultMono.copyWith(color: colors.info),
            searchQuery,
            colors,
          ),
        );
      } else if (match.group(5) != null) {
        spans.addAll(
          _applySearchHighlight(
            match.group(5)!,
            defaultMono.copyWith(color: colors.error),
            searchQuery,
            colors,
          ),
        );
      } else if (match.group(6) != null) {
        spans.addAll(
          _applySearchHighlight(
            match.group(6)!,
            defaultMono.copyWith(color: colors.textMuted),
            searchQuery,
            colors,
          ),
        );
      }

      lastEnd = match.end;
    }

    if (lastEnd < text.length) {
      spans.addAll(
        _applySearchHighlight(
          text.substring(lastEnd),
          defaultMono,
          searchQuery,
          colors,
        ),
      );
    }

    return spans;
  }

  List<TextSpan> _applySearchHighlight(
    String segment,
    TextStyle baseStyle,
    String query,
    AppPalette colors,
  ) {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty || segment.isEmpty) {
      return [TextSpan(text: segment, style: baseStyle)];
    }

    final lowerSegment = segment.toLowerCase();
    final lowerQuery = trimmedQuery.toLowerCase();
    final spans = <TextSpan>[];
    var start = 0;

    while (true) {
      final index = lowerSegment.indexOf(lowerQuery, start);
      if (index == -1) {
        if (start < segment.length) {
          spans.add(TextSpan(text: segment.substring(start), style: baseStyle));
        }
        break;
      }

      if (index > start) {
        spans.add(
          TextSpan(text: segment.substring(start, index), style: baseStyle),
        );
      }

      spans.add(
        TextSpan(
          text: segment.substring(index, index + trimmedQuery.length),
          style: baseStyle.copyWith(
            backgroundColor: colors.warning.withValues(alpha: 0.3),
            color: colors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      );

      start = index + trimmedQuery.length;
    }

    return spans;
  }

  @override
  Widget build(BuildContext context) {
    return SelectableText.rich(
      TextSpan(children: _buildSpans(context.palette)),
    );
  }
}
