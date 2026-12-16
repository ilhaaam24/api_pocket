import 'package:drift/drift.dart';

import 'api_requests_table.dart';

class RequestHistory extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get requestId => integer()
      .nullable()
      .references(ApiRequests, #id, onDelete: KeyAction.setNull)();
  TextColumn get method => text()();
  TextColumn get url => text()();
  TextColumn get requestHeadersJson =>
      text().withDefault(const Constant('{}'))();
  TextColumn get requestBody => text().nullable()();
  IntColumn get statusCode => integer().nullable()();
  IntColumn get durationMs => integer().withDefault(const Constant(0))();
  IntColumn get responseSize => integer().withDefault(const Constant(0))();
  TextColumn get responseBody => text().nullable()();
  TextColumn get errorMessage => text().nullable()();
  DateTimeColumn get executedAt => dateTime().withDefault(currentDateAndTime)();
}
