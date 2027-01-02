import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keeps the database key in Android Keystore or iOS Keychain.
class EncryptionKeyService {
  const EncryptionKeyService({
    this._storage = const FlutterSecureStorage(
      // Never leaves this phone, not even in an encrypted backup.
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock_this_device,
      ),
    ),
  });

  static const _name = 'database_key';

  final FlutterSecureStorage _storage;

  Future<String?> read() => _storage.read(key: _name);

  /// Replaces the key. Data written with the old one can no longer be read.
  Future<String> create() async {
    final random = Random.secure();
    final key = [
      for (var i = 0; i < 32; i++)
        random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
    await _storage.write(key: _name, value: key);
    return key;
  }
}
