import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/security/sensitive_data_masker.dart';
import '../../collections/data/collections_repository.dart';
import '../../premium/domain/entitlement_policy.dart';
import '../../request_builder/domain/entities/api_request.dart';
import '../../request_builder/domain/entities/auth_config.dart';
import '../../request_builder/domain/entities/http_method.dart';
import '../../request_builder/domain/entities/key_value_item.dart';

final collectionImportExportServiceProvider =
    Provider<CollectionImportExportService>(
  (ref) => CollectionImportExportService(
    collectionsRepository: ref.watch(collectionsRepositoryProvider),
    entitlementPolicy: ref.watch(entitlementPolicyProvider),
  ),
);

class ImportValidationException implements Exception {
  const ImportValidationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ImportSummary {
  const ImportSummary({
    required this.importedCollections,
    required this.importedRequests,
    required this.skippedDueToQuota,
  });

  final int importedCollections;
  final int importedRequests;
  final int skippedDueToQuota;
}

class CollectionImportExportService {
  CollectionImportExportService({
    required this.collectionsRepository,
    required this.entitlementPolicy,
  });

  final CollectionsRepository collectionsRepository;
  final EntitlementPolicy entitlementPolicy;

  static const int currentSchemaVersion = 1;
  static const int maxImportBytes = 2 * 1024 * 1024;

  Future<String> exportCollectionsToJson() async {
    final collections = await collectionsRepository.getCollections();
    final serializedCollections = <Map<String, dynamic>>[];

    for (final col in collections) {
      final requests =
          await collectionsRepository.watchRequestsInCollection(col.id).first;

      serializedCollections.add({
        'name': col.name,
        'description': col.description,
        'requests': requests.map(_serializeRequestWithoutSecrets).toList(),
      });
    }

    final payload = {
      'app': AppConstants.appName,
      'schemaVersion': currentSchemaVersion,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'secretsExcluded': true,
      'collections': serializedCollections,
    };

    const encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(payload);
  }

  Map<String, dynamic> _serializeRequestWithoutSecrets(ApiRequest req) {
    final safeHeaders = req.headers
        .where((h) => !SensitiveDataMasker.isSensitiveHeader(h.key))
        .map(
          (h) => {
            'key': h.key,
            'value': h.value,
            'enabled': h.enabled,
          },
        )
        .toList();

    final params = req.queryParams
        .map(
          (p) => {
            'key': p.key,
            'value': p.value,
            'enabled': p.enabled,
          },
        )
        .toList();

    return {
      'name': req.name,
      'method': req.method.label,
      'url': req.url,
      'body': req.body,
      'authType': req.auth.type.name,
      'headers': safeHeaders,
      'params': params,
    };
  }

