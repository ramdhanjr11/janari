import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:janari/config/app_config.dart';
import 'package:janari/config/app_logging.dart';
import 'package:janari/config/dependencies.dart';
import 'package:janari/data/services/database/database_opener.dart';
import 'package:janari/l10n/l10n.dart';
import 'package:janari/routing/router.dart';
import 'package:janari/ui/core/themes/app_theme.dart';
import 'package:janari/ui/core/themes/prayer_theme.dart';
import 'package:janari/ui/startup/widgets/startup_failure_app.dart';
import 'package:janari/utils/app_bloc_observer.dart';
import 'package:janari/utils/result.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  // Stops a misconfigured build before anything is shown.
  final config = AppConfig.fromEnvironment();
  configureLogging(config);
  Bloc.observer = const AppBlocObserver();
  WidgetsFlutterBinding.ensureInitialized();
  await _start(config, DatabaseOpener());
}

Future<void> _start(AppConfig config, DatabaseOpener opener) async {
  switch (await opener.open()) {
    case Ok(value: final database):
      runApp(
        AppDependencies(
          config: config,
          database: database,
          child: const JanariApp(),
        ),
      );
    case Error(:final error):
      Logger('Startup').severe('Could not open the database', error);
      runApp(
        StartupFailureApp(
          canStartOver: error is UnreadableDataException,
          onRetry: () => _start(config, opener),
          onStartOver: () async {
            await opener.discard();
            await _start(config, opener);
          },
        ),
      );
  }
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
    return MaterialApp.router(
      title: 'Janari',
      // TODO(#12): follow the prayer times instead of the phone.
      theme: buildTheme(PrayerTheme.dzuhur),
      darkTheme: buildTheme(PrayerTheme.isya),
      themeAnimationDuration: themeFade(context),
      routerConfig: _router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
