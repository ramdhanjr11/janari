# Aturan kode

Mudah dibaca lebih penting daripada terlihat pintar. Aturan ini berlaku untuk setiap pull request. [Arsitektur](architecture.md) menentukan letak kode; halaman ini menentukan cara menulisnya.

## Prinsip

| Prinsip | Penerapan di proyek ini |
|---|---|
| Single responsibility | Satu kelas punya satu alasan untuk berubah. Jika penjelasannya butuh kata "dan", pisahkan. |
| Open/closed | Tambahkan implementasi baru, misalnya jenis pengingat lain, bukan memperpanjang `switch` di banyak tempat. |
| Liskov substitution | Repository palsu bisa menggantikan yang asli tanpa disadari cubit. |
| Interface segregation | Kelas abstrak tetap kecil. Tidak ada yang dipaksa membuat method yang tidak dibutuhkan. |
| Dependency inversion | Cubit dan bloc bergantung pada repository abstrak yang diberikan lewat constructor. |
| KISS | Pilih solusi paling sederhana yang memenuhi kriteria selesai. |
| DRY | Satukan aturan saat terulang untuk ketiga kalinya. Dua baris mirip lebih murah daripada abstraksi yang keliru. |
| YAGNI | Jangan membuat opsi, parameter, atau lapisan untuk kebutuhan yang belum ada. |
| Composition over inheritance | Susun widget dari widget yang lebih kecil. Jangan membuat layar dasar untuk diwarisi. |
| Fail fast | Periksa konfigurasi dan argumen di awal, lalu berhenti dengan pesan yang jelas. |

## Batas ukuran

| Satuan | Batas | Jika terlampaui |
|---|---|---|
| Berkas Dart | 300 baris, diperiksa `tool/check.sh` | Pisahkan menurut tanggung jawab |
| Kelas | 200 baris | Pindahkan sebagian ke kelas lain |
| Fungsi | 40 baris | Pecah menjadi langkah bernama |
| Method `build` | 60 baris | Buat kelas widget, bukan method `_buildX()` |
| Kedalaman blok | 3 tingkat | Gunakan return lebih awal |
| Parameter | 4, bernama jika lebih dari 2 | Buat model |
| Pull request | Sekitar 400 baris berubah, di luar berkas hasil generate | Pecah issue |

Batas adalah peringatan, bukan target. Jangan memotong satu fungsi yang jelas menjadi potongan yang hanya masuk akal jika dibaca bersama.

## Penamaan

