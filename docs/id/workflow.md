# Alur kerja

Setiap perubahan dimulai dari issue, lalu sampai ke pengguna lewat `development` dan kemudian `main`.

## Branch

| Branch | Kegunaan | Menerima merge dari |
|---|---|---|
| `main` | Branch utama. Selalu siap dirilis; setiap rilis diberi tag di sini | `development`, `hotfix/*` |
| `development` | Pengerjaan semua issue; sumber build SIT | `feat/*`, `fix/*`, `docs/*`, `chore/*` |
| `feat/12-qada-tracker` | Satu issue; nomor dan nama singkat | Dibuat dari `development` |
| `hotfix/31-wrong-imsak` | Perbaikan mendesak untuk production | Dibuat dari `main` |

Tidak ada yang push langsung ke `main` atau `development`.

## Dari issue sampai merge

1. Pilih issue dari [milestone](https://github.com/ramdhanjr11/janari/milestones) yang sedang berjalan, lalu tugaskan ke diri sendiri.
2. Buat branch dari `development`: `git switch -c feat/12-qada-tracker origin/development`.
3. Commit sedikit demi sedikit dengan [Conventional Commits](https://www.conventionalcommits.org): `feat(qada): record repaid days`.
4. Jalankan `sh tool/check.sh`. Hook `pre-push` juga menjalankannya sebelum setiap push.
5. Buka pull request ke `development` dan isi templatenya. Pull request draft boleh dibuat sejak awal.
6. Setelah direview, lakukan squash and merge, lalu hapus branch-nya.
7. Tutup issue secara manual. GitHub hanya menutup issue otomatis saat pull request masuk ke `main`, branch bawaannya.

## Pemeriksaan mutu lokal

Tidak ada CI, jadi pembuat pull request menjalankan pemeriksaan dan menyatakan hasilnya di pull request. Reviewer mengambil branch tersebut dan menjalankan `sh tool/check.sh` sekali lagi sebelum merge. Cara memasangnya ada di [pemeriksaan lokal](code-guidelines.md#pemeriksaan-lokal).

## Definisi selesai

- Kriteria selesai di issue terpenuhi di setiap platform yang disebut.
- Perilaku baru punya tes dan `sh tool/check.sh` lolos.
- Aturan [kode](code-guidelines.md), [desain](design-guidelines.md), dan [keamanan](security.md) dipatuhi.
- Teks tersedia dalam bahasa Indonesia dan Inggris.
- Dokumentasi diperbarui dalam dua bahasa jika perilaku atau aturan berubah.

## Review

- Review diberikan dalam dua hari kerja. Komentari kodenya, bukan orangnya.
- Awali saran yang tidak wajib dengan `nit:`.
- Perubahan terkait fikih, tajwid, atau teks Al-Qur'an juga perlu dipastikan oleh guru yang kompeten, dengan sumber yang ditulis di pull request.

## Rilis

1. Saat milestone selesai, uji build SIT di HP asli.
2. Perbarui versi di `pubspec.yaml` dengan [semantic versioning](https://semver.org).
3. Buka pull request dari `development` ke `main` dan cantumkan issue di dalamnya.
4. Gabungkan dengan merge commit, bukan squash, supaya riwayat kedua branch tetap sama.
5. Beri tag di `main`, misalnya `v0.1.0`, buat build production dari tag itu, lalu terbitkan catatan rilis.

Untuk hotfix, gabungkan branch ke `main`, beri tag, lalu gabungkan `main` kembali ke `development`.

## Label

| Kelompok | Label |
|---|---|
| Jenis | `feature`, `bug`, `docs`, `chore`, `research` |
| Area | `area: foundation`, `area: ramadan`, `area: recitation`, `area: murajaah`, `area: tajwid`, `area: design` |
| Platform | `android`, `ios` |
| Status | `needs decision`, `blocked` |
