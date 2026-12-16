import 'dart:convert';

import '../../features/request_builder/domain/entities/key_value_item.dart';

abstract final class RequestValidators {
  static final RegExp _envVarPattern = RegExp(r'\{\{[a-zA-Z0-9_.-]+\}\}');
  static final RegExp _headerKeyPattern = RegExp(r"^[!#$%&'*+\-.^_`|~0-9A-Za-z]+$");

  static String? validateUrl(String rawUrl) {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) {
      return 'URL is required.';
    }

    if (trimmed.contains(' ')) {
      return 'URL cannot contain spaces.';
    }

    // Replace environment variable placeholders with a valid dummy token
    // before parsing so URLs like {{base_url}}/users validate cleanly.
    final normalized = trimmed.replaceAll(_envVarPattern, 'placeholder');
    final candidate = normalized.startsWith('placeholder')
        ? 'https://$normalized'
        : normalized;

    final uri = Uri.tryParse(candidate);
    if (uri == null) {
      return 'Enter a valid URL.';
    }

    if (!uri.hasScheme) {
      return 'URL must start with http:// or https://.';
    }

    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') {
      return 'Only http and https URLs are supported.';
    }

    if (uri.host.isEmpty) {
      return 'URL must include a valid host.';
    }

    return null;
  }

  static String? validateHeaderKey(String key) {
    final trimmed = key.trim();
    if (trimmed.isEmpty) {
      return 'Header name cannot be empty.';
    }
    if (!_headerKeyPattern.hasMatch(trimmed)) {
      return 'Header name contains invalid characters.';
    }
    return null;
  }

  static String? validateJson(String rawBody) {
    final trimmed = rawBody.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    try {
      jsonDecode(trimmed);
      return null;
    } on FormatException catch (e) {
      return 'Invalid JSON: ${e.message}';
    }
  }

  static String formatJson(String rawBody) {
    final trimmed = rawBody.trim();
    if (trimmed.isEmpty) {
      return '';
    }
    final decoded = jsonDecode(trimmed);
    const encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(decoded);
  }
}

abstract final class UrlQueryHelper {
  /// Extracts enabled query parameters from [url] while preserving any
  /// existing disabled rows from [existingParams].
  static List<KeyValueItem> syncParamsFromUrl({
    required String url,
    required List<KeyValueItem> existingParams,
    required String Function() nextId,
  }) {
    final disabledExisting =
        existingParams.where((item) => !item.enabled).toList();

    final queryIndex = url.indexOf('?');
    if (queryIndex == -1) {
      return disabledExisting;
    }

    final fragmentIndex = url.indexOf('#', queryIndex);
    final rawQuery = fragmentIndex == -1
        ? url.substring(queryIndex + 1)
        : url.substring(queryIndex + 1, fragmentIndex);

    if (rawQuery.isEmpty) {
      return disabledExisting;
    }

    final enabledExisting =
        existingParams.where((item) => item.enabled).toList();
    final pairs = rawQuery.split('&');
    final extracted = <KeyValueItem>[];

    for (var i = 0; i < pairs.length; i++) {
      final pair = pairs[i];
      if (pair.isEmpty) {
        continue;
      }
      final eqIndex = pair.indexOf('=');
      final rawKey = eqIndex == -1 ? pair : pair.substring(0, eqIndex);
      final rawValue = eqIndex == -1 ? '' : pair.substring(eqIndex + 1);

      final key = _safeDecode(rawKey);
      final value = _safeDecode(rawValue);
      final reusedId = i < enabledExisting.length ? enabledExisting[i].id : nextId();

      extracted.add(
        KeyValueItem(
          id: reusedId,
          key: key,
          value: value,
          enabled: true,
        ),
      );
    }

    return [...extracted, ...disabledExisting];
  }

  /// Rebuilds the query string of [url] using all enabled items in [params].
  static String applyParamsToUrl({
    required String url,
    required List<KeyValueItem> params,
  }) {
    final fragmentIndex = url.indexOf('#');
    final fragment = fragmentIndex == -1 ? '' : url.substring(fragmentIndex);
    final withoutFragment =
        fragmentIndex == -1 ? url : url.substring(0, fragmentIndex);

    final queryIndex = withoutFragment.indexOf('?');
    final baseUrl = queryIndex == -1
        ? withoutFragment
        : withoutFragment.substring(0, queryIndex);

    final encodedPairs = <String>[];
    for (final item in params) {
      final key = item.key.trim();
      if (!item.enabled || key.isEmpty) {
        continue;
      }
      final encodedKey = Uri.encodeQueryComponent(key);
      final encodedValue = Uri.encodeQueryComponent(item.value);
      encodedPairs.add('$encodedKey=$encodedValue');
    }

    if (encodedPairs.isEmpty) {
      return '$baseUrl$fragment';
    }
    return '$baseUrl?${encodedPairs.join('&')}$fragment';
  }

  static String _safeDecode(String input) {
    try {
      return Uri.decodeQueryComponent(input);
    } on ArgumentError {
      return input;
    }
  }
}
