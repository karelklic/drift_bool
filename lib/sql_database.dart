// Copyright (c) Managry s.r.o. All rights reserved.
// Use of this source code is governed by copyright notice that can be found in
// the README.md file.

import 'package:drift/drift.dart';

import 'sql_database.steps.dart';
import 'user_table.dart';

part 'sql_database.drift.dart';

@DriftDatabase(tables: <Type>[UserTable])
class SqlDatabase extends _$SqlDatabase {
  // After generating code, this class needs to define a `schemaVersion` getter
  // and a constructor telling drift where the database should be stored.
  // These are described in the getting started guide: https://drift.simonbinder.eu/getting-started/#open
  SqlDatabase(super.e);

  @override
  int get schemaVersion => 2;

  /// Migration object that defines how the database schema should be updated
  /// and checked.
  ///
  /// https://drift.simonbinder.eu/docs/migrations/
  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onUpgrade: stepByStep(
        from1To2: (Migrator m, Schema2 schema) async {
          await m.addColumn(schema.userTable, schema.userTable.isFirstUser);
        },
      ),
    );
  }
}
