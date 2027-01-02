import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:janari/config/app_config.dart';
import 'package:material_ui/material_ui.dart';

/// Provides the configuration and every repository above the app.
class AppDependencies extends StatelessWidget {
  const AppDependencies({required this.config, required this.child, super.key});

  final AppConfig config;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [RepositoryProvider.value(value: config)],
      child: child,
    );
  }
}
