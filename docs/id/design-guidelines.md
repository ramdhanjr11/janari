# Aturan desain

Aturan ini menjelaskan desain Janari yang sudah disetujui. Android mengikuti [Material 3](https://m3.material.io) dan iOS mengikuti [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/designing-for-ios). Nilai pastinya ada di [colors.json](../../design/tokens/colors.json) dan [typography.json](../../design/tokens/typography.json); jika halaman ini berbeda dengan berkas tersebut, berkasnya yang berlaku.

## Prinsip

- **Tenang.** Satu aksi utama per layar, tanpa hiasan yang menyaingi Al-Qur'an.
- **Terasa asli di tiap platform.** Isi dan logikanya sama, komponennya berbeda.
- **Hidup mengikuti hari.** Warna mengikuti waktu salat.
- **Terbaca oleh semua orang.** Huruf besar, kontras tinggi, dan pembaca layar sudah didukung sejak versi pertama sebuah layar.
- **Jujur.** Pemeriksaan otomatis memakai istilah "perlu dicek" dan tidak pernah menggantikan guru.

## Layar

Jadwal salat, tanggal, dan angka di gambar ini hanya contoh. Teks Al-Qur'an sengaja digambar sebagai balok. SF Pro diganti Inter, karena SF Pro hanya tersedia di perangkat Apple.

| Layar | Android | iOS |
| --- | --- | --- |
| Beranda | <img src="../images/android-home.png" width="220" alt="Beranda, Android"> | <img src="../images/ios-home.png" width="220" alt="Beranda, iOS"> |
| Hafalan | <img src="../images/android-record.png" width="220" alt="Hafalan, Android"> | <img src="../images/ios-record.png" width="220" alt="Hafalan, iOS"> |
| Setoran halaman kosong | <img src="../images/android-blank.png" width="220" alt="Setoran halaman kosong, Android"> | <img src="../images/ios-blank.png" width="220" alt="Setoran halaman kosong, iOS"> |
| Hasil setoran | <img src="../images/android-result.png" width="220" alt="Hasil setoran, Android"> | <img src="../images/ios-result.png" width="220" alt="Hasil setoran, iOS"> |
| Tadarus | <img src="../images/android-tadarus.png" width="220" alt="Tadarus, Android"> | <img src="../images/ios-tadarus.png" width="220" alt="Tadarus, iOS"> |
| Puasa dan qada | <img src="../images/android-fasting.png" width="220" alt="Puasa dan qada, Android"> | <img src="../images/ios-fasting.png" width="220" alt="Puasa dan qada, iOS"> |
| Pengingat dan tampilan | <img src="../images/android-settings.png" width="220" alt="Pengingat dan tampilan, Android"> | <img src="../images/ios-settings.png" width="220" alt="Pengingat dan tampilan, iOS"> |

## Logo

<img src="../../design/logo/icon-ios.svg" width="96" alt="Janari">

Bulan sabit melambangkan dini hari dan memuat gelombang suara untuk setoran. Berkasnya ada di [design/logo](../../design/logo).

- Pakai `mark-on-dark.svg` di latar gelap dan `mark-on-light.svg` di latar terang.
- Sisakan ruang kosong di sekelilingnya, minimal selebar satu batang gelombang.
- Jangan diputar, diganti warnanya, atau diberi efek.
- Jangan memasang ayat atau lafaz Allah di ikon, karena ikon bisa muncul di tempat yang kurang pantas.

## Warna

Tema berganti saat masuk waktu salat. Pengguna juga bisa memilih selalu terang atau selalu gelap.

| Janari | Subuh | Dzuhur |
| --- | --- | --- |
| <img src="../images/theme-janari.png" width="220" alt="Janari"> | <img src="../images/theme-subuh.png" width="220" alt="Subuh"> | <img src="../images/theme-dzuhur.png" width="220" alt="Dzuhur"> |

| Ashar | Maghrib | Isya |
| --- | --- | --- |
| <img src="../images/theme-ashar.png" width="220" alt="Ashar"> | <img src="../images/theme-maghrib.png" width="220" alt="Maghrib"> | <img src="../images/theme-isya.png" width="220" alt="Isya"> |

| Tema | Berlaku | Kecerahan | Primary | Primary container | Surface |
| --- | --- | --- | --- | --- | --- |
| Janari | 03.00 sampai Subuh | Gelap | `#A1C9FE` | `#224876` | `#0B1420` |
| Subuh | Subuh sampai Dzuhur | Terang | `#046879` | `#BFEAF5` | `#F0FBFE` |
| Dzuhur | Dzuhur sampai Ashar | Terang | `#235FA6` | `#D0E4FE` | `#F5FAFF` |
| Ashar | Ashar sampai Maghrib | Terang | `#61611C` | `#E3E5C0` | `#FBFAEE` |
| Maghrib | Maghrib sampai Isya | Gelap | `#F7B1DF` | `#6D325B` | `#1B1017` |
| Isya | Isya sampai 03.00 | Gelap | `#C5C0FE` | `#473E7B` | `#13121F` |

- Pakai peran warna seperti `primary` dan `onSurface`. Jangan menulis kode hex di widget.
- Merah (`error`) dan kuning (`reviewMark`) hanya untuk tanda bacaan, aksi yang menghapus, dan pesan gagal.
- Makna tidak boleh hanya bergantung pada warna. Kata yang salah atau terlewat juga diberi silang, kata yang meragukan diberi tanda tanya.
- Kontras teks minimal 4,5:1, serta 3:1 untuk ikon dan teks besar.
- iOS memakai latar berkelompok bawaan sistem. Hanya aksennya yang mengikuti tema waktu salat, dan sakelar tetap hijau bawaan.

## Huruf

Android: Roboto dengan skala Material 3. Pakai ketebalan emphasized untuk judul, judul kartu, tombol utama, dan pilihan aktif.

| Gaya | Ukuran / baris | Ketebalan | Emphasized | Jarak huruf |
| --- | --- | --- | --- | --- |
| `headlineMedium` | 28 / 36 | 400 | 500 | 0 |
| `titleLarge` | 22 / 28 | 400 | 500 | 0 |
| `titleMedium` | 16 / 24 | 500 | 700 | 0,15 |
| `titleSmall` | 14 / 20 | 500 | 700 | 0,1 |
| `bodyLarge` | 16 / 24 | 400 | 500 | 0,5 |
| `bodyMedium` | 14 / 20 | 400 | 500 | 0,25 |
| `bodySmall` | 12 / 16 | 400 | 500 | 0,4 |
| `labelLarge` | 14 / 20 | 500 | 700 | 0,1 |
| `labelMedium` | 12 / 16 | 500 | 700 | 0,5 |

iOS: huruf sistem, SF Pro. Satu peran selalu memakai satu gaya.

| Peran | Ukuran / baris | Ketebalan | Jarak huruf |
| --- | --- | --- | --- |
| Judul halaman utama | 34 / 41 | 700 | 0,4 |
| Angka atau info utama | 28 / 34 | 700 | 0,38 |
| Judul bagian, judul layar lanjutan, tombol utama | 17 / 22 | 600 | -0,43 |
| Isi daftar, tombol teks | 17 / 22 | 400 | -0,43 |
| Keterangan | 15 / 20 | 400 | -0,23 |
| Catatan, pilihan bersegmen | 13 / 18 | 400 | -0,08 |
| Label kecil | 12 / 16 | 600 | 0 |
| Label menu bawah | 11 / 13 | 600 | 0,06 |

- Jangan menambah ukuran di luar tabel ini.
- Dukung pembesaran teks sampai 200% di Android dan Dynamic Type di iOS. Tata letak ikut memanjang, teks tidak terpotong.
- Teks Al-Qur'an memakai huruf Arab dan pengaturan ukuran sendiri, bukan huruf antarmuka.

## Tata letak dan komponen

| Elemen | Android | iOS |
| --- | --- | --- |
| Tepi layar | 16 dp | 16 pt |
| Jarak | Kelipatan 4 dp | Kelipatan 4 pt |
| Area sentuh | Minimal 48 × 48 dp | Minimal 44 × 44 pt |
| Navigasi utama | Navigation bar, 80 dp, dengan penanda aktif | Tab bar mengambang, ikon terisi, label satu kata |
| Judul halaman | Top app bar, 64 dp | Judul besar; bukan nama aplikasi |
| Kelompok | Kartu, sudut 12 dp; kartu utama 28 dp | Daftar berkelompok, sudut 26 pt |
| Aksi utama | Filled button atau extended FAB | Tombol kapsul terisi, tinggi 50 pt |
| Pilihan 2 atau 3 | Segmented button dengan centang | Segmented control |
| Kembali dan tutup | Ikon panah atau silang | Simbol standar tanpa teks |
| Ikon | Material Symbols Rounded, terisi saat aktif | SF Symbols |

Ukuran komponen iOS berasal dari mockup. Jika berbeda, utamakan ukuran komponen aslinya.

## Gerakan

- Pergantian tema memudar selama 600 ms.
- Transisi lain memakai bawaan platform.
- Jika "kurangi gerakan" aktif, perubahan terjadi seketika.

## Aksesibilitas

- Setiap tombol ikon punya label, dan setiap keadaan dibacakan: terpilih, aktif, merekam, dijeda.
- Urutan baca mengikuti urutan tampilan. Teks Arab ditandai kanan ke kiri.
- Tidak ada yang hanya bergantung pada warna, suara, atau gestur. Aksi geser juga tersedia sebagai tombol.
- Uji dengan TalkBack, VoiceOver, teks 200%, serta tema terang dan gelap sebelum meminta review.

## Gaya bahasa

- Bahasa Indonesia yang singkat, ramah, dan sopan, dengan terjemahan Inggris di `l10n`.
- Tombol menyebut akibatnya: "Mulai setoran", bukan "OK".
- Jangan menyalahkan atau mempermalukan pengguna karena puasa yang terlewat atau bacaan yang salah.
- Layar dengan pemeriksaan otomatis menyebutkan bahwa hasilnya alat bantu latihan dan tidak menggantikan talaqqi.

## Mengubah desain

Buka issue berisi gambar sebelum dan sesudah untuk kedua platform. Setelah disetujui, perbarui berkas token, gambar di `docs/images`, dan halaman ini dalam dua bahasa di pull request yang sama.
