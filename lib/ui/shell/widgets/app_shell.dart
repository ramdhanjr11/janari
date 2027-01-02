import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:janari/ui/core/ui/adaptive_view.dart';
import 'package:janari/ui/shell/widgets/cupertino/cupertino_shell.dart';
import 'package:janari/ui/shell/widgets/material/material_shell.dart';

/// Shows the selected section above the main navigation.
class AppShell extends StatelessWidget {
  const AppShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    return AdaptiveView(
      material: (_) => MaterialShell(
        currentIndex: shell.currentIndex,
        onSelected: _select,
        child: shell,
      ),
      cupertino: (_) => CupertinoShell(
        currentIndex: shell.currentIndex,
        onSelected: _select,
        child: shell,
      ),
    );
  }

  /// Tapping the active tab again returns to the first page of that tab.
  void _select(int index) =>
      shell.goBranch(index, initialLocation: index == shell.currentIndex);
}
