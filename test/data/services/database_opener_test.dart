import 'dart:convert';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:janari/data/services/database/app_database.dart';
import 'package:janari/data/services/database/database_opener.dart';
import 'package:janari/data/services/database/encrypted_database.dart';
import 'package:janari/utils/result.dart';

void main() {
  late Directory directory;
  late DatabaseOpener opener;

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    directory = Directory.systemTemp.createTempSync('janari_test');
    opener = DatabaseOpener(findDirectory: () async => directory);
  });
  tearDown(() => directory.deleteSync(recursive: true));

  File file() => File('${directory.path}/private/janari.db');

  Future<AppDatabase> open() async => switch (await opener.open()) {
    Ok(:final value) => value,
    Error(:final error) => fail('$error'),
  };

  Future<void> save(AppDatabase database, String value) => database
      .into(database.settingEntries)
      .insert(SettingEntriesCompanion.insert(key: 'test', value: value));

  test('keeps records after the app is closed', () async {
    final first = await open();
    await save(first, 'bandung');
    await first.close();

    final second = await open();
    final entries = await second.select(second.settingEntries).get();
    await second.close();

    expect(entries.single.value, 'bandung');
  });

  test('never writes readable text to the file', () async {
    final database = await open();
    await save(database, 'alasan-rahasia');
    await database.close();

    final content = latin1.decode(file().readAsBytesSync());

    expect(content, isNot(contains('alasan-rahasia')));
    expect(content, isNot(startsWith('SQLite format 3')));
  });

  test('reports unreadable data when the key is lost, and keeps it', () async {
    await (await open()).close();
    final before = file().readAsBytesSync();
    FlutterSecureStorage.setMockInitialValues({});

    final result = await opener.open();

    expect(result, isA<Error<AppDatabase>>());
    expect((result as Error).error, isA<UnreadableDataException>());
    expect(file().readAsBytesSync(), before);
  });

  test('reports unreadable data when the key is wrong', () async {
    await (await open()).close();
    FlutterSecureStorage.setMockInitialValues({'database_key': 'a' * 64});

    final result = await opener.open();

    expect((result as Error).error, isA<UnreadableDataException>());
  });

  test('starts over after unreadable data is discarded', () async {
    await (await open()).close();
    FlutterSecureStorage.setMockInitialValues({});

    expect(await opener.discard(), const Result<void>.ok(null));
    final database = await open();

    expect(await database.select(database.settingEntries).get(), isEmpty);
    await database.close();
  });

  test('refuses a key that is not hexadecimal', () {
    expect(() => openEncrypted(file(), "' OR 1"), throwsArgumentError);
  });
}
