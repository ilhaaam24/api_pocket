import 'package:drift/drift.dart';

import 'environments_table.dart';

class EnvironmentVariables extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get environmentId => integer()
      .references(Environments, #id, onDelete: KeyAction.cascade)();
  TextColumn get varKey => text().named('key')();
  TextColumn get varValue => text().named('value')();
  BoolColumn get isSecret => boolean().withDefault(const Constant(false))();
}
