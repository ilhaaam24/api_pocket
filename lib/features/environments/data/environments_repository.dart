import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/security/secure_storage.dart';

final environmentsRepositoryProvider = Provider<EnvironmentsRepository>(
  (ref) => EnvironmentsRepository(
    db: ref.watch(appDatabaseProvider),
    secureStorage: ref.watch(secureStorageServiceProvider),
  ),
);

final environmentsStreamProvider = StreamProvider<List<EnvironmentSummary>>(
  (ref) => ref.watch(environmentsRepositoryProvider).watchEnvironments(),
);

class EnvironmentVariableItem {
  const EnvironmentVariableItem({
    required this.id,
    required this.environmentId,
    required this.key,
    required this.value,
    required this.isSecret,
  });

  final int id;
  final int environmentId;
  final String key;
  final String value;
  final bool isSecret;
}

class EnvironmentSummary {
  const EnvironmentSummary({
    required this.id,
    required this.name,
    required this.isActive,
    required this.variables,
  });

  final int id;
  final String name;
  final bool isActive;
  final List<EnvironmentVariableItem> variables;
}

class EnvironmentsRepository {
  EnvironmentsRepository({
    required this.db,
    required this.secureStorage,
  });

  final AppDatabase db;
  final SecureStorageService secureStorage;
  final Uuid _uuid = const Uuid();

  static const String secretRefPrefix = 'secret_ref:';

  Stream<List<EnvironmentSummary>> watchEnvironments() {
    final query = db.select(db.environments)
      ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]);

    return query.watch().asyncMap((envs) async {
      final result = <EnvironmentSummary>[];
      for (final env in envs) {
        final vars = await (db.select(db.environmentVariables)
              ..where((t) => t.environmentId.equals(env.id)))
            .get();

        final items = <EnvironmentVariableItem>[];
        for (final v in vars) {
          String resolvedVal = v.varValue;
          if (v.isSecret && v.varValue.startsWith(secretRefPrefix)) {
            final ref = v.varValue.substring(secretRefPrefix.length);
            resolvedVal = await secureStorage.readSecretVariable(ref) ?? '';
          }
          items.add(
            EnvironmentVariableItem(
              id: v.id,
              environmentId: v.environmentId,
              key: v.varKey,
              value: resolvedVal,
              isSecret: v.isSecret,
            ),
          );
        }

        result.add(
          EnvironmentSummary(
            id: env.id,
            name: env.name,
            isActive: env.isActive,
            variables: items,
          ),
        );
      }
      return result;
    });
  }

  Future<int> createEnvironment(String name, {bool activate = false}) async {
    return db.transaction(() async {
      if (activate) {
        await db.update(db.environments).write(
              const EnvironmentsCompanion(isActive: Value(false)),
            );
      }
      return db.into(db.environments).insert(
            EnvironmentsCompanion.insert(
              name: name.trim(),
              isActive: Value(activate),
            ),
          );
    });
  }

  Future<void> renameEnvironment(int id, String name) async {
    await (db.update(db.environments)..where((t) => t.id.equals(id))).write(
      EnvironmentsCompanion(name: Value(name.trim())),
    );
  }

  Future<void> setActiveEnvironment(int? environmentId) async {
    await db.transaction(() async {
      await db.update(db.environments).write(
            const EnvironmentsCompanion(isActive: Value(false)),
          );
      if (environmentId != null) {
        await (db.update(db.environments)
              ..where((t) => t.id.equals(environmentId)))
            .write(const EnvironmentsCompanion(isActive: Value(true)));
      }
    });
  }

  Future<void> deleteEnvironment(int id) async {
    final vars = await (db.select(db.environmentVariables)
          ..where((t) => t.environmentId.equals(id)))
        .get();
    for (final v in vars) {
      if (v.isSecret && v.varValue.startsWith(secretRefPrefix)) {
        final ref = v.varValue.substring(secretRefPrefix.length);
        await secureStorage.deleteSecretVariable(ref);
      }
    }
    await (db.delete(db.environments)..where((t) => t.id.equals(id))).go();
  }

  Future<int> addVariable({
    required int environmentId,
    required String key,
    required String value,
    required bool isSecret,
  }) async {
    String dbValue = value;
    if (isSecret) {
      final ref = _uuid.v4();
      await secureStorage.saveSecretVariable(ref, value);
      dbValue = '$secretRefPrefix$ref';
    }

    return db.into(db.environmentVariables).insert(
          EnvironmentVariablesCompanion.insert(
            environmentId: environmentId,
            varKey: key.trim(),
            varValue: dbValue,
            isSecret: Value(isSecret),
          ),
        );
  }

  Future<void> deleteVariable(int variableId) async {
    final existing = await (db.select(db.environmentVariables)
          ..where((t) => t.id.equals(variableId)))
        .getSingleOrNull();
    if (existing != null &&
        existing.isSecret &&
        existing.varValue.startsWith(secretRefPrefix)) {
      final ref = existing.varValue.substring(secretRefPrefix.length);
      await secureStorage.deleteSecretVariable(ref);
    }
    await (db.delete(db.environmentVariables)
          ..where((t) => t.id.equals(variableId)))
        .go();
  }

  Future<Map<String, String>> getActiveVariablesMap() async {
    final activeEnv = await (db.select(db.environments)
          ..where((t) => t.isActive.equals(true))
          ..limit(1))
        .getSingleOrNull();

    if (activeEnv == null) {
      return const {};
    }

    final vars = await (db.select(db.environmentVariables)
          ..where((t) => t.environmentId.equals(activeEnv.id)))
        .get();

    final map = <String, String>{};
    for (final v in vars) {
      if (v.varKey.trim().isEmpty) {
        continue;
      }
      if (v.isSecret && v.varValue.startsWith(secretRefPrefix)) {
        final ref = v.varValue.substring(secretRefPrefix.length);
        map[v.varKey.trim()] =
            await secureStorage.readSecretVariable(ref) ?? '';
      } else {
        map[v.varKey.trim()] = v.varValue;
      }
    }
    return map;
  }
}
