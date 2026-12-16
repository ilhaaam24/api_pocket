import 'package:api_pocket/core/utils/json_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('JsonFormatter.format', () {
    test('pretty prints nested JSON objects and arrays', () {
      const raw = '{"success":true,"data":{"id":101,"tags":["api","mobile"],"meta":null}}';
      final result = JsonFormatter.format(raw);

      expect(result.isValidJson, isTrue);
      expect(result.isEmpty, isFalse);
      expect(result.isBinary, isFalse);
      expect(result.formattedText, contains('  "success": true,'));
      expect(result.formattedText, contains('    "id": 101,'));
      expect(result.formattedText, contains('    "meta": null'));
    });

    test('falls back to raw text on invalid JSON', () {
      const raw = '<html><body>Not JSON</body></html>';
      final result = JsonFormatter.format(raw);

      expect(result.isValidJson, isFalse);
      expect(result.isEmpty, isFalse);
      expect(result.isBinary, isFalse);
      expect(result.formattedText, raw);
    });

    test('handles empty response body', () {
      final result = JsonFormatter.format('   ');

      expect(result.isEmpty, isTrue);
      expect(result.isValidJson, isFalse);
      expect(result.formattedText, isEmpty);
    });

    test('preserves binary flag and message without JSON parsing', () {
      const raw = '[Binary response: 4096 bytes (image/png)]';
      final result = JsonFormatter.format(raw, isBinary: true);

      expect(result.isBinary, isTrue);
      expect(result.isValidJson, isFalse);
      expect(result.formattedText, raw);
    });
  });

  group('JsonFormatter utilities', () {
    test('counts case-insensitive search matches', () {
      const text = '{"name": "Ilham", "alias": "ilham_dev"}';
      expect(JsonFormatter.countMatches(text, 'ilham'), 2);
      expect(JsonFormatter.countMatches(text, 'missing'), 0);
      expect(JsonFormatter.countMatches(text, ''), 0);
    });

    test('formats byte sizes cleanly', () {
      expect(JsonFormatter.formatBytes(512), '512 B');
      expect(JsonFormatter.formatBytes(1536), '1.5 KB');
      expect(JsonFormatter.formatBytes(2 * 1024 * 1024), '2.00 MB');
    });
  });
}
