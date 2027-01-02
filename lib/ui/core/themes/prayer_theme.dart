import 'package:flutter/widgets.dart';
import 'package:janari/ui/core/themes/prayer_palette.dart';
import 'package:janari/ui/core/themes/prayer_palettes.dart';

/// The six themes that follow the day, in the order of the day.
enum PrayerTheme {
  janari(janariPalette),
  subuh(subuhPalette),
  dzuhur(dzuhurPalette),
  ashar(asharPalette),
  maghrib(maghribPalette),
  isya(isyaPalette);

  const PrayerTheme(this.palette);

  final PrayerPalette palette;

  Brightness get brightness => palette.brightness;
}