  Future<ImportSummary> importCollectionsFromJson(String rawJson) async {
    final byteLength = utf8.encode(rawJson).length;
    if (byteLength == 0) {
      throw const ImportValidationException('Import file is empty.');
    }
    if (byteLength > maxImportBytes) {
      throw const ImportValidationException(
        'Import file exceeds the 2 MB maximum size limit.',
      );
    }

    final dynamic decoded;
    try {
      decoded = jsonDecode(rawJson);
    } on FormatException catch (e) {
      throw ImportValidationException('Invalid JSON file: ${e.message}');
    }

    if (decoded is! Map<String, dynamic>) {
      throw const ImportValidationException(
        'Invalid format: root JSON must be an object.',
      );
    }

    final schemaVersion = decoded['schemaVersion'];
    if (schemaVersion != currentSchemaVersion) {
      throw ImportValidationException(
        'Unsupported backup schema version: $schemaVersion.',
      );
    }

    final rawCollections = decoded['collections'];
    if (rawCollections is! List || rawCollections.isEmpty) {
      throw const ImportValidationException(
        'No collections found in this backup file.',
      );
    }

    // Validate full payload before writing anything to SQLite.
    final parsedCollections = <_ParsedCollection>[];
    for (var i = 0; i < rawCollections.length; i++) {
      final entry = rawCollections[i];
      if (entry is! Map<String, dynamic>) {
        throw ImportValidationException(
          'Collection at index $i is not a valid object.',
        );
      }

      final name = entry['name'];
      if (name is! String || name.trim().isEmpty) {
        throw ImportValidationException(
          'Collection at index $i is missing a valid name.',
        );
      }

      final description = entry['description'] is String
          ? entry['description'] as String
          : '';

      final rawRequests = entry['requests'];
      if (rawRequests != null && rawRequests is! List) {
        throw ImportValidationException(
          'Collection "$name" has an invalid requests list.',
        );
      }

      final parsedRequests = <ApiRequest>[];
      if (rawRequests is List) {
        for (var j = 0; j < rawRequests.length; j++) {
          parsedRequests.add(_parseRequest(rawRequests[j], name, j));
        }
      }

      parsedCollections.add(
        _ParsedCollection(
          name: name.trim(),
          description: description.trim(),
          requests: parsedRequests,
        ),
      );
    }

    final existingCollections = await collectionsRepository.getCollections();
    var currentCount = existingCollections.length;
    var importedCols = 0;
    var importedReqs = 0;
    var skippedQuota = 0;

    for (final col in parsedCollections) {
      if (!entitlementPolicy.canCreateCollection(currentCount)) {
        skippedQuota++;
        continue;
      }

      final colId = await collectionsRepository.createCollection(
        name: col.name,
        description: col.description,
      );
      currentCount++;
      importedCols++;

      for (final req in col.requests) {
        await collectionsRepository.saveRequest(req, collectionId: colId);
        importedReqs++;
      }
    }

    return ImportSummary(
      importedCollections: importedCols,
      importedRequests: importedReqs,
      skippedDueToQuota: skippedQuota,
    );
  }

  ApiRequest _parseRequest(dynamic raw, String collectionName, int index) {
    if (raw is! Map<String, dynamic>) {
      throw ImportValidationException(
        'Request #$index in "$collectionName" is not a valid object.',
      );
    }

    final url = raw['url'];
    if (url is! String || url.trim().isEmpty) {
      throw ImportValidationException(
        'Request #$index in "$collectionName" is missing a valid URL.',
      );
    }

    final rawMethod = raw['method'];
    if (rawMethod is! String || rawMethod.trim().isEmpty) {
      throw ImportValidationException(
        'Request #$index in "$collectionName" is missing an HTTP method.',
      );
    }

    final name = raw['name'] is String && (raw['name'] as String).trim().isNotEmpty
        ? (raw['name'] as String).trim()
        : url.trim();
    final body = raw['body'] is String ? raw['body'] as String : '';

    final rawAuthType = raw['authType'] is String
        ? raw['authType'] as String
        : 'none';
    final authType = AuthType.values.firstWhere(
      (t) => t.name == rawAuthType,
      orElse: () => AuthType.none,
    );

    final headers = _parseKeyValues(raw['headers'], prefix: 'imp_h');
    final params = _parseKeyValues(raw['params'], prefix: 'imp_p');

    return ApiRequest(
      name: name,
      method: HttpMethod.fromLabel(rawMethod),
      url: url.trim(),
      body: body,
      auth: AuthConfig(type: authType),
      headers: headers,
      queryParams: params,
    );
  }

  List<KeyValueItem> _parseKeyValues(dynamic rawList, {required String prefix}) {
    if (rawList is! List) {
      return const [];
    }
    final items = <KeyValueItem>[];
    for (var i = 0; i < rawList.length; i++) {
      final item = rawList[i];
      if (item is! Map<String, dynamic>) {
        continue;
      }
      final key = item['key']?.toString() ?? '';
      final value = item['value']?.toString() ?? '';
      final enabled = item['enabled'] is bool ? item['enabled'] as bool : true;
      if (key.trim().isEmpty && value.trim().isEmpty) {
        continue;
      }
      items.add(
        KeyValueItem(
          id: '${prefix}_$i',
          key: key,
          value: value,
          enabled: enabled,
        ),
      );
    }
    return items;
  }
}

class _ParsedCollection {
  const _ParsedCollection({
    required this.name,
    required this.description,
    required this.requests,
  });

  final String name;
  final String description;
  final List<ApiRequest> requests;
}
