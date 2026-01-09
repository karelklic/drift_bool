import 'package:drift/drift.dart';

/// Table for storing [User] entities.
//
// This class is used by the Drift builder to generate SQL code. It is not used
// at runtime in the application code.
// coverage:ignore-file
class UserTable extends Table {
  BoolColumn get isFirstLogin =>
      boolean().withDefault(const Constant<bool>(true))();
  BoolColumn get isFirstUser =>
      boolean().withDefault(const Constant<bool>(false))();
}
