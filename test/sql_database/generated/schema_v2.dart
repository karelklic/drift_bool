// dart format width=80
// GENERATED CODE, DO NOT EDIT BY HAND.
// ignore_for_file: type=lint
import 'package:drift/drift.dart';

class UserTable extends Table with TableInfo<UserTable, UserTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  UserTable(this.attachedDatabase, [this._alias]);
  late final GeneratedColumn<int> isFirstLogin = GeneratedColumn<int>(
    'is_first_login',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints:
        'NOT NULL DEFAULT TRUE CHECK (is_first_login IN (0, 1))',
    defaultValue: const CustomExpression('TRUE'),
  );
  late final GeneratedColumn<int> isFirstUser = GeneratedColumn<int>(
    'is_first_user',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints:
        'NOT NULL DEFAULT FALSE CHECK (is_first_user IN (0, 1))',
    defaultValue: const CustomExpression('FALSE'),
  );
  @override
  List<GeneratedColumn> get $columns => [isFirstLogin, isFirstUser];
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
        DriftSqlType.int,
        data['${effectivePrefix}is_first_login'],
      )!,
      isFirstUser: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_first_user'],
      )!,
    );
  }

  @override
  UserTable createAlias(String alias) {
    return UserTable(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class UserTableData extends DataClass implements Insertable<UserTableData> {
  final int isFirstLogin;
  final int isFirstUser;
  const UserTableData({required this.isFirstLogin, required this.isFirstUser});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['is_first_login'] = Variable<int>(isFirstLogin);
    map['is_first_user'] = Variable<int>(isFirstUser);
    return map;
  }

  UserTableCompanion toCompanion(bool nullToAbsent) {
    return UserTableCompanion(
      isFirstLogin: Value(isFirstLogin),
      isFirstUser: Value(isFirstUser),
    );
  }

  factory UserTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserTableData(
      isFirstLogin: serializer.fromJson<int>(json['isFirstLogin']),
      isFirstUser: serializer.fromJson<int>(json['isFirstUser']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isFirstLogin': serializer.toJson<int>(isFirstLogin),
      'isFirstUser': serializer.toJson<int>(isFirstUser),
    };
  }

  UserTableData copyWith({int? isFirstLogin, int? isFirstUser}) =>
      UserTableData(
        isFirstLogin: isFirstLogin ?? this.isFirstLogin,
        isFirstUser: isFirstUser ?? this.isFirstUser,
      );
  UserTableData copyWithCompanion(UserTableCompanion data) {
    return UserTableData(
      isFirstLogin: data.isFirstLogin.present
          ? data.isFirstLogin.value
          : this.isFirstLogin,
      isFirstUser: data.isFirstUser.present
          ? data.isFirstUser.value
          : this.isFirstUser,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserTableData(')
          ..write('isFirstLogin: $isFirstLogin, ')
          ..write('isFirstUser: $isFirstUser')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(isFirstLogin, isFirstUser);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserTableData &&
          other.isFirstLogin == this.isFirstLogin &&
          other.isFirstUser == this.isFirstUser);
}

class UserTableCompanion extends UpdateCompanion<UserTableData> {
  final Value<int> isFirstLogin;
  final Value<int> isFirstUser;
  final Value<int> rowid;
  const UserTableCompanion({
    this.isFirstLogin = const Value.absent(),
    this.isFirstUser = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserTableCompanion.insert({
    this.isFirstLogin = const Value.absent(),
    this.isFirstUser = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<UserTableData> custom({
    Expression<int>? isFirstLogin,
    Expression<int>? isFirstUser,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (isFirstLogin != null) 'is_first_login': isFirstLogin,
      if (isFirstUser != null) 'is_first_user': isFirstUser,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserTableCompanion copyWith({
    Value<int>? isFirstLogin,
    Value<int>? isFirstUser,
    Value<int>? rowid,
  }) {
    return UserTableCompanion(
      isFirstLogin: isFirstLogin ?? this.isFirstLogin,
      isFirstUser: isFirstUser ?? this.isFirstUser,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isFirstLogin.present) {
      map['is_first_login'] = Variable<int>(isFirstLogin.value);
    }
    if (isFirstUser.present) {
      map['is_first_user'] = Variable<int>(isFirstUser.value);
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
          ..write('isFirstUser: $isFirstUser, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class DatabaseAtV2 extends GeneratedDatabase {
  DatabaseAtV2(QueryExecutor e) : super(e);
  late final UserTable userTable = UserTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [userTable];
  @override
  int get schemaVersion => 2;
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}
