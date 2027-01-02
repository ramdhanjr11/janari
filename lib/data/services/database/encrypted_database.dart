import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:sqlite3/common.dart';

/// Opens [file] with [key], which must be hexadecimal.
///
/// Throws when the key is wrong or the SQLite library cannot encrypt.
QueryExecutor openEncrypted(File file, String key) {
  if (!RegExp(r'^[0-9a-f]{64}$').hasMatch(key)) {
    throw ArgumentError('The key must be 64 hexadecimal digits');
  }
  return NativeDatabase.createInBackground(
    file,
    setup: (database) => _unlock(database, key),
  );
}

void _unlock(CommonDatabase database, String key) {
  // A plain SQLite ignores the key and would write readable data.
  if (database.select('PRAGMA cipher').isEmpty) {
    throw StateError('This SQLite library does not support encryption');
  }
  database
    ..execute("PRAGMA key = '$key'")
    // Reading once proves that the key is right.
    ..execute('SELECT count(*) FROM sqlite_master')
    ..execute('PRAGMA secure_delete = ON');
}
