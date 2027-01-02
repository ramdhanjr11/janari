# Security and privacy

These rules follow the areas of [OWASP MASVS](https://mas.owasp.org/MASVS/). To report a vulnerability, see [SECURITY.md](../../SECURITY.md).

## Core promises

- Voice is processed on the phone and is never uploaded.
- No account is needed, and there are no ads or advertising trackers.
- Worship records belong to the user. They are never sold or shared.

A change that breaks one of these promises is rejected, even if it is useful.

## Secrets

- The app holds no secrets. [Dart defines](environments.md#dart-defines-are-not-secret) can be read by anyone who has the APK.
- Never commit keystores, `key.properties`, service accounts, tokens, or filled-in `config/*.json` files.
- Restrict every client API key to the app ID, the signing certificate, and the APIs it needs.
- If a secret reaches Git, revoke it first. Deleting the commit is not enough.

## Data on the phone

| Data | Sensitivity | Rule |
|---|---|---|
| Qada reasons, including menstruation and illness | Sensitive health data | Stay on the phone, encrypted at rest, never in logs or notification text |
| Voice recordings | Sensitive | Kept in memory only, deleted after checking; saving needs a separate opt-in |
| Location | Personal | Approximate only; choosing a city by hand always works |
| Tadarus and memorization progress | Personal | Stay on the phone |

- Keep encryption keys in Android Keystore or iOS Keychain. Do not write your own cryptography.
- Exclude sensitive data from automatic cloud backup. The database is also left out of transfers to a new phone, because its key never leaves the old one.
- People can delete all of their data from inside the app.

## Permissions

- Ask only when a feature needs it, after explaining why. The rest of the app keeps working if permission is denied.
- Allowed: microphone, approximate location, notifications, and exact alarms if reminders need them. Any other permission needs its own approved issue.
- The microphone runs only while the recording indicator is visible, and never in the background.

## Network

- HTTPS only. Cleartext traffic is disabled on both platforms, and certificate checks are never bypassed.
- Downloaded audio and models are checked against a known SHA-256 checksum before use.
- Treat every response, file, and deep link as untrusted input and validate it.

## Quran integrity

- The bundled text has a recorded source, version, license, and checksum. A test fails if one byte changes.
- An app that cannot verify the text shows an error instead of unverified verses.

## Code and dependencies

- Add packages only as described in [dependencies](code-guidelines.md#dependencies). Run `flutter pub outdated` before every release and check known advisories.
- No `print`, and no personal data in logs. Production logs only warnings and errors.
- Debug menus and test data must not exist in production builds.
- Do not run code that is downloaded at runtime.

## Release

- Build releases with `--obfuscate` and store the symbols privately. Obfuscation is an extra hurdle, not protection.
- Only the maintainer holds the production signing key. It has an offline backup and is never sent through chat or email.
- The Play Store data safety form and App Store privacy details match what the app really does.

## Repository

- Accounts with write access use two-factor authentication.
- Changes reach `development` and `main` only through reviewed pull requests.
- Code from forks is read before it is run, because checks run on your own computer.

## Checklist for every pull request

- [ ] No secrets, personal data, or filled-in configuration
- [ ] No new permission, network call, or package without a reason
- [ ] Sensitive data is encrypted, not logged, and can be deleted
- [ ] Input from outside the app is validated
- [ ] The core promises still hold
