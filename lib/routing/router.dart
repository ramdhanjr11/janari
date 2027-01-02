import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:janari/routing/routes.dart';
import 'package:janari/ui/shell/widgets/app_shell.dart';
import 'package:janari/ui/shell/widgets/placeholder_screen.dart';

/// Builds the router. Each main tab keeps its own navigation stack.
GoRouter createRouter({String initialLocation = Routes.home}) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => AppShell(shell: shell),
      branches: [
        _tab(
          Routes.home,
          PlaceholderScreen(
            materialTitle: (l10n) => l10n.tabHome,
            cupertinoTitle: (l10n) => l10n.tabToday,
          ),
        ),
        _tab(
          Routes.memorization,
          PlaceholderScreen(materialTitle: (l10n) => l10n.tabMemorization),
        ),
        _tab(
          Routes.tadarus,
          PlaceholderScreen(materialTitle: (l10n) => l10n.tabTadarus),
        ),
        _tab(
          Routes.fasting,
          PlaceholderScreen(materialTitle: (l10n) => l10n.tabFasting),
        ),
      ],
    ),
  ],
);

StatefulShellBranch _tab(String path, Widget screen) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (context, state) => screen)],
);
