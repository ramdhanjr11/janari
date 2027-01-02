import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:janari/config/app_config.dart';
import 'package:janari/data/repositories/storage/local_storage_repository.dart';
import 'package:janari/data/repositories/storage/storage_repository.dart';
import 'package:janari/data/services/database/app_database.dart';
import 'package:material_ui/material_ui.dart';

/// Provides the configuration and every repository above the app.
class AppDependencies extends StatelessWidget {
  const AppDependencies({
    required this.config,
    required this.database,
    required this.child,
    super.key,
  });

  final AppConfig config;
  final AppDatabase database;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: config),
        RepositoryProvider<StorageRepository>(
          create: (_) => LocalStorageRepository(database),
        ),
      ],
      child: child,
    );
  }
}
