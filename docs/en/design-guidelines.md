# Design guidelines

These rules describe the approved Janari design. Android follows [Material 3](https://m3.material.io) and iOS follows the [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/designing-for-ios). Exact values live in [colors.json](../../design/tokens/colors.json) and [typography.json](../../design/tokens/typography.json); if this page and those files differ, the files win.

## Principles

- **Calm first.** One main action per screen, no decoration that competes with the Quran.
- **Native on each platform.** Same content and logic, different components.
- **Alive with the day.** Colors follow the prayer times.
- **Readable for everyone.** Large text, high contrast, and screen readers are part of the first version of a screen.
- **Honest feedback.** Automatic checks say "needs checking" and never replace a teacher.

## Screens

Prayer times, dates, and numbers in these images are examples. Quran text is drawn as blocks on purpose. SF Pro is replaced by Inter, because SF Pro is only available on Apple devices.

| Screen | Android | iOS |
| --- | --- | --- |
| Home | <img src="../images/android-home.png" width="220" alt="Home, Android"> | <img src="../images/ios-home.png" width="220" alt="Home, iOS"> |
| Memorization | <img src="../images/android-record.png" width="220" alt="Memorization, Android"> | <img src="../images/ios-record.png" width="220" alt="Memorization, iOS"> |
| Blank page recitation | <img src="../images/android-blank.png" width="220" alt="Blank page recitation, Android"> | <img src="../images/ios-blank.png" width="220" alt="Blank page recitation, iOS"> |
| Recitation result | <img src="../images/android-result.png" width="220" alt="Recitation result, Android"> | <img src="../images/ios-result.png" width="220" alt="Recitation result, iOS"> |
| Tadarus | <img src="../images/android-tadarus.png" width="220" alt="Tadarus, Android"> | <img src="../images/ios-tadarus.png" width="220" alt="Tadarus, iOS"> |
| Fasting and qada | <img src="../images/android-fasting.png" width="220" alt="Fasting and qada, Android"> | <img src="../images/ios-fasting.png" width="220" alt="Fasting and qada, iOS"> |
| Reminders and appearance | <img src="../images/android-settings.png" width="220" alt="Reminders and appearance, Android"> | <img src="../images/ios-settings.png" width="220" alt="Reminders and appearance, iOS"> |

## Logo

<img src="../../design/logo/icon-ios.svg" width="96" alt="Janari">

A crescent for the hours before dawn, holding a sound wave for recitation. Files are in [design/logo](../../design/logo).

- Use `mark-on-dark.svg` on dark backgrounds and `mark-on-light.svg` on light ones.
- Leave clear space of at least one sound bar around the mark.
- Do not rotate it, recolor it, or add effects.
- Never put Quran verses or the name of Allah in the icon: icons can appear in unsuitable places.

## Color

The theme changes when a prayer time begins. People can also choose always light or always dark.

| Janari | Subuh | Dzuhur |
| --- | --- | --- |
| <img src="../images/theme-janari.png" width="220" alt="Janari"> | <img src="../images/theme-subuh.png" width="220" alt="Subuh"> | <img src="../images/theme-dzuhur.png" width="220" alt="Dzuhur"> |

| Ashar | Maghrib | Isya |
| --- | --- | --- |
| <img src="../images/theme-ashar.png" width="220" alt="Ashar"> | <img src="../images/theme-maghrib.png" width="220" alt="Maghrib"> | <img src="../images/theme-isya.png" width="220" alt="Isya"> |

| Theme | Active | Brightness | Primary | Primary container | Surface |
| --- | --- | --- | --- | --- | --- |
| Janari | 03:00 until Subuh | Dark | `#A1C9FE` | `#224876` | `#0B1420` |
| Subuh | Subuh until Dzuhur | Light | `#046879` | `#BFEAF5` | `#F0FBFE` |
| Dzuhur | Dzuhur until Ashar | Light | `#235FA6` | `#D0E4FE` | `#F5FAFF` |
| Ashar | Ashar until Maghrib | Light | `#61611C` | `#E3E5C0` | `#FBFAEE` |
| Maghrib | Maghrib until Isya | Dark | `#F7B1DF` | `#6D325B` | `#1B1017` |
| Isya | Isya until 03:00 | Dark | `#C5C0FE` | `#473E7B` | `#13121F` |

- Use color roles such as `primary` and `onSurface`. Never write a hex value in a widget.
- Red (`error`) and amber (`reviewMark`) are reserved for recitation marks, destructive actions, and errors.
- Color never carries meaning alone. Wrong or missed words also get a cross, uncertain words a question mark.
- Text contrast is at least 4.5:1, and 3:1 for icons and large text.
- iOS uses grouped system backgrounds. Only accents follow the prayer theme, and switches stay system green.

## Typography

Android: Roboto with the Material 3 scale. Use the emphasized weight for headlines, card titles, main buttons, and selected items.

| Style | Size / line | Weight | Emphasized | Tracking |
| --- | --- | --- | --- | --- |
| `headlineMedium` | 28 / 36 | 400 | 500 | 0 |
| `titleLarge` | 22 / 28 | 400 | 500 | 0 |
| `titleMedium` | 16 / 24 | 500 | 700 | 0.15 |
| `titleSmall` | 14 / 20 | 500 | 700 | 0.1 |
| `bodyLarge` | 16 / 24 | 400 | 500 | 0.5 |
| `bodyMedium` | 14 / 20 | 400 | 500 | 0.25 |
| `bodySmall` | 12 / 16 | 400 | 500 | 0.4 |
| `labelLarge` | 14 / 20 | 500 | 700 | 0.1 |
| `labelMedium` | 12 / 16 | 500 | 700 | 0.5 |

iOS: the system font, SF Pro. One role always has one style.

| Role | Size / line | Weight | Tracking |
| --- | --- | --- | --- |
| Main page title | 34 / 41 | 700 | 0.4 |
| Key figure | 28 / 34 | 700 | 0.38 |
| Section title, detail page title, main button | 17 / 22 | 600 | -0.43 |
| List content, text button | 17 / 22 | 400 | -0.43 |
| Supporting text | 15 / 20 | 400 | -0.23 |
| Notes, segmented control | 13 / 18 | 400 | -0.08 |
| Small label | 12 / 16 | 600 | 0 |
| Tab bar label | 11 / 13 | 600 | 0.06 |

- Do not add sizes outside these tables.
- Support text scaling up to 200% on Android and Dynamic Type on iOS. Layouts grow, text is not cut off.
- Quran text uses its own Arabic font and size setting, never the interface font.

## Layout and components

| Element | Android | iOS |
| --- | --- | --- |
| Screen margin | 16 dp | 16 pt |
| Spacing | Multiples of 4 dp | Multiples of 4 pt |
| Touch target | At least 48 × 48 dp | At least 44 × 44 pt |
| Main navigation | Navigation bar, 80 dp, active indicator | Floating tab bar, filled icons, one-word labels |
| Page title | Top app bar, 64 dp | Large title; never the app name |
| Groups | Cards, 12 dp radius; hero 28 dp | Grouped lists, 26 pt radius |
| Main action | Filled button or extended FAB | Filled capsule button, 50 pt high |
| Choice of 2 or 3 | Segmented button with check mark | Segmented control |
| Back and close | Arrow or cross icon | Standard symbol without text |
| Icons | Material Symbols Rounded, filled when active | SF Symbols |

iOS component sizes come from the mockup. Prefer the sizes of the native component when they differ.

## Motion

- Theme changes fade over 600 ms.
- Other transitions use the platform defaults.
- With "reduce motion" on, changes happen instantly.

## Accessibility

- Every icon button has a label, and every state is announced: selected, on, recording, paused.
- Reading order follows the visual order. Arabic text is marked right to left.
- Nothing depends on color, sound, or a gesture alone. Swipe actions also exist as buttons.
- Test with TalkBack, VoiceOver, 200% text, and both light and dark themes before asking for review.

## Writing

- Short, friendly, and respectful Indonesian, with an English translation in `l10n`.
- Buttons say what happens: "Mulai setoran", not "OK".
- Never blame or shame people about missed fasts or mistakes.
- Screens with automatic checks say that the result is a practice aid and does not replace talaqqi.

## Changing the design

Open an issue with a before and after image for both platforms. After approval, update the token files, the images in `docs/images`, and this page in both languages in the same pull request.
