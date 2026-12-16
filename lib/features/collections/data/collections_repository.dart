import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/security/secure_storage.dart';
import '../../request_builder/domain/entities/api_request.dart' as domain;
import '../../request_builder/domain/entities/auth_config.dart';
import '../../request_builder/domain/entities/http_method.dart';
import '../../request_builder/domain/entities/key_value_item.dart';

final collectionsRepositoryProvider = Provider<CollectionsRepository>(
  (ref) => CollectionsRepository(
    db: ref.watch(appDatabaseProvider),
    secureStorage: ref.watch(secureStorageServiceProvider),
  ),
);

final collectionsStreamProvider = StreamProvider<List<CollectionSummary>>(
  (ref) => ref.watch(collectionsRepositoryProvider).watchCollections(),
);

final totalSavedRequestsCountProvider = StreamProvider<int>(
  (ref) =>
      ref.watch(collectionsRepositoryProvider).watchTotalSavedRequestsCount(),
);

final collectionRequestsStreamProvider =
    StreamProvider.family<List<domain.ApiRequest>, int>(
  (ref, collectionId) => ref
      .watch(collectionsRepositoryProvider)
      .watchRequestsInCollection(collectionId),
);

class CollectionSummary {
  const CollectionSummary({
    required this.id,
    required this.name,
    required this.description,
    required this.requestCount,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final String description;
  final int requestCount;
  final DateTime updatedAt;
}

class CollectionsRepository {
  CollectionsRepository({
    required this.db,
    required this.secureStorage,
  });

  final AppDatabase db;
  final SecureStorageService secureStorage;
  final Uuid _uuid = const Uuid();

  Stream<List<CollectionSummary>> watchCollections() {
    final query = db.select(db.collections)
      ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]);

    return query.watch().asyncMap((rows) async {
      final result = <CollectionSummary>[];
      for (final row in rows) {
        final reqs = await (db.select(db.apiRequests)
              ..where((t) => t.collectionId.equals(row.id)))
            .get();
        result.add(
          CollectionSummary(
            id: row.id,
            name: row.name,
            description: row.description,
            requestCount: reqs.length,
            updatedAt: row.updatedAt,
          ),
        );
      }
      return result;
    });
  }

