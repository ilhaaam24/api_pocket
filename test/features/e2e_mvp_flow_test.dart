import 'dart:convert';
import 'dart:io';

import 'package:api_pocket/core/database/app_database.dart';
import 'package:api_pocket/core/network/dio_client.dart';
import 'package:api_pocket/core/network/network_exceptions.dart';
import 'package:api_pocket/core/security/secure_storage.dart';
import 'package:api_pocket/core/utils/json_formatter.dart';
import 'package:api_pocket/features/collections/data/collections_repository.dart';
import 'package:api_pocket/features/environments/data/environments_repository.dart';
import 'package:api_pocket/features/history/data/history_repository.dart';
import 'package:api_pocket/features/import_export/data/collection_import_export_service.dart';
import 'package:api_pocket/features/premium/domain/entitlement_policy.dart';
import 'package:api_pocket/features/request_builder/data/repositories/dio_http_request_repository.dart';
import 'package:api_pocket/features/request_builder/domain/entities/api_request.dart'
    as domain;
import 'package:api_pocket/features/request_builder/domain/entities/auth_config.dart';
import 'package:api_pocket/features/request_builder/domain/entities/http_method.dart';
import 'package:api_pocket/features/request_builder/domain/entities/key_value_item.dart';
import 'package:api_pocket/features/request_builder/domain/usecases/send_request_usecase.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class _InMemorySecureStorage extends SecureStorageService {
  _InMemorySecureStorage() : super(const FlutterSecureStorage());

  final Map<String, StoredCredential> _creds = {};
  final Map<String, String> _secrets = {};

  @override
  Future<void> saveCredential(String ref, StoredCredential credential) async {
    _creds[ref] = credential;
  }

  @override
  Future<StoredCredential?> readCredential(String ref) async => _creds[ref];

  @override
  Future<void> deleteCredential(String ref) async {
    _creds.remove(ref);
  }

  @override
  Future<void> saveSecretVariable(String ref, String value) async {
    _secrets[ref] = value;
  }

  @override
  Future<String?> readSecretVariable(String ref) async => _secrets[ref];

  @override
  Future<void> deleteSecretVariable(String ref) async {
    _secrets.remove(ref);
  }
}

