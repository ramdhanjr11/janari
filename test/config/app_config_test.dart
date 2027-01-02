import 'package:flutter_test/flutter_test.dart';
import 'package:janari/config/app_config.dart';

void main() {
  AppConfig parse({
    String environment = 'sit',
    String logLevel = 'debug',
    String? flavor = 'sit',
  }) => AppConfig.parse(
    environment: environment,
    logLevel: logLevel,
    flavor: flavor,
  );

  Matcher failsWith(String message) => throwsA(
    isA<StateError>().having((e) => e.message, 'message', contains(message)),
  );

  group('AppConfig.parse', () {
    test('accepts every environment that matches its flavor', () {
      for (final environment in AppEnvironment.values) {
        final config = parse(
          environment: environment.name,
          flavor: environment.name,
        );

        expect(config.environment, environment);
      }
    });

    test('accepts every log level', () {
      for (final level in LogLevel.values) {
        expect(parse(logLevel: level.name).logLevel, level);
      }
    });

    test('stops when APP_ENV is empty', () {
      expect(() => parse(environment: ''), failsWith('APP_ENV is missing'));
    });

    test('stops when APP_ENV is unknown, even if the flavor is the same', () {
      expect(
        () => parse(environment: 'staging', flavor: 'staging'),
        failsWith('APP_ENV is "staging"'),
      );
    });

    test('stops when APP_ENV does not match the flavor', () {
      expect(
        () => parse(environment: 'production'),
        failsWith('APP_ENV is "production" but the flavor is "sit"'),
      );
    });

    test('stops when the app is built without a flavor', () {
      expect(() => parse(flavor: null), failsWith('Use --flavor sit'));
    });

    test('stops when LOG_LEVEL is empty or unknown', () {
      expect(() => parse(logLevel: ''), failsWith('LOG_LEVEL is missing'));
      expect(
        () => parse(logLevel: 'verbose'),
        failsWith('LOG_LEVEL is "verbose"'),
      );
    });
  });
}
