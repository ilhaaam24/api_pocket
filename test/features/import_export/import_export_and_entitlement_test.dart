import 'package:api_pocket/core/database/app_database.dart';
import 'package:api_pocket/core/security/secure_storage.dart';
import 'package:api_pocket/features/collections/data/collections_repository.dart';
import 'package:api_pocket/features/import_export/data/collection_import_export_service.dart';
import 'package:api_pocket/features/premium/domain/entitlement_policy.dart';
import 'package:api_pocket/features/request_builder/domain/entities/api_request.dart'
    as domain;
import 'package:api_pocket/features/request_builder/domain/entities/auth_config.dart';
import 'package:api_pocket/features/request_builder/domain/entities/http_method.dart';
import 'package:api_pocket/features/request_builder/domain/entities/key_value_item.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class _InMemorySecureStorage extends SecureStorageService {
  _InMemorySecureStorage() : super(const FlutterSecureStorage());

  final Map<String, StoredCredential> _creds = {};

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
}

void main() {
  group('EntitlementPolicy', () {
    test('enforces Free tier limits and unlocks Pro limits', () {
      const free = EntitlementPolicy(isPro: false);
      expect(free.maxCollections, 3);
      expect(free.maxEnvironments, 2);
      expect(free.maxHistoryRecords, 50);
      expect(free.canCreateCollection(2), isTrue);
      expect(free.canCreateCollection(3), isFalse);
      expect(free.canCreateEnvironment(1), isTrue);
      expect(free.canCreateEnvironment(2), isFalse);

      const pro = EntitlementPolicy(isPro: true);
      expect(pro.maxCollections, isNull);
      expect(pro.canCreateCollection(100), isTrue);
      expect(pro.canCreateEnvironment(50), isTrue);
    });
  });

  group('CollectionImportExportService', () {
    late AppDatabase db;
    late CollectionsRepository collectionsRepo;
    late CollectionImportExportService service;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      collectionsRepo = CollectionsRepository(
        db: db,
        secureStorage: _InMemorySecureStorage(),
      );
      service = CollectionImportExportService(
        collectionsRepository: collectionsRepo,
        entitlementPolicy: const EntitlementPolicy(isPro: false),
      );
    });

    tearDown(() async {
      await db.close();
    });

    test('exports without secrets and imports cleanly into fresh database',
        () async {
      final colId = await collectionsRepo.createCollection(
        name: 'Users API',
        description: 'Core user endpoints',
      );
      await collectionsRepo.saveRequest(
        const domain.ApiRequest(
          name: 'List Users',
          method: HttpMethod.get,
          url: 'https://api.example.com/users',
          headers: [
            KeyValueItem(id: '1', key: 'Accept', value: 'application/json'),
            KeyValueItem(
              id: '2',
              key: 'Authorization',
              value: 'Bearer never-export-me',
            ),
          ],
          queryParams: [
            KeyValueItem(id: '3', key: 'page', value: '1'),
          ],
          auth: AuthConfig(
            type: AuthType.bearer,
            bearerToken: 'secret-bearer-token-123',
          ),
        ),
        collectionId: colId,
      );

      final exportedJson = await service.exportCollectionsToJson();
      expect(exportedJson, isNot(contains('never-export-me')));
      expect(exportedJson, isNot(contains('secret-bearer-token-123')));
      expect(exportedJson, contains('Users API'));
      expect(exportedJson, contains('application/json'));

      // Wipe and re-import
      await collectionsRepo.deleteCollection(colId);
      final summary = await service.importCollectionsFromJson(exportedJson);
      expect(summary.importedCollections, 1);
      expect(summary.importedRequests, 1);
      expect(summary.skippedDueToQuota, 0);

      final restoredCols = await collectionsRepo.getCollections();
      expect(restoredCols.length, 1);
      expect(restoredCols.first.name, 'Users API');
    });

    test('rejects invalid JSON, wrong schema version, and oversized files',
        () async {
      await expectLater(
        service.importCollectionsFromJson('{invalid json'),
        throwsA(isA<ImportValidationException>()),
      );

      await expectLater(
        service.importCollectionsFromJson('{"schemaVersion":99,"collections":[]}'),
        throwsA(isA<ImportValidationException>()),
      );

      final oversized = 'a' * (CollectionImportExportService.maxImportBytes + 10);
      await expectLater(
        service.importCollectionsFromJson(oversized),
        throwsA(isA<ImportValidationException>()),
      );
    });

    test('skips collections beyond Free tier limit of 3 during import',
        () async {
      const payload = '''
      {
        "schemaVersion": 1,
        "collections": [
          {"name": "Col 1", "requests": []},
          {"name": "Col 2", "requests": []},
          {"name": "Col 3", "requests": []},
          {"name": "Col 4", "requests": []}
        ]
      }
      ''';

      final summary = await service.importCollectionsFromJson(payload);
      expect(summary.importedCollections, 3);
      expect(summary.skippedDueToQuota, 1);
    });
  });
}
