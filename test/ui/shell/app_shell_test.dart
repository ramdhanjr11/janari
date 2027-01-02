import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:janari/l10n/l10n.dart';
import 'package:janari/ui/shell/widgets/app_shell.dart';
import 'package:material_ui/material_ui.dart';

import '../../../testing/locale.dart';

void main() {
  setUp(useIndonesian);

  final android = TargetPlatformVariant.only(TargetPlatform.android);
  final ios = TargetPlatformVariant.only(TargetPlatform.iOS);
  const both = TargetPlatformVariant({
    TargetPlatform.android,
    TargetPlatform.iOS,
  });

  Future<void> pumpShell(WidgetTester tester) async {
    final router = GoRouter(
      initialLocation: '/0',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, shell) => AppShell(shell: shell),
          branches: [
            for (var tab = 0; tab < 4; tab++)
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: '/$tab',
                    builder: (context, state) => ListView.builder(
                      itemCount: 50,
                      itemExtent: 100,
                      itemBuilder: (context, row) => Text('$tab-$row'),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('uses the Material navigation bar on Android', (tester) async {
    await pumpShell(tester);

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(CupertinoTabBar), findsNothing);
    expect(find.text('Beranda'), findsOneWidget);
  }, variant: android);

  testWidgets('uses the Cupertino tab bar on iOS', (tester) async {
    await pumpShell(tester);

    expect(find.byType(CupertinoTabBar), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text('Hari Ini'), findsOneWidget);
  }, variant: ios);

  testWidgets('keeps the scroll position of each tab', (tester) async {
    await pumpShell(tester);
    await tester.drag(find.byType(ListView), const Offset(0, -1000));
    await tester.pumpAndSettle();
    expect(find.text('0-0'), findsNothing);
    expect(find.text('0-12'), findsOneWidget);

    await tester.tap(find.text('Puasa'));
    await tester.pumpAndSettle();
    expect(find.text('3-0'), findsOneWidget);

    await tester.tap(
      find.text(
        defaultTargetPlatform == TargetPlatform.iOS ? 'Hari Ini' : 'Beranda',
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('0-0'), findsNothing);
    expect(find.text('0-12'), findsOneWidget);
  }, variant: both);

  testWidgets('announces the tab name and the active tab', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpShell(tester);

    Matcher tab({required bool isSelected}) =>
        isSemantics(isSelected: isSelected, hasTapAction: true);
    SemanticsFinder named(String name) =>
        find.semantics.byLabel(RegExp('^$name'));

    expect(named('Tadarus'), tab(isSelected: false));
    await tester.tap(find.text('Tadarus'));
    await tester.pumpAndSettle();
    expect(named('Tadarus'), tab(isSelected: true));
    expect(named('Puasa'), tab(isSelected: false));
    handle.dispose();
  }, variant: both);

  testWidgets('fits large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    tester.view
      ..physicalSize = const Size(360, 640)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpShell(tester);

    expect(tester.takeException(), isNull);
  }, variant: both);
}
