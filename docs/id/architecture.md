# Arsitektur

Janari mengikuti [panduan arsitektur resmi Flutter](https://docs.flutter.dev/app-architecture): MVVM dengan lapisan UI, lapisan data, dan lapisan domain yang ditambahkan hanya jika diperlukan. State dikelola dengan [Bloc dan Cubit](https://bloclibrary.dev): di proyek ini, cubit atau bloc berperan sebagai view model. Panduan Flutter menyerahkan pilihan state management [kepada setiap tim](https://docs.flutter.dev/app-architecture/recommendations).

## Lapisan

| Komponen | Tanggung jawab | Boleh memakai | Dilarang |
|---|---|---|---|
| View | Menampilkan state dan mengirim aksi pengguna | Cubit atau bloc miliknya | Berisi logika bisnis atau memanggil repository |
| Cubit atau bloc | Mengubah data aplikasi menjadi state UI yang immutable | Repository, use case | Mengimpor Flutter, memakai `BuildContext`, atau mengenal cubit atau bloc lain |
| Use case (opsional) | Menggabungkan beberapa repository atau logika yang dipakai banyak cubit atau bloc | Repository | Menyimpan state UI |
| Repository | Satu sumber kebenaran untuk satu jenis data: cache, coba ulang, pemetaan ke model domain | Service | Mengenal repository lain |
| Service | Membungkus satu sumber data, misalnya database, API platform, atau model suara | Sumber datanya | Menyimpan state |

Data mengalir satu arah: service → repository → cubit atau bloc → view. View membalas dengan memanggil method cubit atau mengirim event ke bloc.

## Struktur folder

UI dikelompokkan per fitur, data dikelompokkan per jenis, seperti pada [studi kasus resmi](https://docs.flutter.dev/app-architecture/case-study).

```text
lib/
  main.dart                 satu pintu masuk untuk semua environment
  config/                   AppConfig dan pengaturan dependency
  routing/                  rute go_router
  l10n/                     teks bahasa Indonesia dan Inggris
  utils/                    Result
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
      cubit/                <fitur>_cubit.dart, <fitur>_state.dart
      bloc/                 pengganti cubit/ jika butuh event
      widgets/              <fitur>_screen.dart
        material/           tampilan Android
        cupertino/          tampilan iOS
test/                       mengikuti susunan lib/
testing/                    fake dan contoh model
```

## Satu fitur, dua platform

Android memakai Material 3 dan iOS memakai Cupertino. Keduanya berbagi satu cubit atau bloc, jadi sebuah aturan cukup ditulis dan diuji sekali.

- `<fitur>_screen.dart` membuat cubit atau bloc dengan `BlocProvider` dan memilih tampilan sesuai platform. Layar itu memakai `AdaptiveView`, satu-satunya tempat yang memeriksa platform.
- Tampilan per platform hanya berisi tata letak. Jika keduanya perlu perhitungan yang sama, tempatnya di cubit atau bloc.
- Jangan memaksakan satu tata letak untuk dua platform. Masing-masing mengikuti bagiannya di [aturan desain](design-guidelines.md).

## Package

| Kebutuhan | Package | Status |
|---|---|---|
| State dan dependency injection | `flutter_bloc` | Dipilih untuk proyek ini |
| Urutan event di bloc | `bloc_concurrency` | Ditambahkan bersama bloc pertama |
| Tes dan lint untuk bloc | `bloc_test`, `bloc_lint` | Dipilih untuk proyek ini, hanya untuk pengembangan |
| Navigasi | `go_router` | Disarankan panduan Flutter |
| Model immutable | `freezed` | Disarankan panduan Flutter |
| Log | `logging` | Dari tim Dart; tingkatnya mengikuti `LOG_LEVEL` |
| Terjemahan | `flutter_localizations`, `intl` | Disarankan Flutter; jalankan `flutter gen-l10n` setelah mengubah `lib/l10n/*.arb` |
| Lint | `flutter_lints` | Disarankan panduan Flutter |
| Widget Material 3 dan Cupertino | `material_ui`, `cupertino_ui` | Dipilih untuk proyek ini |
| Ikon iOS | `cupertino_icons` | Dari tim Flutter |
| Menu dan kontrol asli iOS 26 | `adaptive_platform_ui` | Usulan, uji dulu di iPhone asli |
| Database lokal | `drift`, `sqlite3` | Dipilih: query bertipe, stream untuk data bersama, dan migrasi yang teruji |
| Enkripsi database | SQLite3 Multiple Ciphers, lewat build hook `sqlite3` | Dipilih: `sqlcipher_flutter_libs` sudah tidak dikembangkan, dan pilihan ini tidak butuh plugin tambahan |
| Kunci enkripsi | `flutter_secure_storage` | Dipilih: menyimpan kunci di Android Keystore dan iOS Keychain |
| Lokasi berkas | `path_provider`, `path` | Dari tim Flutter dan Dart |

Menambah package lain harus disertai alasan di pull request. Lihat [dependency](code-guidelines.md#dependency).

## State management

Mulai dengan cubit. Pilih bloc hanya jika sedikitnya satu hal ini berlaku:

- Event datang sebagai stream atau urutannya penting, misalnya kata yang dikenali, jeda, dan petunjuk.
- Penting untuk mengetahui event apa yang menyebabkan perubahan, bukan hanya state barunya.
- Event perlu ditunda (debounce), diabaikan, atau dimulai ulang.

| Fitur | Pilihan | Alasan |
|---|---|---|
| Puasa, qada, tadarus, murajaah, pengaturan | Cubit | Aksi sederhana pada data tersimpan |
| Tema waktu salat | Cubit | Satu nilai yang berubah mengikuti jam |
| Setoran suara | Bloc | Kata, jeda, dan petunjuk datang bersamaan |

### Cubit

Repository dan service mengembalikan `Result`, bukan melempar exception antar-lapisan, sesuai [pola Result resmi](https://docs.flutter.dev/app-architecture/design-patterns/result). Cubit mengubahnya menjadi state. Baris pertama `load` mencegah ketukan ganda.

```dart
class QadaCubit extends Cubit<QadaState> {
  QadaCubit({required QadaRepository qadaRepository})
      : _qadaRepository = qadaRepository,
        super(const QadaState());

  final QadaRepository _qadaRepository;

  Future<void> load() async {
    if (state.status == QadaStatus.loading) return;
    emit(state.copyWith(status: QadaStatus.loading));
    final result = await _qadaRepository.getSummary();
    if (isClosed) return;
    switch (result) {
      case Ok(:final value):
        emit(state.copyWith(status: QadaStatus.success, summary: value));
      case Error():
        emit(state.copyWith(status: QadaStatus.failure));
    }
  }
}
```

### Bloc

```dart
class RecitationBloc extends Bloc<RecitationEvent, RecitationState> {
  RecitationBloc({required RecitationRepository recitationRepository})
      : _recitationRepository = recitationRepository,
        super(const RecitationState()) {
    on<RecitationStarted>(_onStarted, transformer: restartable());
    on<RecitationHintRequested>(_onHintRequested, transformer: droppable());
  }

  final RecitationRepository _recitationRepository;

  Future<void> _onStarted(
    RecitationStarted event,
    Emitter<RecitationState> emit,
  ) {
    emit(const RecitationState());
    return emit.forEach(
      _recitationRepository.recite(event.range),
      onData: (word) => state.copyWith(words: [...state.words, word]),
    );
  }

  // _onHintRequested reveals one word.
}
```

### Berbagi data antarfitur

Cubit atau bloc tidak pernah menyimpan atau mendengarkan yang lain. Jika dua fitur butuh data yang sama, keduanya mendengarkan stream dari repository yang sama. Misalnya, beranda dan layar puasa sama-sama mengikuti `QadaRepository`, sehingga sisa utangnya selalu sama.

### Dependency injection

`config/` membuat service dan memberikannya ke repository. `MultiRepositoryProvider` menyediakan repository di atas aplikasi. Setiap layar membuat cubit atau bloc miliknya, yang ditutup saat layar dihapus. Hanya state untuk seluruh aplikasi, misalnya tema, yang disediakan di atas router.

## Utamakan offline

Semua fitur inti berjalan tanpa internet dan tanpa akun. Database di HP adalah sumber kebenaran. Suara diproses di HP dan tidak pernah diunggah.

Setelah mengubah tabel, naikkan `schemaVersion`, tambahkan migrasinya, lalu jalankan `sh tool/update_schema.sh`. Skrip ini membuat ulang kode dan mencatat skemanya, lalu tes membuka database dari setiap versi sebelumnya.
