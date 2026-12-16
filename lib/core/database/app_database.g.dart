// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CollectionsTable extends Collections
    with TableInfo<$CollectionsTable, Collection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CollectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'collections';
  @override
  VerificationContext validateIntegrity(
    Insertable<Collection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Collection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Collection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CollectionsTable createAlias(String alias) {
    return $CollectionsTable(attachedDatabase, alias);
  }
}

class Collection extends DataClass implements Insertable<Collection> {
  final int id;
  final String name;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Collection({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CollectionsCompanion toCompanion(bool nullToAbsent) {
    return CollectionsCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Collection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Collection(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Collection copyWith({
    int? id,
    String? name,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Collection(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Collection copyWithCompanion(CollectionsCompanion data) {
    return Collection(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Collection(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, description, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Collection &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CollectionsCompanion extends UpdateCompanion<Collection> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> description;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CollectionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CollectionsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Collection> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CollectionsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? description,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return CollectionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CollectionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ApiRequestsTable extends ApiRequests
    with TableInfo<$ApiRequestsTable, ApiRequest> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ApiRequestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _collectionIdMeta = const VerificationMeta(
    'collectionId',
  );
  @override
  late final GeneratedColumn<int> collectionId = GeneratedColumn<int>(
    'collection_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES collections (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _authTypeMeta = const VerificationMeta(
    'authType',
  );
  @override
  late final GeneratedColumn<String> authType = GeneratedColumn<String>(
    'auth_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _credentialRefMeta = const VerificationMeta(
    'credentialRef',
  );
  @override
  late final GeneratedColumn<String> credentialRef = GeneratedColumn<String>(
    'credential_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    collectionId,
    name,
    method,
    url,
    body,
    authType,
    credentialRef,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'api_requests';
  @override
  VerificationContext validateIntegrity(
    Insertable<ApiRequest> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('collection_id')) {
      context.handle(
        _collectionIdMeta,
        collectionId.isAcceptableOrUnknown(
          data['collection_id']!,
          _collectionIdMeta,
        ),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    }
    if (data.containsKey('auth_type')) {
      context.handle(
        _authTypeMeta,
        authType.isAcceptableOrUnknown(data['auth_type']!, _authTypeMeta),
      );
    }
    if (data.containsKey('credential_ref')) {
      context.handle(
        _credentialRefMeta,
        credentialRef.isAcceptableOrUnknown(
          data['credential_ref']!,
          _credentialRefMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ApiRequest map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ApiRequest(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      collectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}collection_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      ),
      authType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auth_type'],
      )!,
      credentialRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}credential_ref'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ApiRequestsTable createAlias(String alias) {
    return $ApiRequestsTable(attachedDatabase, alias);
  }
}

class ApiRequest extends DataClass implements Insertable<ApiRequest> {
  final int id;
  final int? collectionId;
  final String name;
  final String method;
  final String url;
  final String? body;
  final String authType;
  final String? credentialRef;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ApiRequest({
    required this.id,
    this.collectionId,
    required this.name,
    required this.method,
    required this.url,
    this.body,
    required this.authType,
    this.credentialRef,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || collectionId != null) {
      map['collection_id'] = Variable<int>(collectionId);
    }
    map['name'] = Variable<String>(name);
    map['method'] = Variable<String>(method);
    map['url'] = Variable<String>(url);
    if (!nullToAbsent || body != null) {
      map['body'] = Variable<String>(body);
    }
    map['auth_type'] = Variable<String>(authType);
    if (!nullToAbsent || credentialRef != null) {
      map['credential_ref'] = Variable<String>(credentialRef);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ApiRequestsCompanion toCompanion(bool nullToAbsent) {
    return ApiRequestsCompanion(
      id: Value(id),
      collectionId: collectionId == null && nullToAbsent
          ? const Value.absent()
          : Value(collectionId),
      name: Value(name),
      method: Value(method),
      url: Value(url),
      body: body == null && nullToAbsent ? const Value.absent() : Value(body),
      authType: Value(authType),
      credentialRef: credentialRef == null && nullToAbsent
          ? const Value.absent()
          : Value(credentialRef),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ApiRequest.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ApiRequest(
      id: serializer.fromJson<int>(json['id']),
      collectionId: serializer.fromJson<int?>(json['collectionId']),
      name: serializer.fromJson<String>(json['name']),
      method: serializer.fromJson<String>(json['method']),
      url: serializer.fromJson<String>(json['url']),
      body: serializer.fromJson<String?>(json['body']),
      authType: serializer.fromJson<String>(json['authType']),
      credentialRef: serializer.fromJson<String?>(json['credentialRef']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'collectionId': serializer.toJson<int?>(collectionId),
      'name': serializer.toJson<String>(name),
      'method': serializer.toJson<String>(method),
      'url': serializer.toJson<String>(url),
      'body': serializer.toJson<String?>(body),
      'authType': serializer.toJson<String>(authType),
      'credentialRef': serializer.toJson<String?>(credentialRef),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ApiRequest copyWith({
    int? id,
    Value<int?> collectionId = const Value.absent(),
    String? name,
    String? method,
    String? url,
    Value<String?> body = const Value.absent(),
    String? authType,
    Value<String?> credentialRef = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ApiRequest(
    id: id ?? this.id,
    collectionId: collectionId.present ? collectionId.value : this.collectionId,
    name: name ?? this.name,
    method: method ?? this.method,
    url: url ?? this.url,
    body: body.present ? body.value : this.body,
    authType: authType ?? this.authType,
    credentialRef: credentialRef.present
        ? credentialRef.value
        : this.credentialRef,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ApiRequest copyWithCompanion(ApiRequestsCompanion data) {
    return ApiRequest(
      id: data.id.present ? data.id.value : this.id,
      collectionId: data.collectionId.present
          ? data.collectionId.value
          : this.collectionId,
      name: data.name.present ? data.name.value : this.name,
      method: data.method.present ? data.method.value : this.method,
      url: data.url.present ? data.url.value : this.url,
      body: data.body.present ? data.body.value : this.body,
      authType: data.authType.present ? data.authType.value : this.authType,
      credentialRef: data.credentialRef.present
          ? data.credentialRef.value
          : this.credentialRef,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ApiRequest(')
          ..write('id: $id, ')
          ..write('collectionId: $collectionId, ')
          ..write('name: $name, ')
          ..write('method: $method, ')
          ..write('url: $url, ')
          ..write('body: $body, ')
          ..write('authType: $authType, ')
          ..write('credentialRef: $credentialRef, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    collectionId,
    name,
    method,
    url,
    body,
    authType,
    credentialRef,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ApiRequest &&
          other.id == this.id &&
          other.collectionId == this.collectionId &&
          other.name == this.name &&
          other.method == this.method &&
          other.url == this.url &&
          other.body == this.body &&
          other.authType == this.authType &&
          other.credentialRef == this.credentialRef &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ApiRequestsCompanion extends UpdateCompanion<ApiRequest> {
  final Value<int> id;
  final Value<int?> collectionId;
  final Value<String> name;
  final Value<String> method;
  final Value<String> url;
  final Value<String?> body;
  final Value<String> authType;
  final Value<String?> credentialRef;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ApiRequestsCompanion({
    this.id = const Value.absent(),
    this.collectionId = const Value.absent(),
    this.name = const Value.absent(),
    this.method = const Value.absent(),
    this.url = const Value.absent(),
    this.body = const Value.absent(),
    this.authType = const Value.absent(),
    this.credentialRef = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ApiRequestsCompanion.insert({
    this.id = const Value.absent(),
    this.collectionId = const Value.absent(),
    required String name,
    required String method,
    required String url,
    this.body = const Value.absent(),
    this.authType = const Value.absent(),
    this.credentialRef = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       method = Value(method),
       url = Value(url);
  static Insertable<ApiRequest> custom({
    Expression<int>? id,
    Expression<int>? collectionId,
    Expression<String>? name,
    Expression<String>? method,
    Expression<String>? url,
    Expression<String>? body,
    Expression<String>? authType,
    Expression<String>? credentialRef,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (collectionId != null) 'collection_id': collectionId,
      if (name != null) 'name': name,
      if (method != null) 'method': method,
      if (url != null) 'url': url,
      if (body != null) 'body': body,
      if (authType != null) 'auth_type': authType,
      if (credentialRef != null) 'credential_ref': credentialRef,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ApiRequestsCompanion copyWith({
    Value<int>? id,
    Value<int?>? collectionId,
    Value<String>? name,
    Value<String>? method,
    Value<String>? url,
    Value<String?>? body,
    Value<String>? authType,
    Value<String?>? credentialRef,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ApiRequestsCompanion(
      id: id ?? this.id,
      collectionId: collectionId ?? this.collectionId,
      name: name ?? this.name,
      method: method ?? this.method,
      url: url ?? this.url,
      body: body ?? this.body,
      authType: authType ?? this.authType,
      credentialRef: credentialRef ?? this.credentialRef,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (collectionId.present) {
      map['collection_id'] = Variable<int>(collectionId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (authType.present) {
      map['auth_type'] = Variable<String>(authType.value);
    }
    if (credentialRef.present) {
      map['credential_ref'] = Variable<String>(credentialRef.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ApiRequestsCompanion(')
          ..write('id: $id, ')
          ..write('collectionId: $collectionId, ')
          ..write('name: $name, ')
          ..write('method: $method, ')
          ..write('url: $url, ')
          ..write('body: $body, ')
          ..write('authType: $authType, ')
          ..write('credentialRef: $credentialRef, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $RequestHeadersTable extends RequestHeaders
    with TableInfo<$RequestHeadersTable, RequestHeader> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RequestHeadersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _requestIdMeta = const VerificationMeta(
    'requestId',
  );
  @override
  late final GeneratedColumn<int> requestId = GeneratedColumn<int>(
    'request_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES api_requests (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _headerKeyMeta = const VerificationMeta(
    'headerKey',
  );
  @override
  late final GeneratedColumn<String> headerKey = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _headerValueMeta = const VerificationMeta(
    'headerValue',
  );
  @override
  late final GeneratedColumn<String> headerValue = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    requestId,
    headerKey,
    headerValue,
    enabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'request_headers';
  @override
  VerificationContext validateIntegrity(
    Insertable<RequestHeader> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('request_id')) {
      context.handle(
        _requestIdMeta,
        requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta),
      );
    } else if (isInserting) {
      context.missing(_requestIdMeta);
    }
    if (data.containsKey('key')) {
      context.handle(
        _headerKeyMeta,
        headerKey.isAcceptableOrUnknown(data['key']!, _headerKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_headerKeyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _headerValueMeta,
        headerValue.isAcceptableOrUnknown(data['value']!, _headerValueMeta),
      );
    } else if (isInserting) {
      context.missing(_headerValueMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RequestHeader map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RequestHeader(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      requestId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}request_id'],
      )!,
      headerKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      headerValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
    );
  }

  @override
  $RequestHeadersTable createAlias(String alias) {
    return $RequestHeadersTable(attachedDatabase, alias);
  }
}

class RequestHeader extends DataClass implements Insertable<RequestHeader> {
  final int id;
  final int requestId;
  final String headerKey;
  final String headerValue;
  final bool enabled;
  const RequestHeader({
    required this.id,
    required this.requestId,
    required this.headerKey,
    required this.headerValue,
    required this.enabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['request_id'] = Variable<int>(requestId);
    map['key'] = Variable<String>(headerKey);
    map['value'] = Variable<String>(headerValue);
    map['enabled'] = Variable<bool>(enabled);
    return map;
  }

  RequestHeadersCompanion toCompanion(bool nullToAbsent) {
    return RequestHeadersCompanion(
      id: Value(id),
      requestId: Value(requestId),
      headerKey: Value(headerKey),
      headerValue: Value(headerValue),
      enabled: Value(enabled),
    );
  }

  factory RequestHeader.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RequestHeader(
      id: serializer.fromJson<int>(json['id']),
      requestId: serializer.fromJson<int>(json['requestId']),
      headerKey: serializer.fromJson<String>(json['headerKey']),
      headerValue: serializer.fromJson<String>(json['headerValue']),
      enabled: serializer.fromJson<bool>(json['enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'requestId': serializer.toJson<int>(requestId),
      'headerKey': serializer.toJson<String>(headerKey),
      'headerValue': serializer.toJson<String>(headerValue),
      'enabled': serializer.toJson<bool>(enabled),
    };
  }

  RequestHeader copyWith({
    int? id,
    int? requestId,
    String? headerKey,
    String? headerValue,
    bool? enabled,
  }) => RequestHeader(
    id: id ?? this.id,
    requestId: requestId ?? this.requestId,
    headerKey: headerKey ?? this.headerKey,
    headerValue: headerValue ?? this.headerValue,
    enabled: enabled ?? this.enabled,
  );
  RequestHeader copyWithCompanion(RequestHeadersCompanion data) {
    return RequestHeader(
      id: data.id.present ? data.id.value : this.id,
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      headerKey: data.headerKey.present ? data.headerKey.value : this.headerKey,
      headerValue: data.headerValue.present
          ? data.headerValue.value
          : this.headerValue,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RequestHeader(')
          ..write('id: $id, ')
          ..write('requestId: $requestId, ')
          ..write('headerKey: $headerKey, ')
          ..write('headerValue: $headerValue, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, requestId, headerKey, headerValue, enabled);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestHeader &&
          other.id == this.id &&
          other.requestId == this.requestId &&
          other.headerKey == this.headerKey &&
          other.headerValue == this.headerValue &&
          other.enabled == this.enabled);
}

class RequestHeadersCompanion extends UpdateCompanion<RequestHeader> {
  final Value<int> id;
  final Value<int> requestId;
  final Value<String> headerKey;
  final Value<String> headerValue;
  final Value<bool> enabled;
  const RequestHeadersCompanion({
    this.id = const Value.absent(),
    this.requestId = const Value.absent(),
    this.headerKey = const Value.absent(),
    this.headerValue = const Value.absent(),
    this.enabled = const Value.absent(),
  });
  RequestHeadersCompanion.insert({
    this.id = const Value.absent(),
    required int requestId,
    required String headerKey,
    required String headerValue,
    this.enabled = const Value.absent(),
  }) : requestId = Value(requestId),
       headerKey = Value(headerKey),
       headerValue = Value(headerValue);
  static Insertable<RequestHeader> custom({
    Expression<int>? id,
    Expression<int>? requestId,
    Expression<String>? headerKey,
    Expression<String>? headerValue,
    Expression<bool>? enabled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (requestId != null) 'request_id': requestId,
      if (headerKey != null) 'key': headerKey,
      if (headerValue != null) 'value': headerValue,
      if (enabled != null) 'enabled': enabled,
    });
  }

  RequestHeadersCompanion copyWith({
    Value<int>? id,
    Value<int>? requestId,
    Value<String>? headerKey,
    Value<String>? headerValue,
    Value<bool>? enabled,
  }) {
    return RequestHeadersCompanion(
      id: id ?? this.id,
      requestId: requestId ?? this.requestId,
      headerKey: headerKey ?? this.headerKey,
      headerValue: headerValue ?? this.headerValue,
      enabled: enabled ?? this.enabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (requestId.present) {
      map['request_id'] = Variable<int>(requestId.value);
    }
    if (headerKey.present) {
      map['key'] = Variable<String>(headerKey.value);
    }
    if (headerValue.present) {
      map['value'] = Variable<String>(headerValue.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RequestHeadersCompanion(')
          ..write('id: $id, ')
          ..write('requestId: $requestId, ')
          ..write('headerKey: $headerKey, ')
          ..write('headerValue: $headerValue, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }
}

class $RequestParamsTable extends RequestParams
    with TableInfo<$RequestParamsTable, RequestParam> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RequestParamsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _requestIdMeta = const VerificationMeta(
    'requestId',
  );
  @override
  late final GeneratedColumn<int> requestId = GeneratedColumn<int>(
    'request_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES api_requests (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _paramKeyMeta = const VerificationMeta(
    'paramKey',
  );
  @override
  late final GeneratedColumn<String> paramKey = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paramValueMeta = const VerificationMeta(
    'paramValue',
  );
  @override
  late final GeneratedColumn<String> paramValue = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    requestId,
    paramKey,
    paramValue,
    enabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'request_params';
  @override
  VerificationContext validateIntegrity(
    Insertable<RequestParam> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('request_id')) {
      context.handle(
        _requestIdMeta,
        requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta),
      );
    } else if (isInserting) {
      context.missing(_requestIdMeta);
    }
    if (data.containsKey('key')) {
      context.handle(
        _paramKeyMeta,
        paramKey.isAcceptableOrUnknown(data['key']!, _paramKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_paramKeyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _paramValueMeta,
        paramValue.isAcceptableOrUnknown(data['value']!, _paramValueMeta),
      );
    } else if (isInserting) {
      context.missing(_paramValueMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RequestParam map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RequestParam(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      requestId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}request_id'],
      )!,
      paramKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      paramValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
    );
  }

  @override
  $RequestParamsTable createAlias(String alias) {
    return $RequestParamsTable(attachedDatabase, alias);
  }
}

class RequestParam extends DataClass implements Insertable<RequestParam> {
  final int id;
  final int requestId;
  final String paramKey;
  final String paramValue;
  final bool enabled;
  const RequestParam({
    required this.id,
    required this.requestId,
    required this.paramKey,
    required this.paramValue,
    required this.enabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['request_id'] = Variable<int>(requestId);
    map['key'] = Variable<String>(paramKey);
    map['value'] = Variable<String>(paramValue);
    map['enabled'] = Variable<bool>(enabled);
    return map;
  }

  RequestParamsCompanion toCompanion(bool nullToAbsent) {
    return RequestParamsCompanion(
      id: Value(id),
      requestId: Value(requestId),
      paramKey: Value(paramKey),
      paramValue: Value(paramValue),
      enabled: Value(enabled),
    );
  }

  factory RequestParam.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RequestParam(
      id: serializer.fromJson<int>(json['id']),
      requestId: serializer.fromJson<int>(json['requestId']),
      paramKey: serializer.fromJson<String>(json['paramKey']),
      paramValue: serializer.fromJson<String>(json['paramValue']),
      enabled: serializer.fromJson<bool>(json['enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'requestId': serializer.toJson<int>(requestId),
      'paramKey': serializer.toJson<String>(paramKey),
      'paramValue': serializer.toJson<String>(paramValue),
      'enabled': serializer.toJson<bool>(enabled),
    };
  }

  RequestParam copyWith({
    int? id,
    int? requestId,
    String? paramKey,
    String? paramValue,
    bool? enabled,
  }) => RequestParam(
    id: id ?? this.id,
    requestId: requestId ?? this.requestId,
    paramKey: paramKey ?? this.paramKey,
    paramValue: paramValue ?? this.paramValue,
    enabled: enabled ?? this.enabled,
  );
  RequestParam copyWithCompanion(RequestParamsCompanion data) {
    return RequestParam(
      id: data.id.present ? data.id.value : this.id,
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      paramKey: data.paramKey.present ? data.paramKey.value : this.paramKey,
      paramValue: data.paramValue.present
          ? data.paramValue.value
          : this.paramValue,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RequestParam(')
          ..write('id: $id, ')
          ..write('requestId: $requestId, ')
          ..write('paramKey: $paramKey, ')
          ..write('paramValue: $paramValue, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, requestId, paramKey, paramValue, enabled);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestParam &&
          other.id == this.id &&
          other.requestId == this.requestId &&
          other.paramKey == this.paramKey &&
          other.paramValue == this.paramValue &&
          other.enabled == this.enabled);
}

class RequestParamsCompanion extends UpdateCompanion<RequestParam> {
  final Value<int> id;
  final Value<int> requestId;
  final Value<String> paramKey;
  final Value<String> paramValue;
  final Value<bool> enabled;
  const RequestParamsCompanion({
    this.id = const Value.absent(),
    this.requestId = const Value.absent(),
    this.paramKey = const Value.absent(),
    this.paramValue = const Value.absent(),
    this.enabled = const Value.absent(),
  });
  RequestParamsCompanion.insert({
    this.id = const Value.absent(),
    required int requestId,
    required String paramKey,
    required String paramValue,
    this.enabled = const Value.absent(),
  }) : requestId = Value(requestId),
       paramKey = Value(paramKey),
       paramValue = Value(paramValue);
  static Insertable<RequestParam> custom({
    Expression<int>? id,
    Expression<int>? requestId,
    Expression<String>? paramKey,
    Expression<String>? paramValue,
    Expression<bool>? enabled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (requestId != null) 'request_id': requestId,
      if (paramKey != null) 'key': paramKey,
      if (paramValue != null) 'value': paramValue,
      if (enabled != null) 'enabled': enabled,
    });
  }

  RequestParamsCompanion copyWith({
    Value<int>? id,
    Value<int>? requestId,
    Value<String>? paramKey,
    Value<String>? paramValue,
    Value<bool>? enabled,
  }) {
    return RequestParamsCompanion(
      id: id ?? this.id,
      requestId: requestId ?? this.requestId,
      paramKey: paramKey ?? this.paramKey,
      paramValue: paramValue ?? this.paramValue,
      enabled: enabled ?? this.enabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (requestId.present) {
      map['request_id'] = Variable<int>(requestId.value);
    }
    if (paramKey.present) {
      map['key'] = Variable<String>(paramKey.value);
    }
    if (paramValue.present) {
      map['value'] = Variable<String>(paramValue.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RequestParamsCompanion(')
          ..write('id: $id, ')
          ..write('requestId: $requestId, ')
          ..write('paramKey: $paramKey, ')
          ..write('paramValue: $paramValue, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }
}

class $EnvironmentsTable extends Environments
    with TableInfo<$EnvironmentsTable, Environment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EnvironmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, isActive, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'environments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Environment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Environment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Environment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $EnvironmentsTable createAlias(String alias) {
    return $EnvironmentsTable(attachedDatabase, alias);
  }
}

class Environment extends DataClass implements Insertable<Environment> {
  final int id;
  final String name;
  final bool isActive;
  final DateTime createdAt;
  const Environment({
    required this.id,
    required this.name,
    required this.isActive,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  EnvironmentsCompanion toCompanion(bool nullToAbsent) {
    return EnvironmentsCompanion(
      id: Value(id),
      name: Value(name),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
    );
  }

  factory Environment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Environment(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Environment copyWith({
    int? id,
    String? name,
    bool? isActive,
    DateTime? createdAt,
  }) => Environment(
    id: id ?? this.id,
    name: name ?? this.name,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
  );
  Environment copyWithCompanion(EnvironmentsCompanion data) {
    return Environment(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Environment(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, isActive, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Environment &&
          other.id == this.id &&
          other.name == this.name &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt);
}

class EnvironmentsCompanion extends UpdateCompanion<Environment> {
  final Value<int> id;
  final Value<String> name;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  const EnvironmentsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  EnvironmentsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Environment> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  EnvironmentsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
  }) {
    return EnvironmentsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EnvironmentsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $EnvironmentVariablesTable extends EnvironmentVariables
    with TableInfo<$EnvironmentVariablesTable, EnvironmentVariable> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EnvironmentVariablesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _environmentIdMeta = const VerificationMeta(
    'environmentId',
  );
  @override
  late final GeneratedColumn<int> environmentId = GeneratedColumn<int>(
    'environment_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES environments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _varKeyMeta = const VerificationMeta('varKey');
  @override
  late final GeneratedColumn<String> varKey = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _varValueMeta = const VerificationMeta(
    'varValue',
  );
  @override
  late final GeneratedColumn<String> varValue = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSecretMeta = const VerificationMeta(
    'isSecret',
  );
  @override
  late final GeneratedColumn<bool> isSecret = GeneratedColumn<bool>(
    'is_secret',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_secret" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    environmentId,
    varKey,
    varValue,
    isSecret,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'environment_variables';
  @override
  VerificationContext validateIntegrity(
    Insertable<EnvironmentVariable> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('environment_id')) {
      context.handle(
        _environmentIdMeta,
        environmentId.isAcceptableOrUnknown(
          data['environment_id']!,
          _environmentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_environmentIdMeta);
    }
    if (data.containsKey('key')) {
      context.handle(
        _varKeyMeta,
        varKey.isAcceptableOrUnknown(data['key']!, _varKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_varKeyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _varValueMeta,
        varValue.isAcceptableOrUnknown(data['value']!, _varValueMeta),
      );
    } else if (isInserting) {
      context.missing(_varValueMeta);
    }
    if (data.containsKey('is_secret')) {
      context.handle(
        _isSecretMeta,
        isSecret.isAcceptableOrUnknown(data['is_secret']!, _isSecretMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EnvironmentVariable map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EnvironmentVariable(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      environmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}environment_id'],
      )!,
      varKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      varValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      isSecret: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_secret'],
      )!,
    );
  }

  @override
  $EnvironmentVariablesTable createAlias(String alias) {
    return $EnvironmentVariablesTable(attachedDatabase, alias);
  }
}

class EnvironmentVariable extends DataClass
    implements Insertable<EnvironmentVariable> {
  final int id;
  final int environmentId;
  final String varKey;
  final String varValue;
  final bool isSecret;
  const EnvironmentVariable({
    required this.id,
    required this.environmentId,
    required this.varKey,
    required this.varValue,
    required this.isSecret,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['environment_id'] = Variable<int>(environmentId);
    map['key'] = Variable<String>(varKey);
    map['value'] = Variable<String>(varValue);
    map['is_secret'] = Variable<bool>(isSecret);
    return map;
  }

  EnvironmentVariablesCompanion toCompanion(bool nullToAbsent) {
    return EnvironmentVariablesCompanion(
      id: Value(id),
      environmentId: Value(environmentId),
      varKey: Value(varKey),
      varValue: Value(varValue),
      isSecret: Value(isSecret),
    );
  }

  factory EnvironmentVariable.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EnvironmentVariable(
      id: serializer.fromJson<int>(json['id']),
      environmentId: serializer.fromJson<int>(json['environmentId']),
      varKey: serializer.fromJson<String>(json['varKey']),
      varValue: serializer.fromJson<String>(json['varValue']),
      isSecret: serializer.fromJson<bool>(json['isSecret']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'environmentId': serializer.toJson<int>(environmentId),
      'varKey': serializer.toJson<String>(varKey),
      'varValue': serializer.toJson<String>(varValue),
      'isSecret': serializer.toJson<bool>(isSecret),
    };
  }

  EnvironmentVariable copyWith({
    int? id,
    int? environmentId,
    String? varKey,
    String? varValue,
    bool? isSecret,
  }) => EnvironmentVariable(
    id: id ?? this.id,
    environmentId: environmentId ?? this.environmentId,
    varKey: varKey ?? this.varKey,
    varValue: varValue ?? this.varValue,
    isSecret: isSecret ?? this.isSecret,
  );
  EnvironmentVariable copyWithCompanion(EnvironmentVariablesCompanion data) {
    return EnvironmentVariable(
      id: data.id.present ? data.id.value : this.id,
      environmentId: data.environmentId.present
          ? data.environmentId.value
          : this.environmentId,
      varKey: data.varKey.present ? data.varKey.value : this.varKey,
      varValue: data.varValue.present ? data.varValue.value : this.varValue,
      isSecret: data.isSecret.present ? data.isSecret.value : this.isSecret,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EnvironmentVariable(')
          ..write('id: $id, ')
          ..write('environmentId: $environmentId, ')
          ..write('varKey: $varKey, ')
          ..write('varValue: $varValue, ')
          ..write('isSecret: $isSecret')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, environmentId, varKey, varValue, isSecret);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EnvironmentVariable &&
          other.id == this.id &&
          other.environmentId == this.environmentId &&
          other.varKey == this.varKey &&
          other.varValue == this.varValue &&
          other.isSecret == this.isSecret);
}

class EnvironmentVariablesCompanion
    extends UpdateCompanion<EnvironmentVariable> {
  final Value<int> id;
  final Value<int> environmentId;
  final Value<String> varKey;
  final Value<String> varValue;
  final Value<bool> isSecret;
  const EnvironmentVariablesCompanion({
    this.id = const Value.absent(),
    this.environmentId = const Value.absent(),
    this.varKey = const Value.absent(),
    this.varValue = const Value.absent(),
    this.isSecret = const Value.absent(),
  });
  EnvironmentVariablesCompanion.insert({
    this.id = const Value.absent(),
    required int environmentId,
    required String varKey,
    required String varValue,
    this.isSecret = const Value.absent(),
  }) : environmentId = Value(environmentId),
       varKey = Value(varKey),
       varValue = Value(varValue);
  static Insertable<EnvironmentVariable> custom({
    Expression<int>? id,
    Expression<int>? environmentId,
    Expression<String>? varKey,
    Expression<String>? varValue,
    Expression<bool>? isSecret,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (environmentId != null) 'environment_id': environmentId,
      if (varKey != null) 'key': varKey,
      if (varValue != null) 'value': varValue,
      if (isSecret != null) 'is_secret': isSecret,
    });
  }

  EnvironmentVariablesCompanion copyWith({
    Value<int>? id,
    Value<int>? environmentId,
    Value<String>? varKey,
    Value<String>? varValue,
    Value<bool>? isSecret,
  }) {
    return EnvironmentVariablesCompanion(
      id: id ?? this.id,
      environmentId: environmentId ?? this.environmentId,
      varKey: varKey ?? this.varKey,
      varValue: varValue ?? this.varValue,
      isSecret: isSecret ?? this.isSecret,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (environmentId.present) {
      map['environment_id'] = Variable<int>(environmentId.value);
    }
    if (varKey.present) {
      map['key'] = Variable<String>(varKey.value);
    }
    if (varValue.present) {
      map['value'] = Variable<String>(varValue.value);
    }
    if (isSecret.present) {
      map['is_secret'] = Variable<bool>(isSecret.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EnvironmentVariablesCompanion(')
          ..write('id: $id, ')
          ..write('environmentId: $environmentId, ')
          ..write('varKey: $varKey, ')
          ..write('varValue: $varValue, ')
          ..write('isSecret: $isSecret')
          ..write(')'))
        .toString();
  }
}

class $RequestHistoryTable extends RequestHistory
    with TableInfo<$RequestHistoryTable, RequestHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RequestHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _requestIdMeta = const VerificationMeta(
    'requestId',
  );
  @override
  late final GeneratedColumn<int> requestId = GeneratedColumn<int>(
    'request_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES api_requests (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestHeadersJsonMeta =
      const VerificationMeta('requestHeadersJson');
  @override
  late final GeneratedColumn<String> requestHeadersJson =
      GeneratedColumn<String>(
        'request_headers_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  static const VerificationMeta _requestBodyMeta = const VerificationMeta(
    'requestBody',
  );
  @override
  late final GeneratedColumn<String> requestBody = GeneratedColumn<String>(
    'request_body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusCodeMeta = const VerificationMeta(
    'statusCode',
  );
  @override
  late final GeneratedColumn<int> statusCode = GeneratedColumn<int>(
    'status_code',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _responseSizeMeta = const VerificationMeta(
    'responseSize',
  );
  @override
  late final GeneratedColumn<int> responseSize = GeneratedColumn<int>(
    'response_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _responseBodyMeta = const VerificationMeta(
    'responseBody',
  );
  @override
  late final GeneratedColumn<String> responseBody = GeneratedColumn<String>(
    'response_body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _errorMessageMeta = const VerificationMeta(
    'errorMessage',
  );
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
    'error_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _executedAtMeta = const VerificationMeta(
    'executedAt',
  );
  @override
  late final GeneratedColumn<DateTime> executedAt = GeneratedColumn<DateTime>(
    'executed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    requestId,
    method,
    url,
    requestHeadersJson,
    requestBody,
    statusCode,
    durationMs,
    responseSize,
    responseBody,
    errorMessage,
    executedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'request_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<RequestHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('request_id')) {
      context.handle(
        _requestIdMeta,
        requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta),
      );
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('request_headers_json')) {
      context.handle(
        _requestHeadersJsonMeta,
        requestHeadersJson.isAcceptableOrUnknown(
          data['request_headers_json']!,
          _requestHeadersJsonMeta,
        ),
      );
    }
    if (data.containsKey('request_body')) {
      context.handle(
        _requestBodyMeta,
        requestBody.isAcceptableOrUnknown(
          data['request_body']!,
          _requestBodyMeta,
        ),
      );
    }
    if (data.containsKey('status_code')) {
      context.handle(
        _statusCodeMeta,
        statusCode.isAcceptableOrUnknown(data['status_code']!, _statusCodeMeta),
      );
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('response_size')) {
      context.handle(
        _responseSizeMeta,
        responseSize.isAcceptableOrUnknown(
          data['response_size']!,
          _responseSizeMeta,
        ),
      );
    }
    if (data.containsKey('response_body')) {
      context.handle(
        _responseBodyMeta,
        responseBody.isAcceptableOrUnknown(
          data['response_body']!,
          _responseBodyMeta,
        ),
      );
    }
    if (data.containsKey('error_message')) {
      context.handle(
        _errorMessageMeta,
        errorMessage.isAcceptableOrUnknown(
          data['error_message']!,
          _errorMessageMeta,
        ),
      );
    }
    if (data.containsKey('executed_at')) {
      context.handle(
        _executedAtMeta,
        executedAt.isAcceptableOrUnknown(data['executed_at']!, _executedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RequestHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RequestHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      requestId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}request_id'],
      ),
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      requestHeadersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_headers_json'],
      )!,
      requestBody: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_body'],
      ),
      statusCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status_code'],
      ),
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      )!,
      responseSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}response_size'],
      )!,
      responseBody: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response_body'],
      ),
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
      executedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}executed_at'],
      )!,
    );
  }

  @override
  $RequestHistoryTable createAlias(String alias) {
    return $RequestHistoryTable(attachedDatabase, alias);
  }
}

class RequestHistoryData extends DataClass
    implements Insertable<RequestHistoryData> {
  final int id;
  final int? requestId;
  final String method;
  final String url;
  final String requestHeadersJson;
  final String? requestBody;
  final int? statusCode;
  final int durationMs;
  final int responseSize;
  final String? responseBody;
  final String? errorMessage;
  final DateTime executedAt;
  const RequestHistoryData({
    required this.id,
    this.requestId,
    required this.method,
    required this.url,
    required this.requestHeadersJson,
    this.requestBody,
    this.statusCode,
    required this.durationMs,
    required this.responseSize,
    this.responseBody,
    this.errorMessage,
    required this.executedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || requestId != null) {
      map['request_id'] = Variable<int>(requestId);
    }
    map['method'] = Variable<String>(method);
    map['url'] = Variable<String>(url);
    map['request_headers_json'] = Variable<String>(requestHeadersJson);
    if (!nullToAbsent || requestBody != null) {
      map['request_body'] = Variable<String>(requestBody);
    }
    if (!nullToAbsent || statusCode != null) {
      map['status_code'] = Variable<int>(statusCode);
    }
    map['duration_ms'] = Variable<int>(durationMs);
    map['response_size'] = Variable<int>(responseSize);
    if (!nullToAbsent || responseBody != null) {
      map['response_body'] = Variable<String>(responseBody);
    }
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    map['executed_at'] = Variable<DateTime>(executedAt);
    return map;
  }

  RequestHistoryCompanion toCompanion(bool nullToAbsent) {
    return RequestHistoryCompanion(
      id: Value(id),
      requestId: requestId == null && nullToAbsent
          ? const Value.absent()
          : Value(requestId),
      method: Value(method),
      url: Value(url),
      requestHeadersJson: Value(requestHeadersJson),
      requestBody: requestBody == null && nullToAbsent
          ? const Value.absent()
          : Value(requestBody),
      statusCode: statusCode == null && nullToAbsent
          ? const Value.absent()
          : Value(statusCode),
      durationMs: Value(durationMs),
      responseSize: Value(responseSize),
      responseBody: responseBody == null && nullToAbsent
          ? const Value.absent()
          : Value(responseBody),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      executedAt: Value(executedAt),
    );
  }

  factory RequestHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RequestHistoryData(
      id: serializer.fromJson<int>(json['id']),
      requestId: serializer.fromJson<int?>(json['requestId']),
      method: serializer.fromJson<String>(json['method']),
      url: serializer.fromJson<String>(json['url']),
      requestHeadersJson: serializer.fromJson<String>(
        json['requestHeadersJson'],
      ),
      requestBody: serializer.fromJson<String?>(json['requestBody']),
      statusCode: serializer.fromJson<int?>(json['statusCode']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      responseSize: serializer.fromJson<int>(json['responseSize']),
      responseBody: serializer.fromJson<String?>(json['responseBody']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      executedAt: serializer.fromJson<DateTime>(json['executedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'requestId': serializer.toJson<int?>(requestId),
      'method': serializer.toJson<String>(method),
      'url': serializer.toJson<String>(url),
      'requestHeadersJson': serializer.toJson<String>(requestHeadersJson),
      'requestBody': serializer.toJson<String?>(requestBody),
      'statusCode': serializer.toJson<int?>(statusCode),
      'durationMs': serializer.toJson<int>(durationMs),
      'responseSize': serializer.toJson<int>(responseSize),
      'responseBody': serializer.toJson<String?>(responseBody),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'executedAt': serializer.toJson<DateTime>(executedAt),
    };
  }

  RequestHistoryData copyWith({
    int? id,
    Value<int?> requestId = const Value.absent(),
    String? method,
    String? url,
    String? requestHeadersJson,
    Value<String?> requestBody = const Value.absent(),
    Value<int?> statusCode = const Value.absent(),
    int? durationMs,
    int? responseSize,
    Value<String?> responseBody = const Value.absent(),
    Value<String?> errorMessage = const Value.absent(),
    DateTime? executedAt,
  }) => RequestHistoryData(
    id: id ?? this.id,
    requestId: requestId.present ? requestId.value : this.requestId,
    method: method ?? this.method,
    url: url ?? this.url,
    requestHeadersJson: requestHeadersJson ?? this.requestHeadersJson,
    requestBody: requestBody.present ? requestBody.value : this.requestBody,
    statusCode: statusCode.present ? statusCode.value : this.statusCode,
    durationMs: durationMs ?? this.durationMs,
    responseSize: responseSize ?? this.responseSize,
    responseBody: responseBody.present ? responseBody.value : this.responseBody,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
    executedAt: executedAt ?? this.executedAt,
  );
  RequestHistoryData copyWithCompanion(RequestHistoryCompanion data) {
    return RequestHistoryData(
      id: data.id.present ? data.id.value : this.id,
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      method: data.method.present ? data.method.value : this.method,
      url: data.url.present ? data.url.value : this.url,
      requestHeadersJson: data.requestHeadersJson.present
          ? data.requestHeadersJson.value
          : this.requestHeadersJson,
      requestBody: data.requestBody.present
          ? data.requestBody.value
          : this.requestBody,
      statusCode: data.statusCode.present
          ? data.statusCode.value
          : this.statusCode,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      responseSize: data.responseSize.present
          ? data.responseSize.value
          : this.responseSize,
      responseBody: data.responseBody.present
          ? data.responseBody.value
          : this.responseBody,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      executedAt: data.executedAt.present
          ? data.executedAt.value
          : this.executedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RequestHistoryData(')
          ..write('id: $id, ')
          ..write('requestId: $requestId, ')
          ..write('method: $method, ')
          ..write('url: $url, ')
          ..write('requestHeadersJson: $requestHeadersJson, ')
          ..write('requestBody: $requestBody, ')
          ..write('statusCode: $statusCode, ')
          ..write('durationMs: $durationMs, ')
          ..write('responseSize: $responseSize, ')
          ..write('responseBody: $responseBody, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('executedAt: $executedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    requestId,
    method,
    url,
    requestHeadersJson,
    requestBody,
    statusCode,
    durationMs,
    responseSize,
    responseBody,
    errorMessage,
    executedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestHistoryData &&
          other.id == this.id &&
          other.requestId == this.requestId &&
          other.method == this.method &&
          other.url == this.url &&
          other.requestHeadersJson == this.requestHeadersJson &&
          other.requestBody == this.requestBody &&
          other.statusCode == this.statusCode &&
          other.durationMs == this.durationMs &&
          other.responseSize == this.responseSize &&
          other.responseBody == this.responseBody &&
          other.errorMessage == this.errorMessage &&
          other.executedAt == this.executedAt);
}

class RequestHistoryCompanion extends UpdateCompanion<RequestHistoryData> {
  final Value<int> id;
  final Value<int?> requestId;
  final Value<String> method;
  final Value<String> url;
  final Value<String> requestHeadersJson;
  final Value<String?> requestBody;
  final Value<int?> statusCode;
  final Value<int> durationMs;
  final Value<int> responseSize;
  final Value<String?> responseBody;
  final Value<String?> errorMessage;
  final Value<DateTime> executedAt;
  const RequestHistoryCompanion({
    this.id = const Value.absent(),
    this.requestId = const Value.absent(),
    this.method = const Value.absent(),
    this.url = const Value.absent(),
    this.requestHeadersJson = const Value.absent(),
    this.requestBody = const Value.absent(),
    this.statusCode = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.responseSize = const Value.absent(),
    this.responseBody = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.executedAt = const Value.absent(),
  });
  RequestHistoryCompanion.insert({
    this.id = const Value.absent(),
    this.requestId = const Value.absent(),
    required String method,
    required String url,
    this.requestHeadersJson = const Value.absent(),
    this.requestBody = const Value.absent(),
    this.statusCode = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.responseSize = const Value.absent(),
    this.responseBody = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.executedAt = const Value.absent(),
  }) : method = Value(method),
       url = Value(url);
  static Insertable<RequestHistoryData> custom({
    Expression<int>? id,
    Expression<int>? requestId,
    Expression<String>? method,
    Expression<String>? url,
    Expression<String>? requestHeadersJson,
    Expression<String>? requestBody,
    Expression<int>? statusCode,
    Expression<int>? durationMs,
    Expression<int>? responseSize,
    Expression<String>? responseBody,
    Expression<String>? errorMessage,
    Expression<DateTime>? executedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (requestId != null) 'request_id': requestId,
      if (method != null) 'method': method,
      if (url != null) 'url': url,
      if (requestHeadersJson != null)
        'request_headers_json': requestHeadersJson,
      if (requestBody != null) 'request_body': requestBody,
      if (statusCode != null) 'status_code': statusCode,
      if (durationMs != null) 'duration_ms': durationMs,
      if (responseSize != null) 'response_size': responseSize,
      if (responseBody != null) 'response_body': responseBody,
      if (errorMessage != null) 'error_message': errorMessage,
      if (executedAt != null) 'executed_at': executedAt,
    });
  }

  RequestHistoryCompanion copyWith({
    Value<int>? id,
    Value<int?>? requestId,
    Value<String>? method,
    Value<String>? url,
    Value<String>? requestHeadersJson,
    Value<String?>? requestBody,
    Value<int?>? statusCode,
    Value<int>? durationMs,
    Value<int>? responseSize,
    Value<String?>? responseBody,
    Value<String?>? errorMessage,
    Value<DateTime>? executedAt,
  }) {
    return RequestHistoryCompanion(
      id: id ?? this.id,
      requestId: requestId ?? this.requestId,
      method: method ?? this.method,
      url: url ?? this.url,
      requestHeadersJson: requestHeadersJson ?? this.requestHeadersJson,
      requestBody: requestBody ?? this.requestBody,
      statusCode: statusCode ?? this.statusCode,
      durationMs: durationMs ?? this.durationMs,
      responseSize: responseSize ?? this.responseSize,
      responseBody: responseBody ?? this.responseBody,
      errorMessage: errorMessage ?? this.errorMessage,
      executedAt: executedAt ?? this.executedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (requestId.present) {
      map['request_id'] = Variable<int>(requestId.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (requestHeadersJson.present) {
      map['request_headers_json'] = Variable<String>(requestHeadersJson.value);
    }
    if (requestBody.present) {
      map['request_body'] = Variable<String>(requestBody.value);
    }
    if (statusCode.present) {
      map['status_code'] = Variable<int>(statusCode.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (responseSize.present) {
      map['response_size'] = Variable<int>(responseSize.value);
    }
    if (responseBody.present) {
      map['response_body'] = Variable<String>(responseBody.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (executedAt.present) {
      map['executed_at'] = Variable<DateTime>(executedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RequestHistoryCompanion(')
          ..write('id: $id, ')
          ..write('requestId: $requestId, ')
          ..write('method: $method, ')
          ..write('url: $url, ')
          ..write('requestHeadersJson: $requestHeadersJson, ')
          ..write('requestBody: $requestBody, ')
          ..write('statusCode: $statusCode, ')
          ..write('durationMs: $durationMs, ')
          ..write('responseSize: $responseSize, ')
          ..write('responseBody: $responseBody, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('executedAt: $executedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CollectionsTable collections = $CollectionsTable(this);
  late final $ApiRequestsTable apiRequests = $ApiRequestsTable(this);
  late final $RequestHeadersTable requestHeaders = $RequestHeadersTable(this);
  late final $RequestParamsTable requestParams = $RequestParamsTable(this);
  late final $EnvironmentsTable environments = $EnvironmentsTable(this);
  late final $EnvironmentVariablesTable environmentVariables =
      $EnvironmentVariablesTable(this);
  late final $RequestHistoryTable requestHistory = $RequestHistoryTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    collections,
    apiRequests,
    requestHeaders,
    requestParams,
    environments,
    environmentVariables,
    requestHistory,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'collections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('api_requests', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'api_requests',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('request_headers', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'api_requests',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('request_params', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'environments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('environment_variables', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'api_requests',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('request_history', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$CollectionsTableCreateCompanionBuilder =
    CollectionsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> description,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$CollectionsTableUpdateCompanionBuilder =
    CollectionsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> description,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$CollectionsTableReferences
    extends BaseReferences<_$AppDatabase, $CollectionsTable, Collection> {
  $$CollectionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ApiRequestsTable, List<ApiRequest>>
  _apiRequestsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.apiRequests,
    aliasName: 'collections__id__api_requests__collection_id',
  );

  $$ApiRequestsTableProcessedTableManager get apiRequestsRefs {
    final manager = $$ApiRequestsTableTableManager(
      $_db,
      $_db.apiRequests,
    ).filter((f) => f.collectionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_apiRequestsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CollectionsTableFilterComposer
    extends Composer<_$AppDatabase, $CollectionsTable> {
  $$CollectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> apiRequestsRefs(
    Expression<bool> Function($$ApiRequestsTableFilterComposer f) f,
  ) {
    final $$ApiRequestsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.collectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableFilterComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CollectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CollectionsTable> {
  $$CollectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CollectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CollectionsTable> {
  $$CollectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> apiRequestsRefs<T extends Object>(
    Expression<T> Function($$ApiRequestsTableAnnotationComposer a) f,
  ) {
    final $$ApiRequestsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.collectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableAnnotationComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CollectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CollectionsTable,
          Collection,
          $$CollectionsTableFilterComposer,
          $$CollectionsTableOrderingComposer,
          $$CollectionsTableAnnotationComposer,
          $$CollectionsTableCreateCompanionBuilder,
          $$CollectionsTableUpdateCompanionBuilder,
          (Collection, $$CollectionsTableReferences),
          Collection,
          PrefetchHooks Function({bool apiRequestsRefs})
        > {
  $$CollectionsTableTableManager(_$AppDatabase db, $CollectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CollectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CollectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CollectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CollectionsCompanion(
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> description = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CollectionsCompanion.insert(
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CollectionsTable, Collection>(table),
                  $$CollectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({apiRequestsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (apiRequestsRefs) db.apiRequests],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (apiRequestsRefs)
                    await $_getPrefetchedDataByColumns<
                      Collection,
                      $CollectionsTable,
                      ApiRequest,
                      $ApiRequestsTable
                    >(
                      currentTable: table,
                      referencedTable: $$CollectionsTableReferences
                          ._apiRequestsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CollectionsTableReferences(
                            db,
                            table,
                            p0,
                          ).apiRequestsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'collection_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CollectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CollectionsTable,
      Collection,
      $$CollectionsTableFilterComposer,
      $$CollectionsTableOrderingComposer,
      $$CollectionsTableAnnotationComposer,
      $$CollectionsTableCreateCompanionBuilder,
      $$CollectionsTableUpdateCompanionBuilder,
      (Collection, $$CollectionsTableReferences),
      Collection,
      PrefetchHooks Function({bool apiRequestsRefs})
    >;
typedef $$ApiRequestsTableCreateCompanionBuilder =
    ApiRequestsCompanion Function({
      Value<int> id,
      Value<int?> collectionId,
      required String name,
      required String method,
      required String url,
      Value<String?> body,
      Value<String> authType,
      Value<String?> credentialRef,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$ApiRequestsTableUpdateCompanionBuilder =
    ApiRequestsCompanion Function({
      Value<int> id,
      Value<int?> collectionId,
      Value<String> name,
      Value<String> method,
      Value<String> url,
      Value<String?> body,
      Value<String> authType,
      Value<String?> credentialRef,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ApiRequestsTableReferences
    extends BaseReferences<_$AppDatabase, $ApiRequestsTable, ApiRequest> {
  $$ApiRequestsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CollectionsTable _collectionIdTable(_$AppDatabase db) => db
      .collections
      .createAlias('api_requests__collection_id__collections__id');

  $$CollectionsTableProcessedTableManager? get collectionId {
    final $_column = $_itemColumn<int>('collection_id');
    if ($_column == null) return null;
    final manager = $$CollectionsTableTableManager(
      $_db,
      $_db.collections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_collectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RequestHeadersTable, List<RequestHeader>>
  _requestHeadersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.requestHeaders,
    aliasName: 'api_requests__id__request_headers__request_id',
  );

  $$RequestHeadersTableProcessedTableManager get requestHeadersRefs {
    final manager = $$RequestHeadersTableTableManager(
      $_db,
      $_db.requestHeaders,
    ).filter((f) => f.requestId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_requestHeadersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RequestParamsTable, List<RequestParam>>
  _requestParamsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.requestParams,
    aliasName: 'api_requests__id__request_params__request_id',
  );

  $$RequestParamsTableProcessedTableManager get requestParamsRefs {
    final manager = $$RequestParamsTableTableManager(
      $_db,
      $_db.requestParams,
    ).filter((f) => f.requestId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_requestParamsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RequestHistoryTable, List<RequestHistoryData>>
  _requestHistoryRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.requestHistory,
    aliasName: 'api_requests__id__request_history__request_id',
  );

  $$RequestHistoryTableProcessedTableManager get requestHistoryRefs {
    final manager = $$RequestHistoryTableTableManager(
      $_db,
      $_db.requestHistory,
    ).filter((f) => f.requestId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_requestHistoryRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ApiRequestsTableFilterComposer
    extends Composer<_$AppDatabase, $ApiRequestsTable> {
  $$ApiRequestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authType => $composableBuilder(
    column: $table.authType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get credentialRef => $composableBuilder(
    column: $table.credentialRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CollectionsTableFilterComposer get collectionId {
    final $$CollectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.collections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CollectionsTableFilterComposer(
            $db: $db,
            $table: $db.collections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> requestHeadersRefs(
    Expression<bool> Function($$RequestHeadersTableFilterComposer f) f,
  ) {
    final $$RequestHeadersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.requestHeaders,
      getReferencedColumn: (t) => t.requestId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RequestHeadersTableFilterComposer(
            $db: $db,
            $table: $db.requestHeaders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> requestParamsRefs(
    Expression<bool> Function($$RequestParamsTableFilterComposer f) f,
  ) {
    final $$RequestParamsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.requestParams,
      getReferencedColumn: (t) => t.requestId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RequestParamsTableFilterComposer(
            $db: $db,
            $table: $db.requestParams,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> requestHistoryRefs(
    Expression<bool> Function($$RequestHistoryTableFilterComposer f) f,
  ) {
    final $$RequestHistoryTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.requestHistory,
      getReferencedColumn: (t) => t.requestId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RequestHistoryTableFilterComposer(
            $db: $db,
            $table: $db.requestHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ApiRequestsTableOrderingComposer
    extends Composer<_$AppDatabase, $ApiRequestsTable> {
  $$ApiRequestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authType => $composableBuilder(
    column: $table.authType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get credentialRef => $composableBuilder(
    column: $table.credentialRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CollectionsTableOrderingComposer get collectionId {
    final $$CollectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.collections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CollectionsTableOrderingComposer(
            $db: $db,
            $table: $db.collections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ApiRequestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ApiRequestsTable> {
  $$ApiRequestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get authType =>
      $composableBuilder(column: $table.authType, builder: (column) => column);

  GeneratedColumn<String> get credentialRef => $composableBuilder(
    column: $table.credentialRef,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CollectionsTableAnnotationComposer get collectionId {
    final $$CollectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.collections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CollectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.collections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> requestHeadersRefs<T extends Object>(
    Expression<T> Function($$RequestHeadersTableAnnotationComposer a) f,
  ) {
    final $$RequestHeadersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.requestHeaders,
      getReferencedColumn: (t) => t.requestId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RequestHeadersTableAnnotationComposer(
            $db: $db,
            $table: $db.requestHeaders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> requestParamsRefs<T extends Object>(
    Expression<T> Function($$RequestParamsTableAnnotationComposer a) f,
  ) {
    final $$RequestParamsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.requestParams,
      getReferencedColumn: (t) => t.requestId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RequestParamsTableAnnotationComposer(
            $db: $db,
            $table: $db.requestParams,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> requestHistoryRefs<T extends Object>(
    Expression<T> Function($$RequestHistoryTableAnnotationComposer a) f,
  ) {
    final $$RequestHistoryTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.requestHistory,
      getReferencedColumn: (t) => t.requestId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RequestHistoryTableAnnotationComposer(
            $db: $db,
            $table: $db.requestHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ApiRequestsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ApiRequestsTable,
          ApiRequest,
          $$ApiRequestsTableFilterComposer,
          $$ApiRequestsTableOrderingComposer,
          $$ApiRequestsTableAnnotationComposer,
          $$ApiRequestsTableCreateCompanionBuilder,
          $$ApiRequestsTableUpdateCompanionBuilder,
          (ApiRequest, $$ApiRequestsTableReferences),
          ApiRequest,
          PrefetchHooks Function({
            bool collectionId,
            bool requestHeadersRefs,
            bool requestParamsRefs,
            bool requestHistoryRefs,
          })
        > {
  $$ApiRequestsTableTableManager(_$AppDatabase db, $ApiRequestsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ApiRequestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ApiRequestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ApiRequestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> collectionId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String?> body = const Value.absent(),
                Value<String> authType = const Value.absent(),
                Value<String?> credentialRef = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ApiRequestsCompanion(
                id: id,
                collectionId: collectionId,
                name: name,
                method: method,
                url: url,
                body: body,
                authType: authType,
                credentialRef: credentialRef,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> collectionId = const Value.absent(),
                required String name,
                required String method,
                required String url,
                Value<String?> body = const Value.absent(),
                Value<String> authType = const Value.absent(),
                Value<String?> credentialRef = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ApiRequestsCompanion.insert(
                id: id,
                collectionId: collectionId,
                name: name,
                method: method,
                url: url,
                body: body,
                authType: authType,
                credentialRef: credentialRef,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ApiRequestsTable, ApiRequest>(table),
                  $$ApiRequestsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                collectionId = false,
                requestHeadersRefs = false,
                requestParamsRefs = false,
                requestHistoryRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (requestHeadersRefs) db.requestHeaders,
                    if (requestParamsRefs) db.requestParams,
                    if (requestHistoryRefs) db.requestHistory,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (collectionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.collectionId,
                            referencedTable: $$ApiRequestsTableReferences
                                ._collectionIdTable(db),
                            referencedColumn: $$ApiRequestsTableReferences
                                ._collectionIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (requestHeadersRefs)
                        await $_getPrefetchedDataByColumns<
                          ApiRequest,
                          $ApiRequestsTable,
                          RequestHeader,
                          $RequestHeadersTable
                        >(
                          currentTable: table,
                          referencedTable: $$ApiRequestsTableReferences
                              ._requestHeadersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ApiRequestsTableReferences(
                                db,
                                table,
                                p0,
                              ).requestHeadersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'request_id',
                          typedResults: items,
                        ),
                      if (requestParamsRefs)
                        await $_getPrefetchedDataByColumns<
                          ApiRequest,
                          $ApiRequestsTable,
                          RequestParam,
                          $RequestParamsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ApiRequestsTableReferences
                              ._requestParamsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ApiRequestsTableReferences(
                                db,
                                table,
                                p0,
                              ).requestParamsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'request_id',
                          typedResults: items,
                        ),
                      if (requestHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          ApiRequest,
                          $ApiRequestsTable,
                          RequestHistoryData,
                          $RequestHistoryTable
                        >(
                          currentTable: table,
                          referencedTable: $$ApiRequestsTableReferences
                              ._requestHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ApiRequestsTableReferences(
                                db,
                                table,
                                p0,
                              ).requestHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'request_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ApiRequestsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ApiRequestsTable,
      ApiRequest,
      $$ApiRequestsTableFilterComposer,
      $$ApiRequestsTableOrderingComposer,
      $$ApiRequestsTableAnnotationComposer,
      $$ApiRequestsTableCreateCompanionBuilder,
      $$ApiRequestsTableUpdateCompanionBuilder,
      (ApiRequest, $$ApiRequestsTableReferences),
      ApiRequest,
      PrefetchHooks Function({
        bool collectionId,
        bool requestHeadersRefs,
        bool requestParamsRefs,
        bool requestHistoryRefs,
      })
    >;
typedef $$RequestHeadersTableCreateCompanionBuilder =
    RequestHeadersCompanion Function({
      Value<int> id,
      required int requestId,
      required String headerKey,
      required String headerValue,
      Value<bool> enabled,
    });
typedef $$RequestHeadersTableUpdateCompanionBuilder =
    RequestHeadersCompanion Function({
      Value<int> id,
      Value<int> requestId,
      Value<String> headerKey,
      Value<String> headerValue,
      Value<bool> enabled,
    });

final class $$RequestHeadersTableReferences
    extends BaseReferences<_$AppDatabase, $RequestHeadersTable, RequestHeader> {
  $$RequestHeadersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ApiRequestsTable _requestIdTable(_$AppDatabase db) => db.apiRequests
      .createAlias('request_headers__request_id__api_requests__id');

  $$ApiRequestsTableProcessedTableManager get requestId {
    final $_column = $_itemColumn<int>('request_id')!;

    final manager = $$ApiRequestsTableTableManager(
      $_db,
      $_db.apiRequests,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_requestIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RequestHeadersTableFilterComposer
    extends Composer<_$AppDatabase, $RequestHeadersTable> {
  $$RequestHeadersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get headerKey => $composableBuilder(
    column: $table.headerKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get headerValue => $composableBuilder(
    column: $table.headerValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  $$ApiRequestsTableFilterComposer get requestId {
    final $$ApiRequestsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.requestId,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableFilterComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RequestHeadersTableOrderingComposer
    extends Composer<_$AppDatabase, $RequestHeadersTable> {
  $$RequestHeadersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get headerKey => $composableBuilder(
    column: $table.headerKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get headerValue => $composableBuilder(
    column: $table.headerValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  $$ApiRequestsTableOrderingComposer get requestId {
    final $$ApiRequestsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.requestId,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableOrderingComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RequestHeadersTableAnnotationComposer
    extends Composer<_$AppDatabase, $RequestHeadersTable> {
  $$RequestHeadersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get headerKey =>
      $composableBuilder(column: $table.headerKey, builder: (column) => column);

  GeneratedColumn<String> get headerValue => $composableBuilder(
    column: $table.headerValue,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  $$ApiRequestsTableAnnotationComposer get requestId {
    final $$ApiRequestsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.requestId,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableAnnotationComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RequestHeadersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RequestHeadersTable,
          RequestHeader,
          $$RequestHeadersTableFilterComposer,
          $$RequestHeadersTableOrderingComposer,
          $$RequestHeadersTableAnnotationComposer,
          $$RequestHeadersTableCreateCompanionBuilder,
          $$RequestHeadersTableUpdateCompanionBuilder,
          (RequestHeader, $$RequestHeadersTableReferences),
          RequestHeader,
          PrefetchHooks Function({bool requestId})
        > {
  $$RequestHeadersTableTableManager(
    _$AppDatabase db,
    $RequestHeadersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RequestHeadersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RequestHeadersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RequestHeadersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> requestId = const Value.absent(),
                Value<String> headerKey = const Value.absent(),
                Value<String> headerValue = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
              }) => RequestHeadersCompanion(
                id: id,
                requestId: requestId,
                headerKey: headerKey,
                headerValue: headerValue,
                enabled: enabled,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int requestId,
                required String headerKey,
                required String headerValue,
                Value<bool> enabled = const Value.absent(),
              }) => RequestHeadersCompanion.insert(
                id: id,
                requestId: requestId,
                headerKey: headerKey,
                headerValue: headerValue,
                enabled: enabled,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RequestHeadersTable, RequestHeader>(table),
                  $$RequestHeadersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({requestId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (requestId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.requestId,
                        referencedTable: $$RequestHeadersTableReferences
                            ._requestIdTable(db),
                        referencedColumn: $$RequestHeadersTableReferences
                            ._requestIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RequestHeadersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RequestHeadersTable,
      RequestHeader,
      $$RequestHeadersTableFilterComposer,
      $$RequestHeadersTableOrderingComposer,
      $$RequestHeadersTableAnnotationComposer,
      $$RequestHeadersTableCreateCompanionBuilder,
      $$RequestHeadersTableUpdateCompanionBuilder,
      (RequestHeader, $$RequestHeadersTableReferences),
      RequestHeader,
      PrefetchHooks Function({bool requestId})
    >;
typedef $$RequestParamsTableCreateCompanionBuilder =
    RequestParamsCompanion Function({
      Value<int> id,
      required int requestId,
      required String paramKey,
      required String paramValue,
      Value<bool> enabled,
    });
typedef $$RequestParamsTableUpdateCompanionBuilder =
    RequestParamsCompanion Function({
      Value<int> id,
      Value<int> requestId,
      Value<String> paramKey,
      Value<String> paramValue,
      Value<bool> enabled,
    });

final class $$RequestParamsTableReferences
    extends BaseReferences<_$AppDatabase, $RequestParamsTable, RequestParam> {
  $$RequestParamsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ApiRequestsTable _requestIdTable(_$AppDatabase db) => db.apiRequests
      .createAlias('request_params__request_id__api_requests__id');

  $$ApiRequestsTableProcessedTableManager get requestId {
    final $_column = $_itemColumn<int>('request_id')!;

    final manager = $$ApiRequestsTableTableManager(
      $_db,
      $_db.apiRequests,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_requestIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RequestParamsTableFilterComposer
    extends Composer<_$AppDatabase, $RequestParamsTable> {
  $$RequestParamsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paramKey => $composableBuilder(
    column: $table.paramKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paramValue => $composableBuilder(
    column: $table.paramValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  $$ApiRequestsTableFilterComposer get requestId {
    final $$ApiRequestsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.requestId,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableFilterComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RequestParamsTableOrderingComposer
    extends Composer<_$AppDatabase, $RequestParamsTable> {
  $$RequestParamsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paramKey => $composableBuilder(
    column: $table.paramKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paramValue => $composableBuilder(
    column: $table.paramValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  $$ApiRequestsTableOrderingComposer get requestId {
    final $$ApiRequestsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.requestId,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableOrderingComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RequestParamsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RequestParamsTable> {
  $$RequestParamsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get paramKey =>
      $composableBuilder(column: $table.paramKey, builder: (column) => column);

  GeneratedColumn<String> get paramValue => $composableBuilder(
    column: $table.paramValue,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  $$ApiRequestsTableAnnotationComposer get requestId {
    final $$ApiRequestsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.requestId,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableAnnotationComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RequestParamsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RequestParamsTable,
          RequestParam,
          $$RequestParamsTableFilterComposer,
          $$RequestParamsTableOrderingComposer,
          $$RequestParamsTableAnnotationComposer,
          $$RequestParamsTableCreateCompanionBuilder,
          $$RequestParamsTableUpdateCompanionBuilder,
          (RequestParam, $$RequestParamsTableReferences),
          RequestParam,
          PrefetchHooks Function({bool requestId})
        > {
  $$RequestParamsTableTableManager(_$AppDatabase db, $RequestParamsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RequestParamsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RequestParamsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RequestParamsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> requestId = const Value.absent(),
                Value<String> paramKey = const Value.absent(),
                Value<String> paramValue = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
              }) => RequestParamsCompanion(
                id: id,
                requestId: requestId,
                paramKey: paramKey,
                paramValue: paramValue,
                enabled: enabled,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int requestId,
                required String paramKey,
                required String paramValue,
                Value<bool> enabled = const Value.absent(),
              }) => RequestParamsCompanion.insert(
                id: id,
                requestId: requestId,
                paramKey: paramKey,
                paramValue: paramValue,
                enabled: enabled,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RequestParamsTable, RequestParam>(table),
                  $$RequestParamsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({requestId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (requestId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.requestId,
                        referencedTable: $$RequestParamsTableReferences
                            ._requestIdTable(db),
                        referencedColumn: $$RequestParamsTableReferences
                            ._requestIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RequestParamsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RequestParamsTable,
      RequestParam,
      $$RequestParamsTableFilterComposer,
      $$RequestParamsTableOrderingComposer,
      $$RequestParamsTableAnnotationComposer,
      $$RequestParamsTableCreateCompanionBuilder,
      $$RequestParamsTableUpdateCompanionBuilder,
      (RequestParam, $$RequestParamsTableReferences),
      RequestParam,
      PrefetchHooks Function({bool requestId})
    >;
typedef $$EnvironmentsTableCreateCompanionBuilder =
    EnvironmentsCompanion Function({
      Value<int> id,
      required String name,
      Value<bool> isActive,
      Value<DateTime> createdAt,
    });
typedef $$EnvironmentsTableUpdateCompanionBuilder =
    EnvironmentsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<bool> isActive,
      Value<DateTime> createdAt,
    });

final class $$EnvironmentsTableReferences
    extends BaseReferences<_$AppDatabase, $EnvironmentsTable, Environment> {
  $$EnvironmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $EnvironmentVariablesTable,
    List<EnvironmentVariable>
  >
  _environmentVariablesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.environmentVariables,
        aliasName: 'environments__id__environment_variables__environment_id',
      );

  $$EnvironmentVariablesTableProcessedTableManager
  get environmentVariablesRefs {
    final manager = $$EnvironmentVariablesTableTableManager(
      $_db,
      $_db.environmentVariables,
    ).filter((f) => f.environmentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _environmentVariablesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EnvironmentsTableFilterComposer
    extends Composer<_$AppDatabase, $EnvironmentsTable> {
  $$EnvironmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> environmentVariablesRefs(
    Expression<bool> Function($$EnvironmentVariablesTableFilterComposer f) f,
  ) {
    final $$EnvironmentVariablesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.environmentVariables,
      getReferencedColumn: (t) => t.environmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EnvironmentVariablesTableFilterComposer(
            $db: $db,
            $table: $db.environmentVariables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EnvironmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $EnvironmentsTable> {
  $$EnvironmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EnvironmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EnvironmentsTable> {
  $$EnvironmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> environmentVariablesRefs<T extends Object>(
    Expression<T> Function($$EnvironmentVariablesTableAnnotationComposer a) f,
  ) {
    final $$EnvironmentVariablesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.environmentVariables,
          getReferencedColumn: (t) => t.environmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EnvironmentVariablesTableAnnotationComposer(
                $db: $db,
                $table: $db.environmentVariables,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$EnvironmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EnvironmentsTable,
          Environment,
          $$EnvironmentsTableFilterComposer,
          $$EnvironmentsTableOrderingComposer,
          $$EnvironmentsTableAnnotationComposer,
          $$EnvironmentsTableCreateCompanionBuilder,
          $$EnvironmentsTableUpdateCompanionBuilder,
          (Environment, $$EnvironmentsTableReferences),
          Environment,
          PrefetchHooks Function({bool environmentVariablesRefs})
        > {
  $$EnvironmentsTableTableManager(_$AppDatabase db, $EnvironmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EnvironmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EnvironmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EnvironmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => EnvironmentsCompanion(
                id: id,
                name: name,
                isActive: isActive,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => EnvironmentsCompanion.insert(
                id: id,
                name: name,
                isActive: isActive,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EnvironmentsTable, Environment>(table),
                  $$EnvironmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({environmentVariablesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (environmentVariablesRefs) db.environmentVariables,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (environmentVariablesRefs)
                    await $_getPrefetchedDataByColumns<
                      Environment,
                      $EnvironmentsTable,
                      EnvironmentVariable,
                      $EnvironmentVariablesTable
                    >(
                      currentTable: table,
                      referencedTable: $$EnvironmentsTableReferences
                          ._environmentVariablesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$EnvironmentsTableReferences(
                            db,
                            table,
                            p0,
                          ).environmentVariablesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'environment_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$EnvironmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EnvironmentsTable,
      Environment,
      $$EnvironmentsTableFilterComposer,
      $$EnvironmentsTableOrderingComposer,
      $$EnvironmentsTableAnnotationComposer,
      $$EnvironmentsTableCreateCompanionBuilder,
      $$EnvironmentsTableUpdateCompanionBuilder,
      (Environment, $$EnvironmentsTableReferences),
      Environment,
      PrefetchHooks Function({bool environmentVariablesRefs})
    >;
typedef $$EnvironmentVariablesTableCreateCompanionBuilder =
    EnvironmentVariablesCompanion Function({
      Value<int> id,
      required int environmentId,
      required String varKey,
      required String varValue,
      Value<bool> isSecret,
    });
typedef $$EnvironmentVariablesTableUpdateCompanionBuilder =
    EnvironmentVariablesCompanion Function({
      Value<int> id,
      Value<int> environmentId,
      Value<String> varKey,
      Value<String> varValue,
      Value<bool> isSecret,
    });

final class $$EnvironmentVariablesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EnvironmentVariablesTable,
          EnvironmentVariable
        > {
  $$EnvironmentVariablesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EnvironmentsTable _environmentIdTable(_$AppDatabase db) => db
      .environments
      .createAlias('environment_variables__environment_id__environments__id');

  $$EnvironmentsTableProcessedTableManager get environmentId {
    final $_column = $_itemColumn<int>('environment_id')!;

    final manager = $$EnvironmentsTableTableManager(
      $_db,
      $_db.environments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_environmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EnvironmentVariablesTableFilterComposer
    extends Composer<_$AppDatabase, $EnvironmentVariablesTable> {
  $$EnvironmentVariablesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get varKey => $composableBuilder(
    column: $table.varKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get varValue => $composableBuilder(
    column: $table.varValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSecret => $composableBuilder(
    column: $table.isSecret,
    builder: (column) => ColumnFilters(column),
  );

  $$EnvironmentsTableFilterComposer get environmentId {
    final $$EnvironmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.environmentId,
      referencedTable: $db.environments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EnvironmentsTableFilterComposer(
            $db: $db,
            $table: $db.environments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EnvironmentVariablesTableOrderingComposer
    extends Composer<_$AppDatabase, $EnvironmentVariablesTable> {
  $$EnvironmentVariablesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get varKey => $composableBuilder(
    column: $table.varKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get varValue => $composableBuilder(
    column: $table.varValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSecret => $composableBuilder(
    column: $table.isSecret,
    builder: (column) => ColumnOrderings(column),
  );

  $$EnvironmentsTableOrderingComposer get environmentId {
    final $$EnvironmentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.environmentId,
      referencedTable: $db.environments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EnvironmentsTableOrderingComposer(
            $db: $db,
            $table: $db.environments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EnvironmentVariablesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EnvironmentVariablesTable> {
  $$EnvironmentVariablesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get varKey =>
      $composableBuilder(column: $table.varKey, builder: (column) => column);

  GeneratedColumn<String> get varValue =>
      $composableBuilder(column: $table.varValue, builder: (column) => column);

  GeneratedColumn<bool> get isSecret =>
      $composableBuilder(column: $table.isSecret, builder: (column) => column);

  $$EnvironmentsTableAnnotationComposer get environmentId {
    final $$EnvironmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.environmentId,
      referencedTable: $db.environments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EnvironmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.environments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EnvironmentVariablesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EnvironmentVariablesTable,
          EnvironmentVariable,
          $$EnvironmentVariablesTableFilterComposer,
          $$EnvironmentVariablesTableOrderingComposer,
          $$EnvironmentVariablesTableAnnotationComposer,
          $$EnvironmentVariablesTableCreateCompanionBuilder,
          $$EnvironmentVariablesTableUpdateCompanionBuilder,
          (EnvironmentVariable, $$EnvironmentVariablesTableReferences),
          EnvironmentVariable,
          PrefetchHooks Function({bool environmentId})
        > {
  $$EnvironmentVariablesTableTableManager(
    _$AppDatabase db,
    $EnvironmentVariablesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EnvironmentVariablesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EnvironmentVariablesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EnvironmentVariablesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> environmentId = const Value.absent(),
                Value<String> varKey = const Value.absent(),
                Value<String> varValue = const Value.absent(),
                Value<bool> isSecret = const Value.absent(),
              }) => EnvironmentVariablesCompanion(
                id: id,
                environmentId: environmentId,
                varKey: varKey,
                varValue: varValue,
                isSecret: isSecret,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int environmentId,
                required String varKey,
                required String varValue,
                Value<bool> isSecret = const Value.absent(),
              }) => EnvironmentVariablesCompanion.insert(
                id: id,
                environmentId: environmentId,
                varKey: varKey,
                varValue: varValue,
                isSecret: isSecret,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EnvironmentVariablesTable, EnvironmentVariable>(
                    table,
                  ),
                  $$EnvironmentVariablesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({environmentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (environmentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.environmentId,
                        referencedTable: $$EnvironmentVariablesTableReferences
                            ._environmentIdTable(db),
                        referencedColumn: $$EnvironmentVariablesTableReferences
                            ._environmentIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EnvironmentVariablesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EnvironmentVariablesTable,
      EnvironmentVariable,
      $$EnvironmentVariablesTableFilterComposer,
      $$EnvironmentVariablesTableOrderingComposer,
      $$EnvironmentVariablesTableAnnotationComposer,
      $$EnvironmentVariablesTableCreateCompanionBuilder,
      $$EnvironmentVariablesTableUpdateCompanionBuilder,
      (EnvironmentVariable, $$EnvironmentVariablesTableReferences),
      EnvironmentVariable,
      PrefetchHooks Function({bool environmentId})
    >;
typedef $$RequestHistoryTableCreateCompanionBuilder =
    RequestHistoryCompanion Function({
      Value<int> id,
      Value<int?> requestId,
      required String method,
      required String url,
      Value<String> requestHeadersJson,
      Value<String?> requestBody,
      Value<int?> statusCode,
      Value<int> durationMs,
      Value<int> responseSize,
      Value<String?> responseBody,
      Value<String?> errorMessage,
      Value<DateTime> executedAt,
    });
typedef $$RequestHistoryTableUpdateCompanionBuilder =
    RequestHistoryCompanion Function({
      Value<int> id,
      Value<int?> requestId,
      Value<String> method,
      Value<String> url,
      Value<String> requestHeadersJson,
      Value<String?> requestBody,
      Value<int?> statusCode,
      Value<int> durationMs,
      Value<int> responseSize,
      Value<String?> responseBody,
      Value<String?> errorMessage,
      Value<DateTime> executedAt,
    });

final class $$RequestHistoryTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RequestHistoryTable,
          RequestHistoryData
        > {
  $$RequestHistoryTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ApiRequestsTable _requestIdTable(_$AppDatabase db) => db.apiRequests
      .createAlias('request_history__request_id__api_requests__id');

  $$ApiRequestsTableProcessedTableManager? get requestId {
    final $_column = $_itemColumn<int>('request_id');
    if ($_column == null) return null;
    final manager = $$ApiRequestsTableTableManager(
      $_db,
      $_db.apiRequests,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_requestIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RequestHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $RequestHistoryTable> {
  $$RequestHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestHeadersJson => $composableBuilder(
    column: $table.requestHeadersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestBody => $composableBuilder(
    column: $table.requestBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get statusCode => $composableBuilder(
    column: $table.statusCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get responseSize => $composableBuilder(
    column: $table.responseSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get responseBody => $composableBuilder(
    column: $table.responseBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get executedAt => $composableBuilder(
    column: $table.executedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ApiRequestsTableFilterComposer get requestId {
    final $$ApiRequestsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.requestId,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableFilterComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RequestHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $RequestHistoryTable> {
  $$RequestHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestHeadersJson => $composableBuilder(
    column: $table.requestHeadersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestBody => $composableBuilder(
    column: $table.requestBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get statusCode => $composableBuilder(
    column: $table.statusCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get responseSize => $composableBuilder(
    column: $table.responseSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get responseBody => $composableBuilder(
    column: $table.responseBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get executedAt => $composableBuilder(
    column: $table.executedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ApiRequestsTableOrderingComposer get requestId {
    final $$ApiRequestsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.requestId,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableOrderingComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RequestHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $RequestHistoryTable> {
  $$RequestHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get requestHeadersJson => $composableBuilder(
    column: $table.requestHeadersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get requestBody => $composableBuilder(
    column: $table.requestBody,
    builder: (column) => column,
  );

  GeneratedColumn<int> get statusCode => $composableBuilder(
    column: $table.statusCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get responseSize => $composableBuilder(
    column: $table.responseSize,
    builder: (column) => column,
  );

  GeneratedColumn<String> get responseBody => $composableBuilder(
    column: $table.responseBody,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get executedAt => $composableBuilder(
    column: $table.executedAt,
    builder: (column) => column,
  );

  $$ApiRequestsTableAnnotationComposer get requestId {
    final $$ApiRequestsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.requestId,
      referencedTable: $db.apiRequests,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiRequestsTableAnnotationComposer(
            $db: $db,
            $table: $db.apiRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RequestHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RequestHistoryTable,
          RequestHistoryData,
          $$RequestHistoryTableFilterComposer,
          $$RequestHistoryTableOrderingComposer,
          $$RequestHistoryTableAnnotationComposer,
          $$RequestHistoryTableCreateCompanionBuilder,
          $$RequestHistoryTableUpdateCompanionBuilder,
          (RequestHistoryData, $$RequestHistoryTableReferences),
          RequestHistoryData,
          PrefetchHooks Function({bool requestId})
        > {
  $$RequestHistoryTableTableManager(
    _$AppDatabase db,
    $RequestHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RequestHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RequestHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RequestHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> requestId = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> requestHeadersJson = const Value.absent(),
                Value<String?> requestBody = const Value.absent(),
                Value<int?> statusCode = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<int> responseSize = const Value.absent(),
                Value<String?> responseBody = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<DateTime> executedAt = const Value.absent(),
              }) => RequestHistoryCompanion(
                id: id,
                requestId: requestId,
                method: method,
                url: url,
                requestHeadersJson: requestHeadersJson,
                requestBody: requestBody,
                statusCode: statusCode,
                durationMs: durationMs,
                responseSize: responseSize,
                responseBody: responseBody,
                errorMessage: errorMessage,
                executedAt: executedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> requestId = const Value.absent(),
                required String method,
                required String url,
                Value<String> requestHeadersJson = const Value.absent(),
                Value<String?> requestBody = const Value.absent(),
                Value<int?> statusCode = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<int> responseSize = const Value.absent(),
                Value<String?> responseBody = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<DateTime> executedAt = const Value.absent(),
              }) => RequestHistoryCompanion.insert(
                id: id,
                requestId: requestId,
                method: method,
                url: url,
                requestHeadersJson: requestHeadersJson,
                requestBody: requestBody,
                statusCode: statusCode,
                durationMs: durationMs,
                responseSize: responseSize,
                responseBody: responseBody,
                errorMessage: errorMessage,
                executedAt: executedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RequestHistoryTable, RequestHistoryData>(table),
                  $$RequestHistoryTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({requestId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (requestId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.requestId,
                        referencedTable: $$RequestHistoryTableReferences
                            ._requestIdTable(db),
                        referencedColumn: $$RequestHistoryTableReferences
                            ._requestIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RequestHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RequestHistoryTable,
      RequestHistoryData,
      $$RequestHistoryTableFilterComposer,
      $$RequestHistoryTableOrderingComposer,
      $$RequestHistoryTableAnnotationComposer,
      $$RequestHistoryTableCreateCompanionBuilder,
      $$RequestHistoryTableUpdateCompanionBuilder,
      (RequestHistoryData, $$RequestHistoryTableReferences),
      RequestHistoryData,
      PrefetchHooks Function({bool requestId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CollectionsTableTableManager get collections =>
      $$CollectionsTableTableManager(_db, _db.collections);
  $$ApiRequestsTableTableManager get apiRequests =>
      $$ApiRequestsTableTableManager(_db, _db.apiRequests);
  $$RequestHeadersTableTableManager get requestHeaders =>
      $$RequestHeadersTableTableManager(_db, _db.requestHeaders);
  $$RequestParamsTableTableManager get requestParams =>
      $$RequestParamsTableTableManager(_db, _db.requestParams);
  $$EnvironmentsTableTableManager get environments =>
      $$EnvironmentsTableTableManager(_db, _db.environments);
  $$EnvironmentVariablesTableTableManager get environmentVariables =>
      $$EnvironmentVariablesTableTableManager(_db, _db.environmentVariables);
  $$RequestHistoryTableTableManager get requestHistory =>
      $$RequestHistoryTableTableManager(_db, _db.requestHistory);
}
