import 'package:drift/drift.dart';

import 'api_requests_table.dart';

class RequestHeaders extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get requestId => integer()
      .references(ApiRequests, #id, onDelete: KeyAction.cascade)();
  TextColumn get headerKey => text().named('key')();
  TextColumn get headerValue => text().named('value')();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
}
