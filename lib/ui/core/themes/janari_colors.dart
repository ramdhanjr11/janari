import 'package:janari/ui/core/themes/prayer_palette.dart';
import 'package:material_ui/material_ui.dart';

/// Color roles that Material does not have.
@immutable
class JanariColors extends ThemeExtension<JanariColors> {
  const JanariColors({
    required this.sun,
    required this.reviewMark,
    required this.reviewMarkContainer,
    required this.onReviewMarkContainer,
  });

  JanariColors.from(PrayerPalette palette)
    : sun = palette.sun,
      reviewMark = palette.reviewMark,
      reviewMarkContainer = palette.reviewMarkContainer,
      onReviewMarkContainer = palette.onReviewMarkContainer;

  /// The sun and moon on the home screen.
  final Color sun;

  /// Words that need checking. Never use it for anything else.
  final Color reviewMark;
  final Color reviewMarkContainer;
  final Color onReviewMarkContainer;

  @override
  JanariColors copyWith({
    Color? sun,
    Color? reviewMark,
    Color? reviewMarkContainer,
    Color? onReviewMarkContainer,
  }) => JanariColors(
    sun: sun ?? this.sun,
    reviewMark: reviewMark ?? this.reviewMark,
    reviewMarkContainer: reviewMarkContainer ?? this.reviewMarkContainer,
    onReviewMarkContainer: onReviewMarkContainer ?? this.onReviewMarkContainer,
  );

  @override
  JanariColors lerp(JanariColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return JanariColors(
      sun: mix(sun, other.sun),
      reviewMark: mix(reviewMark, other.reviewMark),
      reviewMarkContainer: mix(reviewMarkContainer, other.reviewMarkContainer),
      onReviewMarkContainer: mix(
        onReviewMarkContainer,
        other.onReviewMarkContainer,
      ),
    );
  }
}
