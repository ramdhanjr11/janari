import 'package:flutter_test/flutter_test.dart';
import 'package:janari/ui/startup/widgets/startup_failure_app.dart';

import '../../../testing/locale.dart';

void main() {
  setUp(useIndonesian);

  testWidgets('deletes old records only after confirmation', (tester) async {
    var startedOver = 0;
    await tester.pumpWidget(
      StartupFailureApp(
        canStartOver: true,
        onRetry: () {},
        onStartOver: () => startedOver++,
      ),
    );

    await tester.tap(find.text('Mulai dari awal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(startedOver, 0);

    await tester.tap(find.text('Mulai dari awal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus catatan'));
    await tester.pumpAndSettle();
    expect(startedOver, 1);
  });

  testWidgets('offers only a retry while the records are safe', (tester) async {
    var retried = 0;
    await tester.pumpWidget(
      StartupFailureApp(
        canStartOver: false,
        onRetry: () => retried++,
        onStartOver: () {},
      ),
    );

    expect(find.text('Mulai dari awal'), findsNothing);
    await tester.tap(find.text('Coba lagi'));
    expect(retried, 1);
  });
}
