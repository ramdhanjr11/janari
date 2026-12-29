# Arsitektur

Janari mengikuti [panduan arsitektur resmi Flutter](https://docs.flutter.dev/app-architecture): MVVM dengan lapisan UI, lapisan data, dan lapisan domain yang ditambahkan hanya jika diperlukan.

## Lapisan

| Komponen | Tanggung jawab | Boleh memakai | Dilarang |
|---|---|---|---|
| View | Menampilkan state dan mengirim aksi pengguna | View model miliknya | Berisi logika bisnis atau memanggil repository |
| View model | Mengubah data aplikasi menjadi state UI dan menyediakan command | Repository, use case | Mengimpor widget atau memakai `BuildContext` |
| Use case (opsional) | Menggabungkan beberapa repository atau logika yang dipakai banyak view model | Repository | Menyimpan state UI |
| Repository | Satu sumber kebenaran untuk satu jenis data: cache, coba ulang, pemetaan ke model domain | Service | Mengenal repository lain |
| Service | Membungkus satu sumber data, misalnya database, API platform, atau model suara | Sumber datanya | Menyimpan state |

Data mengalir satu arah: service → repository → view model → view. Aksi pengguna kembali lewat command.

## Struktur folder

UI dikelompokkan per fitur, data dikelompokkan per jenis, seperti pada [studi kasus resmi](https://docs.flutter.dev/app-architecture/case-study).

```text
lib/
  main.dart                 satu pintu masuk untuk semua environment
  config/                   AppConfig dan pengaturan dependency
  routing/                  rute go_router
  l10n/                     teks bahasa Indonesia dan Inggris
  utils/                    Result, Command
  domain/
    models/                 model yang tidak bisa diubah (immutable)
    use_cases/              hanya jika diperlukan
  data/
    repositories/<nama>/    kelas abstrak dan implementasinya
    services/               satu kelas per sumber data
    models/                 model penyimpanan atau API
  ui/
    core/
      themes/               palet waktu salat dan huruf
      ui/                   widget bersama
    <fitur>/
      view_models/          <fitur>_view_model.dart
      widgets/              <fitur>_screen.dart
        material/           tampilan Android
        cupertino/          tampilan iOS
test/                       mengikuti susunan lib/
testing/                    fake dan contoh model
```

## Satu fitur, dua platform

Android memakai Material 3 dan iOS memakai Cupertino. Keduanya berbagi satu view model, jadi sebuah aturan cukup ditulis dan diuji sekali.

- `<fitur>_screen.dart` menerima view model dan memilih tampilan sesuai platform. Hanya di sini sebuah fitur boleh memeriksa platform.
- Tampilan per platform hanya berisi tata letak. Jika keduanya perlu perhitungan yang sama, tempatnya di view model.
- Jangan memaksakan satu tata letak untuk dua platform. Masing-masing mengikuti bagiannya di [aturan desain](design-guidelines.md).

## Package

| Kebutuhan | Package | Status |
|---|---|---|
| Dependency injection | `provider` | Disarankan panduan Flutter |
| Navigasi | `go_router` | Disarankan panduan Flutter |
| Model immutable | `freezed` | Disarankan panduan Flutter |
| State | `ChangeNotifier` dan `Listenable` | Bagian dari Flutter SDK |
| Lint | `flutter_lints` | Disarankan panduan Flutter |
| Widget Material 3 dan Cupertino | `material_ui`, `cupertino_ui` | Usulan, dipastikan saat membuat kerangka |
| Menu dan kontrol asli iOS 26 | `adaptive_platform_ui` | Usulan, uji dulu di iPhone asli |
| Database lokal | `drift` | Usulan, dipastikan di issue penyimpanan |

Menambah package lain harus disertai alasan di pull request. Lihat [dependency](code-guidelines.md#dependency).

## Result dan command

Repository dan service mengembalikan `Result`, bukan melempar exception antar-lapisan. View model menyediakan aksi pengguna sebagai command, yang mencegah ketukan ganda serta melaporkan status berjalan dan gagal. Kedua pola ini berasal dari [pola desain resmi](https://docs.flutter.dev/app-architecture/design-patterns).

```dart
class QadaViewModel extends ChangeNotifier {
  QadaViewModel({required QadaRepository qadaRepository})
      : _qadaRepository = qadaRepository {
    load = Command0(_load)..execute();
  }

  final QadaRepository _qadaRepository;
  late final Command0<void> load;

  QadaSummary? _summary;
  QadaSummary? get summary => _summary;

  Future<Result<void>> _load() async {
    final result = await _qadaRepository.getSummary();
    if (result case Ok(:final value)) _summary = value;
    notifyListeners();
    return result;
  }
}
```

## Utamakan offline

Semua fitur inti berjalan tanpa internet dan tanpa akun. Database di HP adalah sumber kebenaran. Suara diproses di HP dan tidak pernah diunggah.
