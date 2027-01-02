import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:janari/ui/core/themes/ios_colors.dart';
import 'package:janari/ui/core/themes/ios_typography.dart';
import 'package:janari/ui/core/themes/material_typography.dart';
import 'package:janari/ui/core/themes/prayer_palette.dart';
import 'package:janari/ui/core/themes/prayer_theme.dart';
import 'package:material_ui/material_ui.dart';

typedef Json = Map<String, Object?>;

void main() {
  Json read(String name) =>
      jsonDecode(File('design/tokens/$name.json').readAsStringSync()) as Json;

  String hex(Color color) {
    final value = color.toARGB32().toRadixString(16).toUpperCase();
    return '#${value.substring(2)}';
  }

  Map<String, Color> colorsOf(PrayerPalette palette) => {
    'primary': palette.primary,
    'onPrimary': palette.onPrimary,
    'primaryContainer': palette.primaryContainer,
    'onPrimaryContainer': palette.onPrimaryContainer,
    'secondaryContainer': palette.secondaryContainer,
    'onSecondaryContainer': palette.onSecondaryContainer,
    'surface': palette.surface,
    'surfaceContainerLow': palette.surfaceContainerLow,
    'surfaceContainer': palette.surfaceContainer,
    'surfaceContainerHighest': palette.surfaceContainerHighest,
    'onSurface': palette.onSurface,
    'onSurfaceVariant': palette.onSurfaceVariant,
    'outline': palette.outline,
    'outlineVariant': palette.outlineVariant,
    'sun': palette.sun,
    'error': palette.error,
    'onError': palette.onError,
    'errorContainer': palette.errorContainer,
    'onErrorContainer': palette.onErrorContainer,
    'reviewMark': palette.reviewMark,
    'reviewMarkContainer': palette.reviewMarkContainer,
    'onReviewMarkContainer': palette.onReviewMarkContainer,
  };

  Map<String, Color> iosColorsOf(IosColors colors) => {
    'groupedBackground': colors.groupedBackground,
    'group': colors.group,
    'label': colors.label,
    'secondaryLabel': colors.secondaryLabel,
    'switchOn': colors.switchOn,
  };

  void expectStyle(TextStyle style, TextStyle? emphasized, Json token) {
    expect(style.fontSize, token['size']);
    expect(
      style.height! * style.fontSize!,
      closeTo(token['lineHeight']! as num, 0.001),
    );
    expect(style.fontWeight!.value, token['weight']);
    expect(style.letterSpacing, token['tracking']);
    expect(emphasized?.fontWeight!.value, token['emphasizedWeight']);
  }

  test('prayer colors match the tokens', () {
    final themes = read('colors')['themes']! as Json;

    expect(PrayerTheme.values.map((theme) => theme.name), themes.keys);
    for (final theme in PrayerTheme.values) {
      expect({
        'brightness': theme.brightness.name,
        for (final MapEntry(:key, :value) in colorsOf(theme.palette).entries)
          key: hex(value),
      }, themes[theme.name]);
    }
  });

  test('iOS colors match the tokens', () {
    final tokens = read('colors')['ios']! as Json;

    for (final brightness in Brightness.values) {
      final colors = iosColorsOf(IosColors.of(brightness));
      expect(
        colors.map((key, value) => MapEntry(key, hex(value))),
        tokens[brightness.name],
      );
    }
  });

  test('Android text styles match the tokens', () {
    final tokens = read('typography')['android']! as Json..remove('fontFamily');
    const text = materialTextTheme;
    final styles = {
      'headlineMedium': (text.headlineMedium!, text.headlineMediumEmphasized),
      'titleLarge': (text.titleLarge!, text.titleLargeEmphasized),
      'titleMedium': (text.titleMedium!, text.titleMediumEmphasized),
      'titleSmall': (text.titleSmall!, text.titleSmallEmphasized),
      'bodyLarge': (text.bodyLarge!, text.bodyLargeEmphasized),
      'bodyMedium': (text.bodyMedium!, text.bodyMediumEmphasized),
      'bodySmall': (text.bodySmall!, text.bodySmallEmphasized),
      'labelLarge': (text.labelLarge!, text.labelLargeEmphasized),
      'labelMedium': (text.labelMedium!, text.labelMediumEmphasized),
    };

    expect(styles.keys, tokens.keys);
    for (final MapEntry(:key, value: (style, emphasized)) in styles.entries) {
      expectStyle(style, emphasized, tokens[key]! as Json);
    }
  });

  test('iOS text styles match the tokens', () {
    final tokens = read('typography')['ios']! as Json..remove('fontFamily');
    const styles = {
      'pageTitle': IosTypography.pageTitle,
      'keyFigure': IosTypography.keyFigure,
      'headline': IosTypography.headline,
      'body': IosTypography.body,
      'supporting': IosTypography.supporting,
      'note': IosTypography.note,
      'smallLabel': IosTypography.smallLabel,
      'tabLabel': IosTypography.tabLabel,
    };

    expect(styles.keys, tokens.keys);
    for (final MapEntry(:key, :value) in styles.entries) {
      expectStyle(value, null, tokens[key]! as Json);
    }
  });
}
