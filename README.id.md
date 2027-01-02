<p align="center">
  <img src="design/logo/icon-ios.svg" width="112" alt="Logo Janari">
</p>
<h1 align="center">Janari</h1>
<p align="center">Teman menghafal Al-Qur'an dan mencatat ibadah Ramadan, gratis dan menjaga privasi.</p>
<p align="center"><a href="README.md">English</a> · <b>Bahasa Indonesia</b></p>

*Janari* berarti dini hari dalam bahasa Sunda. Warna aplikasi berganti mengikuti waktu salat sepanjang hari.

> **Status:** perencanaan. Desain sudah disetujui dan aturannya sudah ditulis, tetapi belum ada aplikasi yang bisa dipasang. Kemajuannya bisa dilihat di [milestone](https://github.com/ramdhanjr11/janari/milestones).

| Beranda, Android | Beranda, iOS | Setoran halaman kosong | Puasa dan qada |
|---|---|---|---|
| <img src="docs/images/android-home.png" width="190" alt="Beranda di Android"> | <img src="docs/images/ios-home.png" width="190" alt="Beranda di iOS"> | <img src="docs/images/android-blank.png" width="190" alt="Setoran halaman kosong di Android"> | <img src="docs/images/ios-fasting.png" width="190" alt="Puasa dan qada di iOS"> |

## Fitur yang direncanakan

- **Setoran hafalan.** Nyalakan mikrofon lalu setorkan ayat di halaman kosong. Kata muncul saat dibaca benar; yang terlewat atau meragukan diberi tanda.
- **Ramadan.** Catat hari puasa, utang qada, dan posisi terakhir tadarus, dengan pengingat sahur, imsak, berbuka, dan tadarus.
- **Murajaah.** Diingatkan untuk mengulang surah sebelum lupa.
- **Tajwid.** Petunjuk bertahap dengan istilah "perlu dicek". Fitur ini membantu guru dan tidak pernah menggantikan talaqqi.
- **Privat dan gratis.** Suara diproses di HP. Tanpa akun, tanpa iklan.

## Dokumentasi

| Halaman | Isi |
|---|---|
| [Arsitektur](docs/id/architecture.md) | Lapisan MVVM, Bloc dan Cubit, folder, dan package |
| [Aturan kode](docs/id/code-guidelines.md) | SOLID, KISS, DRY, batas ukuran, pengujian |
| [Aturan desain](docs/id/design-guidelines.md) | Layar, warna, huruf, komponen, aksesibilitas |
| [Keamanan dan privasi](docs/id/security.md) | Rahasia, data pribadi, izin, rilis |
| [Environment](docs/id/environments.md) | SIT, production, dart define, Firebase |
| [Alur kerja](docs/id/workflow.md) | Branch, pull request, rilis |
| [Lisensi konten](docs/id/licenses.md) | Teks Al-Qur'an, huruf, audio, model suara |

## Memulai

Anda membutuhkan Git, [Node.js](https://nodejs.org), dan [FVM](https://fvm.app), yang memasang versi Flutter di `.fvmrc` saat Anda menjalankan `fvm use`.

```sh
git clone https://github.com/ramdhanjr11/janari.git
cd janari
git switch development
git config core.hooksPath .githooks
sh tool/check.sh
```

Setelah itu baca [CONTRIBUTING.md](CONTRIBUTING.md#bahasa-indonesia) dan pilih [issue](https://github.com/ramdhanjr11/janari/issues).

## Lisensi

Kode memakai lisensi [GPL-3.0](LICENSE). Teks Al-Qur'an, audio, huruf, dan model suara tetap memakai lisensinya masing-masing, yang dicatat sebelum ditambahkan.
