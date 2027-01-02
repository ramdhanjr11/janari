import 'package:go_router/go_router.dart';
import 'package:janari/l10n/l10n.dart';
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
        _tab(Routes.home, (l10n) => l10n.tabHome),
        _tab(Routes.memorization, (l10n) => l10n.tabMemorization),
        _tab(Routes.tadarus, (l10n) => l10n.tabTadarus),
        _tab(Routes.fasting, (l10n) => l10n.tabFasting),
      ],
    ),
  ],
);

StatefulShellBranch _tab(
  String path,
  String Function(AppLocalizations) titleOf,
) => StatefulShellBranch(
  routes: [
    GoRoute(
      path: path,
      builder: (context, state) => PlaceholderScreen(titleOf: titleOf),
    ),
  ],
);
