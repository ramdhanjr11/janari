import 'package:drift/drift.dart';
import 'package:janari/data/services/database/setting_entries.dart';

part 'app_database.g.dart';

/// The encrypted database that holds every record of the user.
@DriftDatabase(tables: [SettingEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    beforeOpen: (details) => customStatement('PRAGMA foreign_keys = ON'),
  );

  /// Deletes every record, and the traces left in the file.
  Future<void> deleteAll() async {
    await transaction(() async {
      for (final table in allTables) {
        await delete(table).go();
      }
    });
    await customStatement('VACUUM');
  }
}
