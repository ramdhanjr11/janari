# Lisensi konten

Apa saja yang boleh disertakan di Janari, aplikasi gratis berlisensi GPL-3.0. Diperiksa pada 2 Januari 2027. Halaman ini adalah catatan kerja, bukan nasihat hukum. Tidak ada yang disertakan sebelum statusnya "Boleh dipakai" dan issue-nya sendiri menambahkannya.

## Ringkasan

| Konten | Sumber yang disarankan | Versi | Lisensi | Status |
|---|---|---|---|---|
| Teks Al-Qur'an | [Tanzil](https://tanzil.net/docs/Text_License), Uthmani | 1.1, Februari 2021 | CC BY 3.0, tidak boleh diubah | Boleh dipakai, dengan syarat |
| Metadata Al-Qur'an: nomor surah, juz, dan halaman | [Tanzil](https://tanzil.net/docs/Quran_Metadata) | 1.0 | CC BY 3.0 | Boleh dipakai, dengan atribusi |
| Huruf Arab | [Amiri Quran](https://github.com/aliftype/amiri) | 1.003 | OFL 1.1 | Boleh dipakai |
| Model suara | [tarteel-ai/whisper-base-ar-quran](https://huggingface.co/tarteel-ai/whisper-base-ar-quran) | commit `fa07a83` | Apache 2.0 | Boleh diuji di #27 |
| Audio qari | Belum ada | | Lisensi yang jelas tidak ditemukan | Minta izin tertulis dulu |

## Teks Al-Qur'an

- Tanzil hanya mengizinkan salinan persis. Aplikasi harus menyebut Tanzil, menautkan tanzil.net, dan menyimpan pemberitahuan hak ciptanya bersama berkasnya.
- Teksnya tetap berupa berkas data terpisah dengan lisensinya sendiri. GPL berlaku untuk kode di sekitarnya.
- Mushaf Standar Indonesia dari LPMQ Kementerian Agama lebih akrab bagi pembaca Indonesia. Syarat pemakaian ulangnya tidak ditemukan, jadi perlu izin tertulis.
- Mushaf yang diterbitkan di Indonesia membutuhkan tanda tashih dari LPMQ. Apakah aturan itu berlaku untuk aplikasi ini harus ditanyakan sebelum #26 dirilis.

## Huruf Arab

- Amiri Quran dan [Scheherazade New](https://github.com/silnrsi/font-scheherazade) (4.500) sama-sama berlisensi OFL 1.1. Keduanya boleh disertakan bersama berkas lisensinya, dan versi yang diubah harus memakai nama lain.
- Huruf KFGQPC Uthmanic [tidak boleh digandakan atau diubah](https://scancode-licensedb.aboutcode.org/kfgqpc-uthmanic-script-hafs.html) tanpa persetujuan tertulis dari King Fahd Complex. Jangan disertakan.

## Audio qari

- EveryAyah tidak mencantumkan lisensi di situsnya. Bisa diunduh gratis bukan berarti boleh disebarkan ulang.
- [Ketentuan Quran Foundation](https://api-docs.quran.foundation/legal/developer-terms/) menyebutkan bahwa hak setiap bacaan dan rekaman berbeda. Kontennya juga dilarang ada di repository kode publik, jadi API-nya tidak boleh dipakai untuk membuat berkas di proyek ini.
- Sebelum #33, pilih satu qari dan minta izin tertulis kepada pemegang haknya. Jawabannya ditautkan di sini.

## Model suara

- Model yang disarankan dibuat dari Whisper, yang juga berlisensi Apache 2.0. Apache 2.0 cocok dengan GPL-3.0.
- Data latihnya memuat bacaan dari EveryAyah yang haknya belum jelas. Ini dicatat sebagai risiko terbuka.
- Model berlisensi nonkomersial, misalnya `wav2vec2-large-xlsr-53-arabic-quran-v_final` (CC BY-NC 4.0), tidak cocok untuk aplikasi GPL.

## Izin yang masih harus diminta

| Kepada | Tentang | Dibutuhkan untuk |
|---|---|---|
| LPMQ Kementerian Agama | Pemakaian teks dan huruf Mushaf Standar Indonesia, serta apakah aplikasi membutuhkan tanda tashih | #26 |
| Pemegang hak qari yang dipilih | Menyertakan atau mengunduh rekaman di aplikasi GPL gratis | #33 |

Hanya pengelola yang mengirim permintaan ini.
