import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:janari/main.dart';

import '../../testing/locale.dart';

void main() {
  for (final (language, tab) in [
    ('id', 'Beranda'),
    ('en', 'Home'),
    ('de', 'Beranda'),
  ]) {
    testWidgets('a phone in "$language" shows "$tab"', (tester) async {
      useLocale(Locale(language));
      await tester.pumpWidget(const JanariApp());
      await tester.pumpAndSettle();

      expect(find.text(tab), findsWidgets);
    });
  }
}