- Ikuti [Effective Dart](https://dart.dev/effective-dart). Kode berbahasa Inggris; teks untuk pengguna berasal dari `l10n`.
- Namai kelas sesuai komponennya: `QadaScreen`, `QadaCubit`, `RecitationBloc`, `QadaRepository`, `NotificationService`.
- Berkas memakai `snake_case` dan berisi satu kelas utama.
- Boolean dibaca seperti pertanyaan: `isFasting`, `hasDebt`.
- Istilah Islam dipakai sebagaimana di aplikasi, misalnya `qada`, `tadarus`, `murajaah`. Jangan dicampur dengan terjemahannya.
- Hindari singkatan, kecuali yang umum seperti `id` dan `url`.

## Dart dan Flutter

- Model bersifat immutable. Pakai `final` dan `const` sebisa mungkin.
- Jangan memakai `dynamic`, dan jangan memakai `!` kecuali baris sebelumnya sudah memastikan nilainya ada.
- Controller, subscription, dan listener ditutup di kelas yang membuatnya.
- Periksa `context.mounted` setelah setiap `await` yang diikuti pemakaian `BuildContext`.
- Jangan melakukan pekerjaan berat di `build`. Daftar panjang memakai builder. Pekerjaan berat, seperti pengenalan suara, berjalan di isolate.
- Warna, gaya huruf, dan jarak diambil dari tema. Jangan menulis nilainya langsung di widget fitur.
- Waktu dan tanggal berasal dari clock yang diberikan dari luar, supaya jadwal salat bisa diuji.

## Bloc dan Cubit

[Arsitektur](architecture.md#state-management) menjelaskan kapan memakai yang mana.

- Satu kelas state per fitur: `QadaState` yang immutable dengan `QadaStatus` berisi `initial`, `loading`, `success`, atau `failure`.
- Nama event memakai bentuk lampau: `RecitationStarted`, `RecitationHintRequested`. Kelas dasarnya `sealed`.
- Method publik cubit mengembalikan `void` atau `Future<void>`. Bloc tidak punya method publik; view hanya mengirim event.
- Periksa `isClosed` sebelum `emit` setelah setiap `await` di cubit.
- Di widget, pakai `context.read` di callback, serta `BlocBuilder` atau `context.select` di `build`. Navigasi dan pesan ditangani `BlocListener`.
- State berisi data, bukan teks jadi atau warna. View mengambilnya dari `l10n` dan tema.
- Jangan memakai `hydrated_bloc`. Data yang disimpan tempatnya di database terenkripsi.
- `BlocObserver` hanya mencatat nama tipe, tidak pernah isi state atau event, karena isinya bisa berupa data kesehatan.

## Penanganan error

- Tangkap exception yang spesifik di service, lalu ubah menjadi `Result`.
- Jangan membiarkan `catch` kosong. Tangani error atau teruskan.
- Pengguna melihat apa yang terjadi dan apa yang bisa dilakukan, bukan pesan exception mentah.

## Komentar

- Jelaskan alasannya, bukan apa yang dilakukan kode. Hapus komentar yang hanya mengulang kode.
- Kelas publik di `domain` dan `data` punya satu baris penjelasan `///`.
- Aturan fikih atau tajwid mencantumkan sumbernya di dekat kode.
- Jangan menyimpan kode yang dinonaktifkan. `TODO` menyebut issue-nya: `// TODO(#12): ...`.

## Pengujian

| Bagian | Jenis tes | Minimum |
|---|---|---|
| Service, repository, cubit, bloc, use case | Unit test | Setiap method publik, termasuk saat gagal |
| View | Widget test untuk Material dan Cupertino | Keadaan memuat, kosong, terisi, dan gagal |
| Alur utama | Integration test | Mencatat puasa, melanjutkan tadarus, menyelesaikan setoran |

- Uji cubit dan bloc dengan `blocTest`, termasuk urutan state-nya.
- Pakai fake dari `testing/`, bukan mock.
- Perbaikan bug dimulai dengan tes yang gagal karena bug itu.
- Nama tes menjelaskan perilaku: `returns three days when four of seven are repaid`.

## Dependency

- Tulis sendiri jika hanya beberapa baris. Selain itu, utamakan package dari tim Flutter atau penerbit terverifikasi.
- Sebelum menambah package, periksa kecocokan lisensinya dengan GPL-3.0, rilis terakhir, issue yang terbuka, dan izin yang diminta.
- `pubspec.lock` ikut di-commit. Pembaruan package dibuat di pull request tersendiri.

## Teks Al-Qur'an

- Teks hanya diambil dari sumber yang sudah ditashih, misalnya Tanzil atau Mushaf Standar Kemenag.
- Jangan pernah mengetik, mengubah, atau membuatnya sendiri, baik dengan tangan maupun AI. Ini termasuk data tes dan tangkapan layar.
- Berkasnya dicocokkan dengan checksum tersimpan di dalam tes.

## Pemeriksaan lokal

Proyek ini tidak memakai CI. Pemeriksaan berjalan di komputer Anda sebelum setiap push.

```sh
git config core.hooksPath .githooks   # sekali untuk setiap clone
sh tool/check.sh                      # bisa dijalankan kapan saja
```

Skrip ini memeriksa dokumentasi, panjang berkas, format, analisis statis, dan tes. Skrip membutuhkan [Node.js](https://nodejs.org), versi Flutter yang dikunci di `.fvmrc` (jalankan `fvm use` sekali dengan [FVM](https://fvm.app)), dan alat bloc (`fvm dart pub global activate bloc_tools`). Jangan melewatinya dengan `--no-verify`.
