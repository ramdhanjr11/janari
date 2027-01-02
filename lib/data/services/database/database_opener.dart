import 'dart:io';

import 'package:flutter/services.dart';
import 'package:janari/data/services/database/app_database.dart';
import 'package:janari/data/services/database/encrypted_database.dart';
import 'package:janari/data/services/encryption_key_service.dart';
import 'package:janari/utils/result.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/common.dart';

/// The saved data exists, but this phone can no longer read it.
class UnreadableDataException implements Exception {
  const UnreadableDataException();
}

/// Opens the app database, and creates it the first time.
class DatabaseOpener {
  DatabaseOpener({
    this._keys = const EncryptionKeyService(),
    this._findDirectory = getApplicationSupportDirectory,
  });

  final EncryptionKeyService _keys;
  final Future<Directory> Function() _findDirectory;

  Future<Result<AppDatabase>> open() async {
    AppDatabase? database;
    try {
      final file = await _file();
      var key = await _keys.read();
      if (key == null) {
        // A new key cannot open old data, so never replace it silently.
        if (file.existsSync()) {
          return const Result.error(UnreadableDataException());
        }
        key = await _keys.create();
      }
      database = AppDatabase(openEncrypted(file, key));
      // Opens now, so that a wrong key fails here and not in a feature.
      await database.customSelect('SELECT 1').get();
      return Result.ok(database);
    } on PlatformException catch (error) {
      return Result.error(error);
    } on FileSystemException catch (error) {
      return Result.error(error);
    } on Exception catch (error) {
      await database?.close();
      return Result.error(
        _isWrongKey(error) ? const UnreadableDataException() : error,
      );
    }
  }

  /// Deletes data that cannot be read anymore, so that the app can start over.
  Future<Result<void>> discard() async {
    try {
      final file = await _file();
      for (final suffix in ['', '-wal', '-shm', '-journal']) {
        final part = File('${file.path}$suffix');
        if (part.existsSync()) part.deleteSync();
      }
      return const Result.ok(null);
    } on FileSystemException catch (error) {
      return Result.error(error);
    }
  }

  /// `AppDelegate.swift` keeps this folder out of iOS backups, and
  /// `data_extraction_rules.xml` does the same on Android.
  Future<File> _file() async {
    final parent = await _findDirectory();
    final directory = Directory(path.join(parent.path, 'private'));
    await directory.create(recursive: true);
    return File(path.join(directory.path, 'janari.db'));
  }

  // The database runs in another isolate, which sends errors as text.
  bool _isWrongKey(Exception error) =>
      error is SqliteException && error.resultCode == 26 ||
      error.toString().contains('file is not a database');
}
