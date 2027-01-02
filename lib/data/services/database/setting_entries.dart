import 'package:drift/drift.dart';

/// Small values that do not need a table of their own.
@DataClassName('SettingEntry')
class SettingEntries extends Table {
  TextColumn get key => text()();

  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}
