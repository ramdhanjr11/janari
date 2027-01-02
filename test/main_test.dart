import 'package:flutter_test/flutter_test.dart';
import 'package:janari/main.dart';

void main() {
  testWidgets('opens and shows the app name', (tester) async {
    await tester.pumpWidget(const JanariApp());

    expect(find.text('Janari'), findsOneWidget);
  });
}
