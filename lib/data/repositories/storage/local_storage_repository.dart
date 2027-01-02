import 'package:janari/data/repositories/storage/storage_repository.dart';
import 'package:janari/data/services/database/app_database.dart';
import 'package:janari/utils/result.dart';

/// [StorageRepository] for the encrypted database on the phone.
class LocalStorageRepository implements StorageRepository {
  const LocalStorageRepository(this._database);

  final AppDatabase _database;

  @override
  Future<Result<void>> deleteAll() async {
    try {
      await _database.deleteAll();
      return const Result.ok(null);
    } on Exception catch (error) {
      return Result.error(error);
    }
  }
}
