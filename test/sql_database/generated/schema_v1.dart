// dart format width=80
// GENERATED CODE, DO NOT EDIT BY HAND.
// ignore_for_file: type=lint
import 'package:drift/drift.dart';

class UserTable extends Table with TableInfo<UserTable, UserTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  UserTable(this.attachedDatabase, [this._alias]);
  late final GeneratedColumn<bool> isFirstLogin = GeneratedColumn<bool>(
    'is_first_login',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintsDependsOnDialect({
      SqlDialect.sqlite: 'CHECK ("is_first_login" IN (0, 1))',
      SqlDialect.postgres: '',
    }),
    defaultValue: const CustomExpression('1'),
  );
  @override
  List<GeneratedColumn> get $columns => [isFirstLogin];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_table';
  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  UserTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserTableData(
      isFirstLogin: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_first_login'],
      )!,
    );
  }

  @override
  UserTable createAlias(String alias) {
    return UserTable(attachedDatabase, alias);
  }
}

class UserTableData extends DataClass implements Insertable<UserTableData> {
  final bool isFirstLogin;
  const UserTableData({required this.isFirstLogin});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['is_first_login'] = Variable<bool>(isFirstLogin);
    return map;
  }

  UserTableCompanion toCompanion(bool nullToAbsent) {
    return UserTableCompanion(isFirstLogin: Value(isFirstLogin));
  }

  factory UserTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserTableData(
      isFirstLogin: serializer.fromJson<bool>(json['isFirstLogin']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isFirstLogin': serializer.toJson<bool>(isFirstLogin),
    };
  }

  UserTableData copyWith({bool? isFirstLogin}) =>
      UserTableData(isFirstLogin: isFirstLogin ?? this.isFirstLogin);
  UserTableData copyWithCompanion(UserTableCompanion data) {
    return UserTableData(
      isFirstLogin: data.isFirstLogin.present
          ? data.isFirstLogin.value
          : this.isFirstLogin,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserTableData(')
          ..write('isFirstLogin: $isFirstLogin')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => isFirstLogin.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserTableData && other.isFirstLogin == this.isFirstLogin);
}

class UserTableCompanion extends UpdateCompanion<UserTableData> {
  final Value<bool> isFirstLogin;
  final Value<int> rowid;
  const UserTableCompanion({
    this.isFirstLogin = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserTableCompanion.insert({
    this.isFirstLogin = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<UserTableData> custom({
    Expression<bool>? isFirstLogin,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (isFirstLogin != null) 'is_first_login': isFirstLogin,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserTableCompanion copyWith({Value<bool>? isFirstLogin, Value<int>? rowid}) {
    return UserTableCompanion(
      isFirstLogin: isFirstLogin ?? this.isFirstLogin,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isFirstLogin.present) {
      map['is_first_login'] = Variable<bool>(isFirstLogin.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserTableCompanion(')
          ..write('isFirstLogin: $isFirstLogin, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class DatabaseAtV1 extends GeneratedDatabase {
  DatabaseAtV1(QueryExecutor e) : super(e);
  late final UserTable userTable = UserTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [userTable];
  @override
  int get schemaVersion => 1;
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}