  Future<List<CollectionSummary>> getCollections() async {
    final rows = await (db.select(db.collections)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
    final result = <CollectionSummary>[];
    for (final row in rows) {
      final reqs = await (db.select(db.apiRequests)
            ..where((t) => t.collectionId.equals(row.id)))
          .get();
      result.add(
        CollectionSummary(
          id: row.id,
          name: row.name,
          description: row.description,
          requestCount: reqs.length,
          updatedAt: row.updatedAt,
        ),
      );
    }
    return result;
  }

  Future<int> createCollection({
    required String name,
    String description = '',
  }) {
    final now = DateTime.now();
    return db.into(db.collections).insert(
          CollectionsCompanion.insert(
            name: name.trim(),
            description: Value(description.trim()),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
  }

  Future<void> updateCollection({
    required int id,
    required String name,
    String description = '',
  }) async {
    await (db.update(db.collections)..where((t) => t.id.equals(id))).write(
      CollectionsCompanion(
        name: Value(name.trim()),
        description: Value(description.trim()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deleteCollection(int id) async {
    final reqs = await (db.select(db.apiRequests)
          ..where((t) => t.collectionId.equals(id)))
        .get();
    for (final req in reqs) {
      if (req.credentialRef != null && req.credentialRef!.isNotEmpty) {
        await secureStorage.deleteCredential(req.credentialRef!);
      }
    }
    await (db.delete(db.collections)..where((t) => t.id.equals(id))).go();
  }

  Stream<int> watchTotalSavedRequestsCount() {
    return db.select(db.apiRequests).watch().map((rows) => rows.length);
  }

  Stream<List<domain.ApiRequest>> watchRequestsInCollection(int collectionId) {
    final query = db.select(db.apiRequests)
      ..where((t) => t.collectionId.equals(collectionId))
      ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]);

    return query.watch().asyncMap((rows) async {
      final result = <domain.ApiRequest>[];
      for (final row in rows) {
        result.add(await _hydrateRequest(row));
      }
      return result;
    });
  }

  Future<domain.ApiRequest?> getRequestById(int id) async {
    final row = await (db.select(db.apiRequests)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) {
      return null;
    }
    return _hydrateRequest(row);
  }

  Future<int> saveRequest(
    domain.ApiRequest request, {
    required int collectionId,
  }) async {
    String? credRef = request.credentialRef;

    if (request.auth.isConfigured) {
      credRef ??= _uuid.v4();
      await secureStorage.saveCredential(
        credRef,
        StoredCredential(
          bearerToken: request.auth.bearerToken,
          username: request.auth.username,
          password: request.auth.password,
        ),
      );
    } else if (credRef != null && credRef.isNotEmpty) {
      await secureStorage.deleteCredential(credRef);
      credRef = null;
    }

    final now = DateTime.now();

    return db.transaction(() async {
      late int savedId;

      if (request.id != null) {
        savedId = request.id!;
        await (db.update(db.apiRequests)..where((t) => t.id.equals(savedId)))
            .write(
          ApiRequestsCompanion(
            collectionId: Value(collectionId),
            name: Value(request.name.trim()),
            method: Value(request.method.label),
            url: Value(request.url.trim()),
            body: Value(request.body),
            authType: Value(request.auth.type.name),
            credentialRef: Value(credRef),
            updatedAt: Value(now),
          ),
        );
        await (db.delete(db.requestHeaders)
              ..where((t) => t.requestId.equals(savedId)))
            .go();
        await (db.delete(db.requestParams)
              ..where((t) => t.requestId.equals(savedId)))
            .go();
      } else {
        savedId = await db.into(db.apiRequests).insert(
              ApiRequestsCompanion.insert(
                collectionId: Value(collectionId),
                name: request.name.trim(),
                method: request.method.label,
                url: request.url.trim(),
                body: Value(request.body),
                authType: Value(request.auth.type.name),
                credentialRef: Value(credRef),
                createdAt: Value(now),
                updatedAt: Value(now),
              ),
            );
      }

      for (final header in request.headers) {
        if (header.isEmpty) {
          continue;
        }
        await db.into(db.requestHeaders).insert(
              RequestHeadersCompanion.insert(
                requestId: savedId,
                headerKey: header.key,
                headerValue: header.value,
                enabled: Value(header.enabled),
              ),
            );
      }

      for (final param in request.queryParams) {
        if (param.isEmpty) {
          continue;
        }
        await db.into(db.requestParams).insert(
              RequestParamsCompanion.insert(
                requestId: savedId,
                paramKey: param.key,
                paramValue: param.value,
                enabled: Value(param.enabled),
              ),
            );
      }

      await (db.update(db.collections)
            ..where((t) => t.id.equals(collectionId)))
          .write(CollectionsCompanion(updatedAt: Value(now)));

      return savedId;
    });
  }

  Future<int> duplicateRequest(int requestId) async {
    final original = await getRequestById(requestId);
    if (original == null || original.collectionId == null) {
      throw StateError('Request not found');
    }

    final copy = original.copyWith(
      id: null,
      name: '${original.name} (Copy)',
      credentialRef: null,
    );

    return saveRequest(
      domain.ApiRequest(
        collectionId: original.collectionId,
        name: copy.name,
        method: copy.method,
        url: copy.url,
        queryParams: copy.queryParams,
        headers: copy.headers,
        body: copy.body,
        auth: copy.auth,
        timeout: copy.timeout,
      ),
      collectionId: original.collectionId!,
    );
  }

  Future<void> deleteRequest(int requestId) async {
    final row = await (db.select(db.apiRequests)
          ..where((t) => t.id.equals(requestId)))
        .getSingleOrNull();
    if (row?.credentialRef != null && row!.credentialRef!.isNotEmpty) {
      await secureStorage.deleteCredential(row.credentialRef!);
    }
    await (db.delete(db.apiRequests)..where((t) => t.id.equals(requestId)))
        .go();
  }

  Future<domain.ApiRequest> _hydrateRequest(ApiRequest row) async {
    final headerRows = await (db.select(db.requestHeaders)
          ..where((t) => t.requestId.equals(row.id)))
        .get();
    final paramRows = await (db.select(db.requestParams)
          ..where((t) => t.requestId.equals(row.id)))
        .get();

    final authType = AuthType.values.firstWhere(
      (t) => t.name == row.authType,
      orElse: () => AuthType.none,
    );

    var auth = AuthConfig(type: authType);
    if (row.credentialRef != null && row.credentialRef!.isNotEmpty) {
      final stored = await secureStorage.readCredential(row.credentialRef!);
      if (stored != null) {
        auth = auth.copyWith(
          bearerToken: stored.bearerToken,
          username: stored.username,
          password: stored.password,
        );
      }
    }

    return domain.ApiRequest(
      id: row.id,
      collectionId: row.collectionId,
      name: row.name,
      method: HttpMethod.fromLabel(row.method),
      url: row.url,
      body: row.body ?? '',
      auth: auth,
      credentialRef: row.credentialRef,
      headers: headerRows
          .map(
            (h) => KeyValueItem(
              id: 'h_${h.id}',
              key: h.headerKey,
              value: h.headerValue,
              enabled: h.enabled,
            ),
          )
          .toList(),
      queryParams: paramRows
          .map(
            (p) => KeyValueItem(
              id: 'p_${p.id}',
              key: p.paramKey,
              value: p.paramValue,
              enabled: p.enabled,
            ),
          )
          .toList(),
    );
  }
}
