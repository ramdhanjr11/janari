import 'package:flutter_test/flutter_test.dart';
import 'package:janari/main.dart';
import 'package:material_ui/material_ui.dart';

import '../../testing/locale.dart';

void main() {
  setUp(useIndonesian);

  testWidgets('opens home and reaches the four main tabs', (tester) async {
    await tester.pumpWidget(const JanariApp());
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'Beranda'), findsOneWidget);

    for (final tab in ['Hafalan', 'Tadarus', 'Puasa', 'Beranda']) {
      await tester.tap(find.widgetWithText(NavigationDestination, tab));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppBar, tab), findsOneWidget);
    }
  });
}
