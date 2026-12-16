import 'dart:convert';

class JsonFormatResult {
  const JsonFormatResult({
    required this.formattedText,
    required this.isValidJson,
    required this.isEmpty,
    required this.isBinary,
  });

  final String formattedText;
  final bool isValidJson;
  final bool isEmpty;
  final bool isBinary;
}

abstract final class JsonFormatter {
  static const JsonEncoder _prettyEncoder = JsonEncoder.withIndent('  ');

  static JsonFormatResult format(
    String rawBody, {
    bool isBinary = false,
  }) {
    if (isBinary) {
      return JsonFormatResult(
        formattedText: rawBody,
        isValidJson: false,
        isEmpty: rawBody.isEmpty,
        isBinary: true,
      );
    }

    final trimmed = rawBody.trim();
    if (trimmed.isEmpty) {
      return const JsonFormatResult(
        formattedText: '',
        isValidJson: false,
        isEmpty: true,
        isBinary: false,
      );
    }

    try {
      final decoded = jsonDecode(trimmed);
      final pretty = _prettyEncoder.convert(decoded);
      return JsonFormatResult(
        formattedText: pretty,
        isValidJson: true,
        isEmpty: false,
        isBinary: false,
      );
    } on FormatException {
      return JsonFormatResult(
        formattedText: rawBody,
        isValidJson: false,
        isEmpty: false,
        isBinary: false,
      );
    }
  }

  static int countMatches(String text, String query) {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty || text.isEmpty) {
      return 0;
    }

    final lowerText = text.toLowerCase();
    var count = 0;
    var index = 0;

    while (true) {
      final found = lowerText.indexOf(normalizedQuery, index);
      if (found == -1) {
        break;
      }
      count++;
      index = found + normalizedQuery.length;
    }

    return count;
  }

  static String formatBytes(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    }
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }
}