void main() {
  late HttpServer server;
  late String baseUrl;
  late AppDatabase db;
  late _InMemorySecureStorage secureStorage;
  late SendRequestUseCase sendRequest;
  late CollectionsRepository collectionsRepo;
  late HistoryRepository historyRepo;
  late EnvironmentsRepository envRepo;
  late CollectionImportExportService importExport;

  setUpAll(() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    baseUrl = 'http://127.0.0.1:${server.port}';

    server.listen((HttpRequest req) async {
      final path = req.uri.path;
      final bodyText = await utf8.decoder.bind(req).join();

      if (path == '/echo') {
        req.response.statusCode = 200;
        req.response.headers.contentType = ContentType.json;
        req.response.write(
          jsonEncode({
            'method': req.method,
            'query': req.uri.queryParameters,
            'auth': req.headers.value('authorization'),
            'customHeader': req.headers.value('x-client-test'),
            'body': bodyText,
          }),
        );
      } else if (path == '/unauthorized') {
        req.response.statusCode = 401;
        req.response.headers.contentType = ContentType.json;
        req.response.write('{"error":"Unauthorized"}');
      } else if (path == '/server-error') {
        req.response.statusCode = 500;
        req.response.headers.contentType = ContentType.json;
        req.response.write('{"error":"Internal Server Error"}');
      } else if (path == '/empty') {
        req.response.statusCode = 204;
      } else if (path == '/html') {
        req.response.statusCode = 200;
        req.response.headers.contentType = ContentType.html;
        req.response.write('<h1>Not JSON</h1>');
      } else if (path == '/binary') {
        req.response.statusCode = 200;
        req.response.headers.set('content-type', 'image/png');
        req.response.add([0x89, 0x50, 0x4E, 0x47, 0x00, 0x01, 0x02]);
      } else if (path == '/large') {
        req.response.statusCode = 200;
        req.response.headers.contentType = ContentType.text;
        req.response.write('A' * 4096);
      } else if (path == '/slow') {
        await Future<void>.delayed(const Duration(milliseconds: 500));
        req.response.statusCode = 200;
        req.response.write('{"slow":true}');
      } else {
        req.response.statusCode = 404;
        req.response.write('{"error":"Not Found"}');
      }
      await req.response.close();
    });
  });

  tearDownAll(() async {
    await server.close(force: true);
  });

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    secureStorage = _InMemorySecureStorage();
    final dioClient = DioClient();
    final repo = DioHttpRequestRepository(dioClient);
    sendRequest = SendRequestUseCase(
      repository: repo,
      secureStorage: secureStorage,
    );
    collectionsRepo = CollectionsRepository(
      db: db,
      secureStorage: secureStorage,
    );
    historyRepo = HistoryRepository(db);
    envRepo = EnvironmentsRepository(
      db: db,
      secureStorage: secureStorage,
    );
    importExport = CollectionImportExportService(
      collectionsRepository: collectionsRepo,
      entitlementPolicy: const EntitlementPolicy(isPro: false),
    );
  });

  tearDown(() async {
    await db.close();
  });

  test('executes GET, POST, PUT, PATCH, DELETE with params, headers, and auth',
      () async {
    final envId = await envRepo.createEnvironment('Local Test', activate: true);
    await envRepo.addVariable(
      environmentId: envId,
      key: 'base_url',
      value: baseUrl,
      isSecret: false,
    );
    await envRepo.addVariable(
      environmentId: envId,
      key: 'token',
      value: 'live_bearer_secret',
      isSecret: true,
    );

    final activeVars = await envRepo.getActiveVariablesMap();

    for (final method in HttpMethod.values) {
      final hasBody =
          method == HttpMethod.post || method == HttpMethod.put || method == HttpMethod.patch;
      final req = domain.ApiRequest(
        name: '${method.label} Echo',
        method: method,
        url: '{{base_url}}/echo?env=test',
        headers: const [
          KeyValueItem(id: 'h1', key: 'X-Client-Test', value: 'pocket'),
          KeyValueItem(id: 'h2', key: 'Content-Type', value: 'application/json'),
        ],
        body: hasBody ? '{"hello":"world"}' : '',
        auth: method == HttpMethod.delete
            ? const AuthConfig(
                type: AuthType.basic,
                username: 'admin',
                password: 'pw',
              )
            : const AuthConfig(
                type: AuthType.bearer,
                bearerToken: '{{token}}',
              ),
      );

      final res = await sendRequest(
        request: req,
        environmentVariables: activeVars,
      );

      expect(res.statusCode, 200);
      expect(res.durationMs, greaterThanOrEqualTo(0));
      expect(res.responseSize, greaterThan(0));

      final payload = jsonDecode(res.body) as Map<String, dynamic>;
      expect(payload['method'], method.label);
      expect((payload['query'] as Map)['env'], 'test');
      expect(payload['customHeader'], 'pocket');

      if (method == HttpMethod.delete) {
        expect(payload['auth'], startsWith('Basic '));
      } else {
        expect(payload['auth'], 'Bearer live_bearer_secret');
      }

      if (hasBody) {
        expect(payload['body'], '{"hello":"world"}');
      }

      await historyRepo.recordExecution(request: req, response: res);
    }

    final historyEntries = await historyRepo.watchHistory().first;
    expect(historyEntries.length, 5);
  });

  test('handles 401, 500, empty 204, invalid JSON, binary, large cap, and timeout',
      () async {
    final r401 = await sendRequest(
      request: domain.ApiRequest(url: '$baseUrl/unauthorized'),
    );
    expect(r401.statusCode, 401);

    final r500 = await sendRequest(
      request: domain.ApiRequest(url: '$baseUrl/server-error'),
    );
    expect(r500.statusCode, 500);

    final rEmpty = await sendRequest(
      request: domain.ApiRequest(url: '$baseUrl/empty'),
    );
    expect(rEmpty.statusCode, 204);
    expect(JsonFormatter.format(rEmpty.body).isEmpty, isTrue);

    final rHtml = await sendRequest(
      request: domain.ApiRequest(url: '$baseUrl/html'),
    );
    expect(rHtml.statusCode, 200);
    expect(JsonFormatter.format(rHtml.body).isValidJson, isFalse);

    final rBinary = await sendRequest(
      request: domain.ApiRequest(url: '$baseUrl/binary'),
    );
    expect(rBinary.statusCode, 200);
    expect(rBinary.isBinary, isTrue);

    final rLarge = await sendRequest(
      request: domain.ApiRequest(url: '$baseUrl/large'),
      maxResponseBytes: 512,
    );
    expect(rLarge.statusCode, 200);
    expect(rLarge.isTruncated, isTrue);
    expect(rLarge.body.length, 512);

    final rTimeout = await sendRequest(
      request: domain.ApiRequest(
        url: '$baseUrl/slow',
        timeout: const Duration(milliseconds: 80),
      ),
    );
    expect(rTimeout.hasError, isTrue);
    expect(rTimeout.errorType, NetworkErrorType.receiveTimeout);
  });

  test('saves collection, exports without secrets, and imports back cleanly',
      () async {
    final colId = await collectionsRepo.createCollection(name: 'E2E API');
    await collectionsRepo.saveRequest(
      domain.ApiRequest(
        name: 'Echo Test',
        method: HttpMethod.post,
        url: '$baseUrl/echo',
        body: '{"ok":true}',
        auth: const AuthConfig(
          type: AuthType.bearer,
          bearerToken: 'never_export_token',
        ),
      ),
      collectionId: colId,
    );

    final jsonBackup = await importExport.exportCollectionsToJson();
    expect(jsonBackup, isNot(contains('never_export_token')));

    await collectionsRepo.deleteCollection(colId);
    final summary = await importExport.importCollectionsFromJson(jsonBackup);
    expect(summary.importedCollections, 1);
    expect(summary.importedRequests, 1);
  });
}
