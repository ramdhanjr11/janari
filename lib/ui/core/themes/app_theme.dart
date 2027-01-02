import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:janari/ui/core/themes/ios_colors.dart';
import 'package:janari/ui/core/themes/ios_typography.dart';
import 'package:janari/ui/core/themes/janari_colors.dart';
import 'package:janari/ui/core/themes/material_typography.dart';
import 'package:janari/ui/core/themes/prayer_palette.dart';
import 'package:janari/ui/core/themes/prayer_theme.dart';
import 'package:material_ui/material_ui.dart';

/// How long one prayer theme fades into the next.
const _fade = Duration(milliseconds: 600);

/// The fade between themes, or none when the phone asks for less motion.
Duration themeFade(BuildContext context) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false
    ? Duration.zero
    : _fade;

/// Builds the Material theme, and the Cupertino theme inside it.
ThemeData buildTheme(PrayerTheme theme) {
  final palette = theme.palette;
  final scheme = _colorScheme(palette);
  final text = materialTextTheme.apply(
    bodyColor: scheme.onSurface,
    displayColor: scheme.onSurface,
  );
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    textTheme: text,
    extensions: [JanariColors.from(palette)],
    cupertinoOverrideTheme: buildCupertinoTheme(theme),
    appBarTheme: AppBarTheme(
      toolbarHeight: 64,
      scrolledUnderElevation: 0,
      backgroundColor: scheme.surface,
      titleTextStyle: text.titleLargeEmphasized,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: scheme.surfaceContainer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(textStyle: text.labelLargeEmphasized),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 80,
      elevation: 0,
      backgroundColor: scheme.surfaceContainer,
      indicatorColor: scheme.secondaryContainer,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? text.labelMediumEmphasized!.copyWith(color: scheme.onSurface)
            : text.labelMedium!.copyWith(color: scheme.onSurfaceVariant),
      ),
    ),
  );
}

/// iOS keeps its system backgrounds. Only the accent follows the prayer.
CupertinoThemeData buildCupertinoTheme(PrayerTheme theme) {
  final palette = theme.palette;
  final colors = IosColors.of(theme.brightness);
  return CupertinoThemeData(
    brightness: theme.brightness,
    primaryColor: palette.primary,
    primaryContrastingColor: palette.onPrimary,
    scaffoldBackgroundColor: colors.groupedBackground,
    textTheme: CupertinoTextThemeData(
      primaryColor: palette.primary,
      textStyle: IosTypography.body.copyWith(color: colors.label),
      navTitleTextStyle: IosTypography.headline.copyWith(color: colors.label),
      navLargeTitleTextStyle: IosTypography.pageTitle.copyWith(
        color: colors.label,
      ),
      tabLabelTextStyle: IosTypography.tabLabel,
    ),
  );
}

/// The design has no secondary or tertiary color, so those follow primary.
ColorScheme _colorScheme(PrayerPalette palette) => ColorScheme(
  brightness: palette.brightness,
  primary: palette.primary,
  onPrimary: palette.onPrimary,
  primaryContainer: palette.primaryContainer,
  onPrimaryContainer: palette.onPrimaryContainer,
  secondary: palette.primary,
  onSecondary: palette.onPrimary,
  secondaryContainer: palette.secondaryContainer,
  onSecondaryContainer: palette.onSecondaryContainer,
  surface: palette.surface,
  onSurface: palette.onSurface,
  onSurfaceVariant: palette.onSurfaceVariant,
  surfaceContainerLowest: palette.surface,
  surfaceContainerLow: palette.surfaceContainerLow,
  surfaceContainer: palette.surfaceContainer,
  surfaceContainerHigh: palette.surfaceContainerHighest,
  surfaceContainerHighest: palette.surfaceContainerHighest,
  outline: palette.outline,
  outlineVariant: palette.outlineVariant,
  error: palette.error,
  onError: palette.onError,
  errorContainer: palette.errorContainer,
  onErrorContainer: palette.onErrorContainer,
  inverseSurface: palette.onSurface,
  onInverseSurface: palette.surface,
  inversePrimary: palette.primaryContainer,
);
