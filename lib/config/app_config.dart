import 'package:flutter/services.dart' show appFlavor;

enum AppEnvironment { sit, production }

enum LogLevel { debug, info, warning, error }

/// Settings compiled into the app from `config/*.json`.
///
/// This is the only place that reads dart defines. They can be extracted from
/// the app, so they must never hold a secret.
class AppConfig {
  const AppConfig({required this.environment, required this.logLevel});

  /// Reads the dart defines, and throws a [StateError] when they are wrong.
  factory AppConfig.fromEnvironment() => AppConfig.parse(
    environment: const String.fromEnvironment('APP_ENV'),
    logLevel: const String.fromEnvironment('LOG_LEVEL'),
    flavor: appFlavor,
  );

  /// Checks raw values, and throws a [StateError] that says how to fix them.
  factory AppConfig.parse({
    required String environment,
    required String logLevel,
    required String? flavor,
  }) {
    final config = AppConfig(
      environment: _parse('APP_ENV', environment, AppEnvironment.values),
      logLevel: _parse('LOG_LEVEL', logLevel, LogLevel.values),
    );
    if (environment != flavor) {
      throw StateError(
        'APP_ENV is "$environment" but the flavor is "${flavor ?? ''}". '
        'Use --flavor $environment, or the config file of the other flavor.',
      );
    }
    return config;
  }

  final AppEnvironment environment;
  final LogLevel logLevel;

  static T _parse<T extends Enum>(String key, String value, List<T> allowed) {
    final match = allowed.asNameMap()[value];
    if (match != null) return match;
    final names = allowed.map((option) => option.name).join(', ');
    final problem = value.isEmpty ? 'is missing' : 'is "$value"';
    throw StateError(
      '$key $problem. Allowed values: $names. '
      'Build with --dart-define-from-file=config/<flavor>.json.',
    );
  }
}
