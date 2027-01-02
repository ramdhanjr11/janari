import 'package:flutter/foundation.dart';
import 'package:janari/config/app_config.dart';
import 'package:logging/logging.dart';

/// Writes app logs to the console from the configured level up.
///
/// Production never goes below warnings, whatever the configuration says.
/// Errors are written by type, because their text can hold personal data.
void configureLogging(AppConfig config, {void Function(String)? write}) {
  final output = write ?? debugPrint;
  Logger.root.level = logLevelFor(config);
  Logger.root.onRecord.listen((record) {
    final error = record.error == null ? '' : ' (${record.error.runtimeType})';
    output(
      '${record.level.name} ${record.loggerName}: ${record.message}$error',
    );
  });
}

@visibleForTesting
Level logLevelFor(AppConfig config) {
  final level = switch (config.logLevel) {
    LogLevel.debug => Level.ALL,
    LogLevel.info => Level.INFO,
    LogLevel.warning => Level.WARNING,
    LogLevel.error => Level.SEVERE,
  };
  final isTooDetailed =
      config.environment == AppEnvironment.production && level < Level.WARNING;
  return isTooDetailed ? Level.WARNING : level;
}
