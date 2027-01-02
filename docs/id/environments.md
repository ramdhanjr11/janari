# Environment

Janari punya dua environment. Keduanya dibuat dari kode yang sama; yang berbeda hanya flavor dan berkas konfigurasinya.

| | SIT | Production |
|---|---|---|
| Tujuan | Pengujian oleh tim dan penguji undangan | Rilis untuk umum |
| Branch | `development` | `main` |
| Flavor | `sit` | `production` |
| App ID | `id.co.janari.sit` | `id.co.janari` |
| Nama aplikasi | Janari SIT | Janari |
| Konfigurasi | `config/sit.json` | `config/production.json` |
| Distribusi | Firebase App Distribution | Play Store, lalu App Store |

App ID yang berbeda membuat kedua versi bisa terpasang di satu HP tanpa berbagi data.

## Menyiapkan konfigurasi

```sh
cp config/sit.example.json config/sit.json
cp config/production.example.json config/production.json
```

Isi nilainya. Kedua berkas ini diabaikan Git; yang di-commit hanya `*.example.json`. Saat menambah kunci baru, tambahkan juga di kedua contoh dan di tabel berikut.

| Kunci | Arti |
|---|---|
| `APP_ENV` | `sit` atau `production`; harus sama dengan flavor |
| `LOG_LEVEL` | `debug`, `info`, `warning`, atau `error` |
| `FIREBASE_*` | Pengaturan client Firebase. Kosongkan sampai Firebase SDK dipasang |

## Menjalankan dan membuat build

```sh
fvm flutter run --flavor sit --dart-define-from-file=config/sit.json
fvm flutter build apk --release --flavor sit --dart-define-from-file=config/sit.json
fvm flutter build appbundle --release --flavor production --dart-define-from-file=config/production.json --obfuscate --split-debug-info=symbols/android
```

Flavor diatur sesuai [panduan resmi Flutter](https://docs.flutter.dev/deployment/flavors).

## Membaca nilainya di kode

`AppConfig` di `lib/config/` adalah satu-satunya tempat yang membaca `String.fromEnvironment`. Bagian lain menerima `AppConfig` lewat dependency injection. Aplikasi berhenti saat dibuka jika ada nilai yang kurang atau environment tidak sama dengan flavor.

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

## Dart define bukan tempat rahasia

Nilai dari `--dart-define` ikut masuk ke dalam aplikasi. Siapa pun yang punya APK-nya bisa mengambil nilai itu, walaupun kodenya sudah diobfuskasi.

| Nilai | Tempatnya |
|---|---|
| Nama environment, level log, pengaturan client Firebase | Dart define |
| Keystore upload dan kata sandinya | `key.properties` dan keystore di komputer rilis, dengan cadangan di password manager |
| Service account Firebase, API key privat, kata sandi server | Tidak pernah di aplikasi atau repository |

Fitur yang membutuhkan rahasia sungguhan harus memakai server untuk menyimpannya. Lihat [keamanan](security.md#rahasia).

## Firebase App Distribution

Belum dipasang. Build SIT diunggah dari komputer lokal, karena proyek ini tidak memakai CI:

1. Buat proyek Firebase untuk SIT, lalu daftarkan aplikasi Android dengan app ID SIT.
2. Pasang [Firebase CLI](https://firebase.google.com/docs/cli), lalu masuk dengan `firebase login`.
3. Buat grup penguji, misalnya `sit-testers`.
4. Jalankan `sh tool/check.sh`, lalu buat APK SIT seperti di atas.
5. Unggah hasilnya:

```sh
firebase appdistribution:distribute build/app/outputs/flutter-apk/app-sit-release.apk --app <firebase app id> --groups sit-testers --release-notes "Apa yang berubah"
```

App Distribution tidak membutuhkan Firebase SDK di dalam aplikasi, jadi kunci `FIREBASE_*` boleh tetap kosong pada tahap ini.
