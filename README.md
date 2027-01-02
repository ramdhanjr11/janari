<p align="center">
  <img src="design/logo/icon-ios.svg" width="112" alt="Janari logo">
</p>
<h1 align="center">Janari</h1>
<p align="center">A free, private companion for memorizing the Quran and keeping track of Ramadan.</p>
<p align="center"><b>English</b> · <a href="README.id.md">Bahasa Indonesia</a></p>

*Janari* is Sundanese for the quiet hours before dawn. The app's colors follow the prayer times through the day.

> **Status:** planning. The design is approved and the rules are written, but there is no app to install yet. Progress is tracked in the [milestones](https://github.com/ramdhanjr11/janari/milestones).

| Home, Android | Home, iOS | Blank page recitation | Fasting and qada |
|---|---|---|---|
| <img src="docs/images/android-home.png" width="190" alt="Home on Android"> | <img src="docs/images/ios-home.png" width="190" alt="Home on iOS"> | <img src="docs/images/android-blank.png" width="190" alt="Blank page recitation on Android"> | <img src="docs/images/ios-fasting.png" width="190" alt="Fasting and qada on iOS"> |

## Planned features

- **Recite from memory.** Turn on the microphone and recite onto a blank page. Words appear when they are read correctly; missed or uncertain ones are marked.
- **Ramadan.** Track fasting days, qada debts, and where you stopped in tadarus, with reminders for sahur, imsak, iftar, and tadarus.
- **Murajaah.** Get reminded to repeat a surah before you forget it.
- **Tajwid.** Step-by-step hints that say "needs checking". They support a teacher and never replace talaqqi.
- **Private and free.** Voice is processed on the phone. No account, no ads.

## Documentation

| Page | Contents |
|---|---|
| [Architecture](docs/en/architecture.md) | MVVM layers, Bloc and Cubit, folders, and packages |
| [Code guidelines](docs/en/code-guidelines.md) | SOLID, KISS, DRY, size limits, testing |
| [Design guidelines](docs/en/design-guidelines.md) | Screens, colors, type, components, accessibility |
| [Security and privacy](docs/en/security.md) | Secrets, personal data, permissions, releases |
| [Environments](docs/en/environments.md) | SIT, production, dart defines, Firebase |
| [Workflow](docs/en/workflow.md) | Branches, pull requests, releases |
| [Licenses of content](docs/en/licenses.md) | Quran text, fonts, audio, speech models |

## Get started

You need Git, [Node.js](https://nodejs.org), and [FVM](https://fvm.app), which installs the Flutter version pinned in `.fvmrc` when you run `fvm use`.

```sh
git clone https://github.com/ramdhanjr11/janari.git
cd janari
git switch development
git config core.hooksPath .githooks
sh tool/check.sh
```

Then read [CONTRIBUTING.md](CONTRIBUTING.md) and pick an [issue](https://github.com/ramdhanjr11/janari/issues).

## License

The code is licensed under [GPL-3.0](LICENSE). Quran text, audio, fonts, and speech models keep their own licenses, which are recorded before they are added.
