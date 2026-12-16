abstract final class SensitiveDataMasker {
  static const String maskedPlaceholder = '••••••••';

  static const Set<String> _sensitiveHeaderNames = {
    'authorization',
    'proxy-authorization',
    'cookie',
    'set-cookie',
    'x-api-key',
    'api-key',
    'x-auth-token',
    'x-access-token',
    'x-refresh-token',
  };

  static final RegExp _authSchemePattern = RegExp(
    r'^(Bearer|Basic|Token)\s+.+$',
    caseSensitive: false,
  );

  static bool isSensitiveHeader(String name) {
    final normalized = name.trim().toLowerCase();
    if (_sensitiveHeaderNames.contains(normalized)) {
      return true;
    }
    return normalized.contains('token') ||
        normalized.contains('secret') ||
        normalized.contains('password') ||
        normalized.contains('api-key');
  }

  static String maskValue(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return '';
    }

    final match = _authSchemePattern.firstMatch(trimmed);
    if (match != null) {
      final scheme = match.group(1)!;
      return '$scheme $maskedPlaceholder';
    }

    return maskedPlaceholder;
  }

  static Map<String, String> maskHeaders(Map<String, String> headers) {
    final result = <String, String>{};
    for (final entry in headers.entries) {
      result[entry.key] = isSensitiveHeader(entry.key)
          ? maskValue(entry.value)
          : entry.value;
    }
    return result;
  }

  static Map<String, List<String>> maskHeaderLists(
    Map<String, List<String>> headers,
  ) {
    final result = <String, List<String>>{};
    for (final entry in headers.entries) {
      if (isSensitiveHeader(entry.key)) {
        result[entry.key] = entry.value.map(maskValue).toList();
      } else {
        result[entry.key] = List<String>.from(entry.value);
      }
    }
    return result;
  }

  static String redactLogText(String input) {
    return input
        .replaceAll(
          RegExp(r'(Bearer\s+)[A-Za-z0-9\-._~+/]+=*', caseSensitive: false),
          'Bearer $maskedPlaceholder',
        )
        .replaceAll(
          RegExp(r'(Basic\s+)[A-Za-z0-9+/]+=*', caseSensitive: false),
          'Basic $maskedPlaceholder',
        );
  }
}
