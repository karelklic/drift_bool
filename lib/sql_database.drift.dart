// dart format width=80
// ignore_for_file: type=lint
part of 'sql_database.dart';

class $UserTableTable extends UserTable
    with TableInfo<$UserTableTable, UserTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _isFirstLoginMeta = const VerificationMeta(
    'isFirstLogin',
  );
  @override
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
    defaultValue: const Constant<bool>(true),
  );
  @override
  List<GeneratedColumn> get $columns => [isFirstLogin];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('is_first_login')) {
      context.handle(
        _isFirstLoginMeta,
        isFirstLogin.isAcceptableOrUnknown(
          data['is_first_login']!,
          _isFirstLoginMeta,
        ),
      );
    }
    return context;
  }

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
  $UserTableTable createAlias(String alias) {
    return $UserTableTable(attachedDatabase, alias);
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

abstract class _$SqlDatabase extends GeneratedDatabase {
  _$SqlDatabase(QueryExecutor e) : super(e);
  $SqlDatabaseManager get managers => $SqlDatabaseManager(this);
  late final $UserTableTable userTable = $UserTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [userTable];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$UserTableTableCreateCompanionBuilder =
    UserTableCompanion Function({Value<bool> isFirstLogin, Value<int> rowid});
typedef $$UserTableTableUpdateCompanionBuilder =
    UserTableCompanion Function({Value<bool> isFirstLogin, Value<int> rowid});

class $$UserTableTableFilterComposer
    extends Composer<_$SqlDatabase, $UserTableTable> {
  $$UserTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get isFirstLogin => $composableBuilder(
    column: $table.isFirstLogin,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserTableTableOrderingComposer
    extends Composer<_$SqlDatabase, $UserTableTable> {
  $$UserTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get isFirstLogin => $composableBuilder(
    column: $table.isFirstLogin,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserTableTableAnnotationComposer
    extends Composer<_$SqlDatabase, $UserTableTable> {
  $$UserTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get isFirstLogin => $composableBuilder(
    column: $table.isFirstLogin,
    builder: (column) => column,
  );
}

class $$UserTableTableTableManager
    extends
        RootTableManager<
          _$SqlDatabase,
          $UserTableTable,
          UserTableData,
          $$UserTableTableFilterComposer,
          $$UserTableTableOrderingComposer,
          $$UserTableTableAnnotationComposer,
          $$UserTableTableCreateCompanionBuilder,
          $$UserTableTableUpdateCompanionBuilder,
          (
            UserTableData,
            BaseReferences<_$SqlDatabase, $UserTableTable, UserTableData>,
          ),
          UserTableData,
          PrefetchHooks Function()
        > {
  $$UserTableTableTableManager(_$SqlDatabase db, $UserTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<bool> isFirstLogin = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) =>
                  UserTableCompanion(isFirstLogin: isFirstLogin, rowid: rowid),
          createCompanionCallback:
              ({
                Value<bool> isFirstLogin = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserTableCompanion.insert(
                isFirstLogin: isFirstLogin,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserTableTableProcessedTableManager =
    ProcessedTableManager<
      _$SqlDatabase,
      $UserTableTable,
      UserTableData,
      $$UserTableTableFilterComposer,
      $$UserTableTableOrderingComposer,
      $$UserTableTableAnnotationComposer,
      $$UserTableTableCreateCompanionBuilder,
      $$UserTableTableUpdateCompanionBuilder,
      (
        UserTableData,
        BaseReferences<_$SqlDatabase, $UserTableTable, UserTableData>,
      ),
      UserTableData,
      PrefetchHooks Function()
    >;

class $SqlDatabaseManager {
  final _$SqlDatabase _db;
  $SqlDatabaseManager(this._db);
  $$UserTableTableTableManager get userTable =>
      $$UserTableTableTableManager(_db, _db.userTable);
}
