import 'package:flutter_test/flutter_test.dart';
import 'package:janari/config/app_config.dart';
import 'package:janari/config/app_logging.dart';
import 'package:logging/logging.dart';

void main() {
  tearDown(() {
    Logger.root.clearListeners();
    Logger.root.level = Level.INFO;
  });

  test('production never logs below warnings', () {
    for (final level in LogLevel.values) {
      final result = logLevelFor(
        AppConfig(environment: AppEnvironment.production, logLevel: level),
      );
      expect(result, greaterThanOrEqualTo(Level.WARNING));
    }
  });

  test('production writes warnings without the content of the error', () {
    final lines = <String>[];
    configureLogging(
      const AppConfig(
        environment: AppEnvironment.production,
        logLevel: LogLevel.debug,
      ),
      write: lines.add,
    );

    Logger('Storage')
      ..info('opened')
      ..warning('could not save', const FormatException('secret'));

    expect(lines, ['WARNING Storage: could not save (FormatException)']);
  });

  test('sit follows the configured level', () {
    final lines = <String>[];
    configureLogging(
      const AppConfig(
        environment: AppEnvironment.sit,
        logLevel: LogLevel.debug,
      ),
      write: lines.add,
    );

    Logger('Storage').fine('opened');

    expect(lines, ['FINE Storage: opened']);
  });
}
