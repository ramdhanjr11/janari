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
        _tab(Routes.home, 'Beranda'),
        _tab(Routes.memorization, 'Hafalan'),
        _tab(Routes.tadarus, 'Tadarus'),
        _tab(Routes.fasting, 'Puasa'),
      ],
    ),
  ],
);

StatefulShellBranch _tab(String path, String title) => StatefulShellBranch(
  routes: [
    GoRoute(
      path: path,
      builder: (context, state) => PlaceholderScreen(title: title),
    ),
  ],
);
