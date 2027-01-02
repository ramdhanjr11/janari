# Licenses of content

What may be shipped in Janari, a free app under GPL-3.0. Checked on 2 January 2027. This is a working record, not legal advice. Nothing below is bundled until its row says "May be used" and its own issue adds it.

## Summary

| Content | Recommended source | Version | License | Status |
|---|---|---|---|---|
| Quran text | [Tanzil](https://tanzil.net/docs/Text_License), Uthmani | 1.1, February 2021 | CC BY 3.0, changes not allowed | May be used, with conditions |
| Quran metadata: surah, juz, and page numbers | [Tanzil](https://tanzil.net/docs/Quran_Metadata) | 1.0 | CC BY 3.0 | May be used, with attribution |
| Arabic font | [Amiri Quran](https://github.com/aliftype/amiri) | 1.003 | OFL 1.1 | May be used |
| Speech model | [tarteel-ai/whisper-base-ar-quran](https://huggingface.co/tarteel-ai/whisper-base-ar-quran) | commit `fa07a83` | Apache 2.0 | May be tested in #27 |
| Reciter audio | None yet | | No clear license found | Ask for written permission first |

## Quran text

- Tanzil allows verbatim copies only. The app must name Tanzil, link to tanzil.net, and keep the copyright notice with the file.
- The text stays a separate data file with its own license. The GPL covers the code around it.
- The Indonesian Standard Mushaf of LPMQ, Ministry of Religious Affairs, would be more familiar to Indonesian readers. No reuse terms were found, so it needs written permission.
- A mushaf published in Indonesia needs a tashih certificate from LPMQ. Whether that applies to this app must be asked before #26 is released.

## Arabic font

- Amiri Quran and [Scheherazade New](https://github.com/silnrsi/font-scheherazade) (4.500) are both under OFL 1.1. They may be bundled with their license file, and a changed version needs another name.
- The KFGQPC Uthmanic fonts [may not be reproduced or modified](https://scancode-licensedb.aboutcode.org/kfgqpc-uthmanic-script-hafs.html) without written approval from the King Fahd Complex. Do not bundle them.

## Reciter audio

- EveryAyah publishes no license on its site. Being free to download is not permission to redistribute.
- The [Quran Foundation terms](https://api-docs.quran.foundation/legal/developer-terms/) say that rights differ for each recitation and recording. They also forbid its content in a public source code repository, so its API must not be used to generate files for this project.
- Before #33, choose one reciter and ask the rights holder in writing. The answer is linked here.

## Speech model

- The recommended model is based on Whisper, which is also under Apache 2.0. Apache 2.0 is compatible with GPL-3.0.
- Its data set includes recitations from EveryAyah, whose rights are unclear. This is recorded as an open risk.
- Models under a non-commercial license, for example `wav2vec2-large-xlsr-53-arabic-quran-v_final` (CC BY-NC 4.0), do not fit a GPL app.

## Permission still to request

| Ask | About | Needed for |
|---|---|---|
| LPMQ, Ministry of Religious Affairs | Reuse of the Indonesian Standard Mushaf text and font, and whether the app needs a tashih certificate | #26 |
| The rights holder of the chosen reciter | Shipping or downloading recordings in a free GPL app | #33 |

Only the maintainer sends these requests.
