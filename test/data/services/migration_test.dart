import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:janari/data/services/database/app_database.dart';

import '../../generated/schema.dart';

void main() {
  final verifier = SchemaVerifier(GeneratedHelper());

  for (final version in GeneratedHelper.versions) {
    test('opens a database from version $version', () async {
      final connection = await verifier.startAt(version);
      final database = AppDatabase(connection);
      addTearDown(database.close);

      await verifier.migrateAndValidate(database, database.schemaVersion);
    });
  }

  test('the current version is recorded', () async {
    final connection = await verifier.startAt(GeneratedHelper.versions.last);
    final database = AppDatabase(connection);
    addTearDown(database.close);

    expect(GeneratedHelper.versions, contains(database.schemaVersion));
  });
}
