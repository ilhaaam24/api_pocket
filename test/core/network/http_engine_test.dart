import 'dart:convert';
import 'dart:io';

import 'package:api_pocket/core/network/dio_client.dart';
import 'package:api_pocket/core/network/network_exceptions.dart';
import 'package:api_pocket/core/security/secure_storage.dart';
import 'package:api_pocket/core/security/sensitive_data_masker.dart';
import 'package:api_pocket/features/request_builder/data/repositories/dio_http_request_repository.dart';
import 'package:api_pocket/features/request_builder/domain/entities/api_request.dart';
import 'package:api_pocket/features/request_builder/domain/entities/auth_config.dart';
import 'package:api_pocket/features/request_builder/domain/entities/http_method.dart';
import 'package:api_pocket/features/request_builder/domain/entities/key_value_item.dart';
import 'package:api_pocket/features/request_builder/domain/usecases/send_request_usecase.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

class _MockSecureStorageService extends Mock implements SecureStorageService {}

Response<List<int>> _bytesResponse({
  required String url,
  required int statusCode,
  String body = '',
  Map<String, List<String>> headers = const {},
}) {
  return Response<List<int>>(
    requestOptions: RequestOptions(path: url),
    statusCode: statusCode,
    data: utf8.encode(body),
    headers: Headers.fromMap(headers),
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue(Options());
    registerFallbackValue(CancelToken());
  });

  group('SensitiveDataMasker', () {
    test('masks Authorization Bearer, Basic, Cookie, and API key headers', () {
      final masked = SensitiveDataMasker.maskHeaders({
        'Authorization': 'Bearer super-secret-jwt-token',
        'X-Api-Key': 'sk_live_123456',
        'Cookie': 'session=abcdef',
        'Accept': 'application/json',
      });

      expect(masked['Authorization'], 'Bearer ••••••••');
      expect(masked['X-Api-Key'], '••••••••');
      expect(masked['Cookie'], '••••••••');
      expect(masked['Accept'], 'application/json');
    });

    test('redacts Bearer and Basic credentials inside log strings', () {
      const raw = 'Header Authorization: Bearer abc.def.ghi failed';
      final redacted = SensitiveDataMasker.redactLogText(raw);
      expect(redacted, isNot(contains('abc.def.ghi')));
      expect(redacted, contains('Bearer ••••••••'));
    });
  });

  group('DioClient HTTP statuses, errors, redirects, and size cap', () {
    late _MockDio mockDio;
    late DioClient client;

    setUp(() {
      mockDio = _MockDio();
      client = DioClient(dio: mockDio);
    });

    test('returns 200, 400, 401, 404, and 500 as valid HTTP responses',
        () async {
      for (final code in [200, 400, 401, 404, 500]) {
        when(
          () => mockDio.request<List<int>>(
            any(),
            data: any(named: 'data'),
            cancelToken: any(named: 'cancelToken'),
            options: any(named: 'options'),
          ),
        ).thenAnswer(
          (_) async => _bytesResponse(
            url: 'https://api.example.com/test',
            statusCode: code,
            body: '{"status":$code}',
            headers: const {
              'content-type': ['application/json'],
            },
          ),
        );

        final result = await client.send(
          method: 'GET',
          uri: Uri.parse('https://api.example.com/test'),
        );

        expect(result.statusCode, code);
        expect(result.body, '{"status":$code}');
        expect(result.isTruncated, isFalse);
      }
    });

    test('maps DNS SocketException to dnsFailure', () async {
      when(
        () => mockDio.request<List<int>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
          options: any(named: 'options'),
        ),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: 'https://invalid.local'),
          type: DioExceptionType.connectionError,
          error: const SocketException("Failed host lookup: 'invalid.local'"),
        ),
      );

      expect(
        () => client.send(
          method: 'GET',
          uri: Uri.parse('https://invalid.local'),
        ),
        throwsA(
          isA<NetworkException>().having(
            (e) => e.type,
            'type',
            NetworkErrorType.dnsFailure,
          ),
        ),
      );
    });

    test('maps connection timeout and SSL certificate errors', () async {
      when(
        () => mockDio.request<List<int>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
          options: any(named: 'options'),
        ),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: 'https://slow.example.com'),
          type: DioExceptionType.connectionTimeout,
        ),
      );

      await expectLater(
        client.send(
          method: 'GET',
          uri: Uri.parse('https://slow.example.com'),
        ),
        throwsA(
          isA<NetworkException>().having(
            (e) => e.type,
            'type',
            NetworkErrorType.connectionTimeout,
          ),
        ),
      );

      when(
        () => mockDio.request<List<int>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
          options: any(named: 'options'),
        ),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: 'https://selfsigned.example.com'),
          type: DioExceptionType.badCertificate,
        ),
      );

      await expectLater(
        client.send(
          method: 'GET',
          uri: Uri.parse('https://selfsigned.example.com'),
        ),
        throwsA(
          isA<NetworkException>().having(
            (e) => e.type,
            'type',
            NetworkErrorType.sslError,
          ),
        ),
      );
    });

    test('strips Authorization header on cross-origin redirect', () async {
      final capturedHeaders = <Map<String, dynamic>>[];

      when(
        () => mockDio.request<List<int>>(
          'https://api.origin-a.com/start',
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
          options: any(named: 'options'),
        ),
      ).thenAnswer((invocation) async {
        final opts = invocation.namedArguments[#options] as Options;
        capturedHeaders.add(Map<String, dynamic>.from(opts.headers ?? {}));
        return _bytesResponse(
          url: 'https://api.origin-a.com/start',
          statusCode: 302,
          headers: const {
            'location': ['https://cdn.origin-b.com/final'],
          },
        );
      });

      when(
        () => mockDio.request<List<int>>(
          'https://cdn.origin-b.com/final',
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
          options: any(named: 'options'),
        ),
      ).thenAnswer((invocation) async {
        final opts = invocation.namedArguments[#options] as Options;
        capturedHeaders.add(Map<String, dynamic>.from(opts.headers ?? {}));
        return _bytesResponse(
          url: 'https://cdn.origin-b.com/final',
          statusCode: 200,
          body: '{"ok":true}',
        );
      });

      final result = await client.send(
        method: 'GET',
        uri: Uri.parse('https://api.origin-a.com/start'),
        headers: const {
          'Authorization': 'Bearer secret-token',
          'Accept': 'application/json',
        },
      );

      expect(result.statusCode, 200);
      expect(result.redirectCount, 1);
      expect(capturedHeaders[0]['Authorization'], 'Bearer secret-token');
      expect(capturedHeaders[1].containsKey('Authorization'), isFalse);
      expect(capturedHeaders[1]['Accept'], 'application/json');
    });

    test('truncates response exceeding maxResponseBytes', () async {
      final largeBody = 'x' * 2048;

      when(
        () => mockDio.request<List<int>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
          options: any(named: 'options'),
        ),
      ).thenAnswer(
        (_) async => _bytesResponse(
          url: 'https://api.example.com/large',
          statusCode: 200,
          body: largeBody,
        ),
      );

      final result = await client.send(
        method: 'GET',
        uri: Uri.parse('https://api.example.com/large'),
        maxResponseBytes: 512,
      );

      expect(result.isTruncated, isTrue);
      expect(result.rawBytesLength, 2048);
      expect(result.body.length, 512);
    });
  });

  group('SendRequestUseCase', () {
    late _MockDio mockDio;
    late _MockSecureStorageService mockStorage;
    late SendRequestUseCase useCase;

    setUp(() {
      mockDio = _MockDio();
      mockStorage = _MockSecureStorageService();
      final client = DioClient(dio: mockDio);
      final repo = DioHttpRequestRepository(client);
      useCase = SendRequestUseCase(
        repository: repo,
        secureStorage: mockStorage,
      );
    });

    test('interpolates environment variables and attaches Bearer auth',
        () async {
      Map<String, dynamic>? sentHeaders;
      String? sentUrl;

      when(
        () => mockDio.request<List<int>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
          options: any(named: 'options'),
        ),
      ).thenAnswer((invocation) async {
        sentUrl = invocation.positionalArguments.first as String;
        final opts = invocation.namedArguments[#options] as Options;
        sentHeaders = Map<String, dynamic>.from(opts.headers ?? {});
        return _bytesResponse(
          url: sentUrl!,
          statusCode: 200,
          body: '{"ok":true}',
        );
      });

      final response = await useCase(
        request: const ApiRequest(
          method: HttpMethod.get,
          url: '{{base_url}}/users',
          headers: [
            KeyValueItem(id: '1', key: 'Accept', value: 'application/json'),
          ],
          auth: AuthConfig(
            type: AuthType.bearer,
            bearerToken: '{{api_token}}',
          ),
        ),
        environmentVariables: const {
          'base_url': 'https://api.example.com',
          'api_token': 'tok_12345',
        },
      );

      expect(response.statusCode, 200);
      expect(sentUrl, 'https://api.example.com/users');
      expect(sentHeaders?['Authorization'], 'Bearer tok_12345');
      expect(response.warningMessage, isNull);
    });

    test('adds warning when sending credentials over HTTP without TLS',
        () async {
      when(
        () => mockDio.request<List<int>>(
          any(),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
          options: any(named: 'options'),
        ),
      ).thenAnswer(
        (_) async => _bytesResponse(
          url: 'http://192.168.1.50:3000/login',
          statusCode: 200,
          body: '{}',
        ),
      );

      final response = await useCase(
        request: const ApiRequest(
          method: HttpMethod.post,
          url: 'http://192.168.1.50:3000/login',
          auth: AuthConfig(
            type: AuthType.basic,
            username: 'dev',
            password: 'secret',
          ),
        ),
        allowLocalNetworkHttp: true,
      );

      expect(response.statusCode, 200);
      expect(response.warningMessage, isNotNull);
    });

    test('blocks local network HTTP when allowLocalNetworkHttp is false',
        () async {
      final response = await useCase(
        request: const ApiRequest(
          method: HttpMethod.get,
          url: 'http://192.168.1.50:3000/health',
        ),
        allowLocalNetworkHttp: false,
      );

      expect(response.hasError, isTrue);
      expect(response.errorType, NetworkErrorType.localNetworkBlocked);
    });
  });
}
