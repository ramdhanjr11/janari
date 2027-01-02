import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:janari/config/app_config.dart';
import 'package:janari/config/app_logging.dart';
import 'package:janari/config/dependencies.dart';
import 'package:janari/routing/router.dart';
import 'package:janari/utils/app_bloc_observer.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // Stops a misconfigured build before anything is shown.
  final config = AppConfig.fromEnvironment();
  configureLogging(config);
  Bloc.observer = const AppBlocObserver();
  runApp(AppDependencies(config: config, child: const JanariApp()));
}

class JanariApp extends StatefulWidget {
  const JanariApp({super.key});

  @override
  State<JanariApp> createState() => _JanariAppState();
}

class _JanariAppState extends State<JanariApp> {
  final GoRouter _router = createRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(title: 'Janari', routerConfig: _router);
  }
}
