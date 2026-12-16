import 'package:drift/drift.dart';

import 'collections_table.dart';

class ApiRequests extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get collectionId => integer()
      .nullable()
      .references(Collections, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get method => text()();
  TextColumn get url => text()();
  TextColumn get body => text().nullable()();
  TextColumn get authType => text().withDefault(const Constant('none'))();
  TextColumn get credentialRef => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
