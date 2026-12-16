import 'package:api_pocket/core/utils/validators.dart';
import 'package:api_pocket/features/request_builder/domain/entities/key_value_item.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RequestValidators.validateUrl', () {
    test('accepts valid https and http URLs', () {
      expect(
        RequestValidators.validateUrl('https://api.example.com/users'),
        isNull,
      );
      expect(
        RequestValidators.validateUrl('http://192.168.1.10:8080/health'),
        isNull,
      );
    });

    test('accepts URLs with environment variable placeholders', () {
      expect(
        RequestValidators.validateUrl('{{base_url}}/v1/users'),
        isNull,
      );
      expect(
        RequestValidators.validateUrl('https://{{host}}/items'),
        isNull,
      );
    });

    test('rejects empty, malformed, or unsupported scheme URLs', () {
      expect(RequestValidators.validateUrl(''), isNotNull);
      expect(RequestValidators.validateUrl('api.example.com/users'), isNotNull);
      expect(RequestValidators.validateUrl('ftp://example.com/file'), isNotNull);
      expect(
        RequestValidators.validateUrl('https://example.com/my path'),
        isNotNull,
      );
      expect(RequestValidators.validateUrl('https://'), isNotNull);
    });
  });

  group('RequestValidators.validateHeaderKey', () {
    test('accepts valid HTTP header names', () {
      expect(RequestValidators.validateHeaderKey('Content-Type'), isNull);
      expect(RequestValidators.validateHeaderKey('X-Request-Id'), isNull);
    });

    test('rejects empty or invalid header names', () {
      expect(RequestValidators.validateHeaderKey(''), isNotNull);
      expect(RequestValidators.validateHeaderKey('Bad Header'), isNotNull);
    });
  });

  group('RequestValidators JSON helpers', () {
    test('validates empty and valid JSON strings', () {
      expect(RequestValidators.validateJson(''), isNull);
      expect(RequestValidators.validateJson('{"name":"Ilham"}'), isNull);
      expect(RequestValidators.validateJson('[1, 2, 3]'), isNull);
    });

    test('rejects invalid JSON', () {
      expect(RequestValidators.validateJson('{"name":}'), isNotNull);
    });

    test('formats valid minified JSON with 2-space indent', () {
      final formatted = RequestValidators.formatJson('{"a":1,"b":true}');
      expect(formatted, '{\n  "a": 1,\n  "b": true\n}');
    });
  });

  group('UrlQueryHelper', () {
    test('extracts query params from URL while keeping disabled rows', () {
      var counter = 0;
      String nextId() => 'id_${++counter}';

      const disabled = KeyValueItem(
        id: 'disabled_1',
        key: 'debug',
        value: 'true',
        enabled: false,
      );

      final result = UrlQueryHelper.syncParamsFromUrl(
        url: 'https://api.example.com/users?page=2&limit=20',
        existingParams: const [disabled],
        nextId: nextId,
      );

      expect(result.length, 3);
      expect(result[0].key, 'page');
      expect(result[0].value, '2');
      expect(result[0].enabled, isTrue);
      expect(result[1].key, 'limit');
      expect(result[1].value, '20');
      expect(result[2], disabled);
    });

    test('applies enabled params to URL and omits disabled rows', () {
      final updated = UrlQueryHelper.applyParamsToUrl(
        url: 'https://api.example.com/users?old=1#top',
        params: const [
          KeyValueItem(id: '1', key: 'page', value: '3', enabled: true),
          KeyValueItem(id: '2', key: 'debug', value: '1', enabled: false),
          KeyValueItem(id: '3', key: 'q', value: 'hello world', enabled: true),
        ],
      );

      expect(
        updated,
        'https://api.example.com/users?page=3&q=hello+world#top',
      );
    });
  });
}
