import 'dart:math';
import 'dart:ui';

/// The WCAG contrast ratio between two opaque colors.
double contrast(Color a, Color b) {
  final first = a.computeLuminance();
  final second = b.computeLuminance();
  return (max(first, second) + 0.05) / (min(first, second) + 0.05);
}
