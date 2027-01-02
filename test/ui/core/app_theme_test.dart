import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:janari/main.dart';
import 'package:janari/ui/core/themes/app_theme.dart';
import 'package:janari/ui/core/themes/ios_colors.dart';
import 'package:janari/ui/core/themes/janari_colors.dart';
import 'package:janari/ui/core/themes/prayer_theme.dart';
import 'package:material_ui/material_ui.dart';

import '../../../testing/contrast.dart';

void main() {
  for (final theme in PrayerTheme.values) {
    test('${theme.name} keeps text readable', () {
      final data = buildTheme(theme);
      final colors = data.colorScheme;
      final extra = data.extension<JanariColors>()!;
      final surfaces = [
        colors.surface,
        colors.surfaceContainerLow,
        colors.surfaceContainer,
        colors.surfaceContainerHighest,
      ];
      final pairs = [
        (colors.onPrimary, colors.primary),
        (colors.onPrimaryContainer, colors.primaryContainer),
        (colors.onSecondaryContainer, colors.secondaryContainer),
        (colors.onError, colors.error),
        (colors.onErrorContainer, colors.errorContainer),
        (extra.onReviewMarkContainer, extra.reviewMarkContainer),
        (colors.primary, colors.surface),
        (colors.error, colors.surface),
        (extra.reviewMark, colors.surface),
        for (final surface in surfaces) ...[
          (colors.onSurface, surface),
          (colors.onSurfaceVariant, surface),
        ],
      ];
      for (final (text, background) in pairs) {
        expect(
          contrast(text, background),
          greaterThanOrEqualTo(4.5),
          reason: '$text on $background',
        );
      }
    });

    test('${theme.name} keeps iOS text readable', () {
      final accent = buildCupertinoTheme(theme).primaryColor;
      final colors = IosColors.of(theme.brightness);
      for (final background in [colors.groupedBackground, colors.group]) {
        for (final text in [colors.label, colors.secondaryLabel, accent]) {
          expect(
            contrast(text, background),
            greaterThanOrEqualTo(4.5),
            reason: '$text on $background',
          );
        }
      }
    });
  }

  for (final (reduceMotion, fade) in [
    (false, const Duration(milliseconds: 600)),
    (true, Duration.zero),
  ]) {
    testWidgets('fades in $fade when reduce motion is $reduceMotion', (
      tester,
    ) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          FakeAccessibilityFeatures(disableAnimations: reduceMotion);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
      await tester.pumpWidget(const JanariApp());

      final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(app.themeAnimationDuration, fade);
    });
  }

  testWidgets('Cupertino widgets get the accent of the prayer', (tester) async {
    late CupertinoThemeData cupertino;
    await tester.pumpWidget(
      MaterialApp(
        theme: buildTheme(PrayerTheme.maghrib),
        home: Builder(
          builder: (context) {
            cupertino = CupertinoTheme.of(context);
            return const SizedBox();
          },
        ),
      ),
    );

    expect(cupertino.primaryColor, PrayerTheme.maghrib.palette.primary);
  });
}
