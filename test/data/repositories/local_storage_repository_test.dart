import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:janari/data/repositories/storage/local_storage_repository.dart';
import 'package:janari/data/services/database/app_database.dart';
import 'package:janari/utils/result.dart';

void main() {
  test('deletes every record', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    await database
        .into(database.settingEntries)
        .insert(SettingEntriesCompanion.insert(key: 'city', value: 'bandung'));

    final result = await LocalStorageRepository(database).deleteAll();

    expect(result, const Result<void>.ok(null));
    for (final table in database.allTables) {
      expect(await database.select(table).get(), isEmpty);
    }
  });

  test('reports a failure', () async {
    final database = AppDatabase(NativeDatabase.memory());
    await database.customStatement('DROP TABLE setting_entries');
    addTearDown(database.close);

    final result = await LocalStorageRepository(database).deleteAll();

    expect(result, isA<Error<void>>());
  });
}
