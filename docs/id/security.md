# Keamanan dan privasi

Aturan ini mengikuti area di [OWASP MASVS](https://mas.owasp.org/MASVS/). Untuk melaporkan celah keamanan, lihat [SECURITY.md](../../SECURITY.md).

## Janji utama

- Suara diproses di HP dan tidak pernah diunggah.
- Tidak perlu akun, serta tidak ada iklan atau pelacak iklan.
- Catatan ibadah adalah milik pengguna, tidak pernah dijual atau dibagikan.

Perubahan yang melanggar salah satu janji ini ditolak, walaupun bermanfaat.

## Rahasia

- Aplikasi tidak menyimpan rahasia. [Dart define](environments.md#dart-define-bukan-tempat-rahasia) bisa dibaca siapa pun yang punya APK-nya.
- Jangan pernah meng-commit keystore, `key.properties`, service account, token, atau berkas `config/*.json` yang sudah diisi.
- Batasi setiap API key client hanya untuk app ID, sertifikat penandatanganan, dan API yang diperlukan.
- Jika rahasia terlanjur masuk Git, cabut dulu rahasianya. Menghapus commit saja tidak cukup.

## Data di HP

| Data | Tingkat | Aturan |
|---|---|---|
| Alasan qada, termasuk haid dan sakit | Data kesehatan yang sensitif | Tetap di HP, terenkripsi, tidak pernah masuk log atau isi notifikasi |
| Rekaman suara | Sensitif | Hanya di memori, dihapus setelah dicek; penyimpanan butuh persetujuan terpisah |
| Lokasi | Pribadi | Hanya lokasi perkiraan; memilih kota sendiri selalu bisa |
| Kemajuan tadarus dan hafalan | Pribadi | Tetap di HP |

- Simpan kunci enkripsi di Android Keystore atau iOS Keychain. Jangan membuat kriptografi sendiri.
- Keluarkan data sensitif dari pencadangan cloud otomatis. Database juga tidak ikut saat pindah HP, karena kuncinya tidak pernah meninggalkan HP lama.
- Pengguna bisa menghapus semua datanya dari dalam aplikasi.

## Izin

- Minta izin hanya saat fitur membutuhkannya, setelah menjelaskan alasannya. Bagian lain tetap berjalan jika izin ditolak.
- Yang diperbolehkan: mikrofon, lokasi perkiraan, notifikasi, dan alarm tepat waktu jika dibutuhkan pengingat. Izin lain butuh issue tersendiri yang disetujui.
- Mikrofon hanya aktif selama tanda merekam terlihat, dan tidak pernah berjalan di latar belakang.

## Jaringan

- Hanya HTTPS. Lalu lintas tanpa enkripsi dimatikan di kedua platform, dan pemeriksaan sertifikat tidak pernah dilewati.
- Audio dan model yang diunduh dicocokkan dengan checksum SHA-256 yang sudah diketahui sebelum dipakai.
- Anggap setiap respons, berkas, dan deep link sebagai masukan yang belum tepercaya, lalu validasi.

## Keutuhan teks Al-Qur'an

- Teks yang disertakan punya catatan sumber, versi, lisensi, dan checksum. Tes gagal jika satu byte saja berubah.
- Jika teks tidak bisa diverifikasi, aplikasi menampilkan pesan gagal, bukan ayat yang belum terverifikasi.

## Kode dan dependency

- Tambahkan package hanya sesuai aturan [dependency](code-guidelines.md#dependency). Jalankan `flutter pub outdated` sebelum setiap rilis dan periksa peringatan keamanan yang sudah diketahui.
- Jangan memakai `print`, dan jangan menulis data pribadi di log. Production hanya mencatat peringatan dan kegagalan.
- Menu debug dan data tes tidak boleh ada di build production.
- Jangan menjalankan kode yang diunduh saat aplikasi berjalan.

## Rilis

- Buat rilis dengan `--obfuscate` dan simpan simbolnya secara privat. Obfuskasi hanya mempersulit, bukan melindungi.
- Hanya pengelola proyek yang memegang kunci penandatanganan production. Kunci ini punya cadangan offline dan tidak pernah dikirim lewat chat atau email.
- Formulir keamanan data Play Store dan detail privasi App Store harus sesuai dengan perilaku aplikasi.

## Repository

- Akun dengan akses tulis memakai autentikasi dua faktor.
- Perubahan masuk ke `development` dan `main` hanya lewat pull request yang sudah direview.
- Kode dari fork dibaca dulu sebelum dijalankan, karena pemeriksaan berjalan di komputer Anda sendiri.

## Daftar periksa setiap pull request

- [ ] Tidak ada rahasia, data pribadi, atau konfigurasi yang sudah diisi
- [ ] Tidak ada izin, panggilan jaringan, atau package baru tanpa alasan
- [ ] Data sensitif terenkripsi, tidak masuk log, dan bisa dihapus
- [ ] Masukan dari luar aplikasi divalidasi
- [ ] Janji utama tetap terpenuhi
