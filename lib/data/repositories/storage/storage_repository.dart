import 'package:janari/utils/result.dart';

/// Controls everything the app has saved on the phone.
abstract interface class StorageRepository {
  /// Deletes every record. This cannot be undone.
  Future<Result<void>> deleteAll();
}
