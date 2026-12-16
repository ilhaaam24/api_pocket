import 'package:drift/drift.dart';

import 'api_requests_table.dart';

class RequestParams extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get requestId => integer()
      .references(ApiRequests, #id, onDelete: KeyAction.cascade)();
  TextColumn get paramKey => text().named('key')();
  TextColumn get paramValue => text().named('value')();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
}
