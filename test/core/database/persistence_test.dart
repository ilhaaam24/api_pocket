import 'package:api_pocket/core/database/app_database.dart';
import 'package:api_pocket/core/security/secure_storage.dart';
import 'package:api_pocket/features/collections/data/collections_repository.dart';
import 'package:api_pocket/features/environments/data/environments_repository.dart';
import 'package:api_pocket/features/history/data/history_repository.dart';
import 'package:api_pocket/features/request_builder/domain/entities/api_request.dart'
    as domain;
import 'package:api_pocket/features/request_builder/domain/entities/auth_config.dart';
import 'package:api_pocket/features/request_builder/domain/entities/http_method.dart';
import 'package:api_pocket/features/request_builder/domain/entities/key_value_item.dart';
import 'package:api_pocket/features/response_viewer/domain/entities/api_response.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class _InMemorySecureStorageService extends SecureStorageService {
  _InMemorySecureStorageService() : super(const FlutterSecureStorage());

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
  late AppDatabase db;
  late _InMemorySecureStorageService secureStorage;
  late CollectionsRepository collectionsRepo;
  late HistoryRepository historyRepo;
  late EnvironmentsRepository envRepo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    secureStorage = _InMemorySecureStorageService();
    collectionsRepo = CollectionsRepository(
      db: db,
      secureStorage: secureStorage,
    );
    historyRepo = HistoryRepository(db);
    envRepo = EnvironmentsRepository(
      db: db,
      secureStorage: secureStorage,
    );
  });

  tearDown(() async {
    await db.close();
  });

  test('saves request with secure credential ref and no plaintext token in SQLite',
      () async {
    final collectionId = await collectionsRepo.createCollection(
      name: 'Auth APIs',
      description: 'Protected endpoints',
    );

    const secretToken = 'jwt_super_secret_token_999';
    final requestId = await collectionsRepo.saveRequest(
      const domain.ApiRequest(
        name: 'Get Profile',
        method: HttpMethod.get,
        url: 'https://api.example.com/me',
        headers: [
          KeyValueItem(id: '1', key: 'Accept', value: 'application/json'),
        ],
        queryParams: [
          KeyValueItem(id: '2', key: 'expand', value: 'roles'),
        ],
        auth: AuthConfig(
          type: AuthType.bearer,
          bearerToken: secretToken,
        ),
      ),
      collectionId: collectionId,
    );

    // Inspect raw SQLite row to guarantee zero plaintext credentials
    final rawRows = await db.select(db.apiRequests).get();
    expect(rawRows.length, 1);
    expect(rawRows.first.credentialRef, isNotNull);
    expect(rawRows.first.credentialRef, isNot(contains(secretToken)));
    expect(rawRows.first.body ?? '', isNot(contains(secretToken)));

    // Re-hydrate via repository and verify token is restored from secure storage
    final loaded = await collectionsRepo.getRequestById(requestId);
    expect(loaded, isNotNull);
    expect(loaded!.auth.type, AuthType.bearer);
    expect(loaded.auth.bearerToken, secretToken);
    expect(loaded.headers.first.key, 'Accept');
    expect(loaded.queryParams.first.key, 'expand');
  });

  test('records masked history snapshots and enforces 50-record retention',
      () async {
    for (var i = 1; i <= 55; i++) {
      await historyRepo.recordExecution(
        request: domain.ApiRequest(
          method: HttpMethod.get,
          url: 'https://api.example.com/items/$i',
          headers: const [
            KeyValueItem(
              id: '1',
              key: 'Authorization',
              value: 'Bearer my-live-secret-token',
            ),
            KeyValueItem(id: '2', key: 'Accept', value: 'application/json'),
          ],
        ),
        response: ApiResponse(
          statusCode: 200,
          durationMs: 40 + i,
          responseSize: 120,
          body: '{"id":$i}',
          executedAt: DateTime(2026, 12, 16, 12, 0, i),
        ),
        maxRetention: 50,
      );
    }

    final rawHistory = await db.select(db.requestHistory).get();
    expect(rawHistory.length, 50);

    for (final row in rawHistory) {
      expect(row.requestHeadersJson, isNot(contains('my-live-secret-token')));
      expect(row.requestHeadersJson, contains('Bearer ••••••••'));
    }
  });

  test('stores secret environment variables by reference and resolves active map',
      () async {
    final envId = await envRepo.createEnvironment('Staging', activate: true);
    await envRepo.addVariable(
      environmentId: envId,
      key: 'base_url',
      value: 'https://staging.example.com',
      isSecret: false,
    );
    await envRepo.addVariable(
      environmentId: envId,
      key: 'api_key',
      value: 'sk_staging_top_secret',
      isSecret: true,
    );

    // Raw SQLite row must never contain the secret value
    final rawVars = await db.select(db.environmentVariables).get();
    final secretRow = rawVars.firstWhere((v) => v.varKey == 'api_key');
    expect(secretRow.varValue, startsWith(EnvironmentsRepository.secretRefPrefix));
    expect(secretRow.varValue, isNot(contains('sk_staging_top_secret')));

    // Active map resolves both plain and secret values
    final activeMap = await envRepo.getActiveVariablesMap();
    expect(activeMap['base_url'], 'https://staging.example.com');
    expect(activeMap['api_key'], 'sk_staging_top_secret');
  });
}
