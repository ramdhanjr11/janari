# Environments

Janari has two environments. Both are built from the same code; only the flavor and the configuration file differ.

| | SIT | Production |
|---|---|---|
| Purpose | Testing by the team and invited testers | Public release |
| Branch | `development` | `main` |
| Flavor | `sit` | `production` |
| App ID | `id.co.janari.sit` | `id.co.janari` |
| App name | Janari SIT | Janari |
| Configuration | `config/sit.json` | `config/production.json` |
| Distribution | Firebase App Distribution | Play Store, later App Store |

Different app IDs let both versions live on one phone without sharing data.

## Set up your configuration

```sh
cp config/sit.example.json config/sit.json
cp config/production.example.json config/production.json
```

Fill in the values. Git ignores both files; only the `*.example.json` files are committed. When you add a key, add it to both examples and to the table below.

| Key | Meaning |
|---|---|
| `APP_ENV` | `sit` or `production`; must match the flavor |
| `LOG_LEVEL` | `debug`, `info`, `warning`, or `error` |
| `FIREBASE_*` | Firebase client settings. Leave empty until a Firebase SDK is added |

## Run and build

```sh
fvm flutter run --flavor sit --dart-define-from-file=config/sit.json
fvm flutter build apk --release --flavor sit --dart-define-from-file=config/sit.json
fvm flutter build appbundle --release --flavor production --dart-define-from-file=config/production.json --obfuscate --split-debug-info=symbols/android
```

Flavors are set up as described in the official [Flutter guide](https://docs.flutter.dev/deployment/flavors).

## Read the values in code

`AppConfig` in `lib/config/` is the only place that reads `String.fromEnvironment`. Everything else receives `AppConfig` through dependency injection. The app stops at startup if a value is missing or the environment does not match the flavor.

```dart
class AppConfig {
  const AppConfig({required this.environment});

  factory AppConfig.fromEnvironment() {
    const name = String.fromEnvironment('APP_ENV');
    if (name != appFlavor) {
      throw StateError('APP_ENV "$name" does not match flavor "$appFlavor"');
    }
    return AppConfig(environment: AppEnvironment.values.byName(name));
  }

  final AppEnvironment environment;
}
```

## Dart defines are not secret

Values passed with `--dart-define` are compiled into the app. Anyone who has the APK can extract them, even when the code is obfuscated.

| Value | Where it belongs |
|---|---|
| Environment name, log level, Firebase client settings | Dart define |
| Upload keystore and its passwords | `key.properties` and the keystore on the release computer, with a backup in a password manager |
| Firebase service account, private API keys, server passwords | Never in the app or the repository |

If a feature needs a real secret, it needs a server that holds it. See [security](security.md#secrets).

## Firebase App Distribution

Not set up yet. SIT builds are uploaded from a local computer, because this project has no CI:

1. Create a Firebase project for SIT and register the Android app with the SIT app ID.
2. Install the [Firebase CLI](https://firebase.google.com/docs/cli) and sign in with `firebase login`.
3. Create a tester group, for example `sit-testers`.
4. Run `sh tool/check.sh`, then build the SIT APK as shown above.
5. Upload it:

```sh
firebase appdistribution:distribute build/app/outputs/flutter-apk/app-sit-release.apk --app <firebase app id> --groups sit-testers --release-notes "What changed"
```

App Distribution does not need a Firebase SDK inside the app, so the `FIREBASE_*` keys can stay empty for this step.
