import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';
import '../../../core/security/sensitive_data_masker.dart';
import '../../request_builder/domain/entities/api_request.dart' as domain;
import '../../request_builder/domain/entities/http_method.dart';
import '../../request_builder/domain/entities/key_value_item.dart';
import '../../response_viewer/domain/entities/api_response.dart';

final historyRepositoryProvider = Provider<HistoryRepository>(
  (ref) => HistoryRepository(ref.watch(appDatabaseProvider)),
);

final historyStreamProvider = StreamProvider<List<HistoryEntry>>(
  (ref) => ref.watch(historyRepositoryProvider).watchHistory(),
);

final totalHistoryCountProvider = StreamProvider<int>(
  (ref) => ref.watch(historyRepositoryProvider).watchTotalCount(),
);

final latestHistoryEntryProvider = StreamProvider<HistoryEntry?>(
  (ref) => ref.watch(historyRepositoryProvider).watchLatest(),
);

class HistoryEntry {
  const HistoryEntry({
    required this.id,
    this.requestId,
    required this.method,
    required this.url,
    required this.maskedHeaders,
    required this.requestBody,
    this.statusCode,
    required this.durationMs,
    required this.responseSize,
    this.responseBody,
    this.errorMessage,
    required this.executedAt,
  });

  final int id;
  final int? requestId;
  final String method;
  final String url;
  final Map<String, String> maskedHeaders;
  final String requestBody;
  final int? statusCode;
  final int durationMs;
  final int responseSize;
  final String? responseBody;
  final String? errorMessage;
  final DateTime executedAt;

  domain.ApiRequest toApiRequest() {
    var idx = 0;
    final headerItems = <KeyValueItem>[];
    for (final entry in maskedHeaders.entries) {
      // Do not copy masked placeholder Authorization headers back as live tokens.
      if (SensitiveDataMasker.isSensitiveHeader(entry.key)) {
        continue;
      }
      headerItems.add(
        KeyValueItem(
          id: 'hist_h_${idx++}',
          key: entry.key,
          value: entry.value,
          enabled: true,
        ),
      );
    }

    return domain.ApiRequest(
      method: HttpMethod.fromLabel(method),
      url: url,
      headers: headerItems,
      body: requestBody,
    );
  }
}

class HistoryRepository {
  HistoryRepository(this.db);

  final AppDatabase db;

  static const int _maxStoredBodyChars = 64 * 1024;

  Future<int> recordExecution({
    required domain.ApiRequest request,
    required ApiResponse response,
    int maxRetention = AppConstants.maxFreeHistoryRecords,
  }) async {
    final maskedHeaders = SensitiveDataMasker.maskHeaders(
      request.enabledHeadersMap,
    );

    final safeResponseBody = response.body.length > _maxStoredBodyChars
        ? response.body.substring(0, _maxStoredBodyChars)
        : response.body;

    final insertedId = await db.into(db.requestHistory).insert(
          RequestHistoryCompanion.insert(
            requestId: Value(request.id),
            method: request.method.label,
            url: response.finalUrl ?? request.url.trim(),
            requestHeadersJson: Value(jsonEncode(maskedHeaders)),
            requestBody: Value(request.body),
            statusCode: Value(response.statusCode),
            durationMs: Value(response.durationMs),
            responseSize: Value(response.responseSize),
            responseBody: Value(safeResponseBody),
            errorMessage: Value(response.error),
            executedAt: Value(response.executedAt),
          ),
        );

    await _pruneOldRecords(maxRetention);
    return insertedId;
  }

  Future<void> _pruneOldRecords(int maxRetention) async {
    if (maxRetention <= 0) {
      return;
    }

    final allIds = await (db.select(db.requestHistory)
          ..orderBy([(t) => OrderingTerm.desc(t.executedAt), (t) => OrderingTerm.desc(t.id)]))
        .get();

    if (allIds.length <= maxRetention) {
      return;
    }

    final idsToDelete =
        allIds.skip(maxRetention).map((row) => row.id).toList();
    await (db.delete(db.requestHistory)..where((t) => t.id.isIn(idsToDelete)))
        .go();
  }

  Stream<List<HistoryEntry>> watchHistory() {
    final query = db.select(db.requestHistory)
      ..orderBy([
        (t) => OrderingTerm.desc(t.executedAt),
        (t) => OrderingTerm.desc(t.id),
      ]);
    return query.watch().map((rows) => rows.map(_mapRow).toList());
  }

  Stream<int> watchTotalCount() {
    return db.select(db.requestHistory).watch().map((rows) => rows.length);
  }

  Stream<HistoryEntry?> watchLatest() {
    final query = db.select(db.requestHistory)
      ..orderBy([
        (t) => OrderingTerm.desc(t.executedAt),
        (t) => OrderingTerm.desc(t.id),
      ])
      ..limit(1);
    return query.watchSingleOrNull().map(
          (row) => row == null ? null : _mapRow(row),
        );
  }

  Future<void> deleteEntry(int id) async {
    await (db.delete(db.requestHistory)..where((t) => t.id.equals(id))).go();
  }

  Future<void> clearAll() async {
    await db.delete(db.requestHistory).go();
  }

  HistoryEntry _mapRow(RequestHistoryData row) {
    Map<String, String> headers = const {};
    try {
      final decoded = jsonDecode(row.requestHeadersJson);
      if (decoded is Map<String, dynamic>) {
        headers = decoded.map((k, v) => MapEntry(k, v.toString()));
      }
    } on FormatException {
      headers = const {};
    }

    return HistoryEntry(
      id: row.id,
      requestId: row.requestId,
      method: row.method,
      url: row.url,
      maskedHeaders: headers,
      requestBody: row.requestBody ?? '',
      statusCode: row.statusCode,
      durationMs: row.durationMs,
      responseSize: row.responseSize,
      responseBody: row.responseBody,
      errorMessage: row.errorMessage,
      executedAt: row.executedAt,
    );
  }
}
