import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:janari/l10n/l10n.dart';

/// The main navigation on iOS.
class CupertinoShell extends StatelessWidget {
  const CupertinoShell({
    required this.currentIndex,
    required this.onSelected,
    required this.child,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onSelected;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tabBar = CupertinoTabBar(
      currentIndex: currentIndex,
      onTap: onSelected,
      items: [
        BottomNavigationBarItem(
          icon: const Icon(CupertinoIcons.house_fill),
          label: l10n.tabToday,
        ),
        BottomNavigationBarItem(
          icon: const Icon(CupertinoIcons.mic_fill),
          label: l10n.tabMemorization,
        ),
        BottomNavigationBarItem(
          icon: const Icon(CupertinoIcons.book_fill),
          label: l10n.tabTadarus,
        ),
        BottomNavigationBarItem(
          icon: const Icon(CupertinoIcons.moon_fill),
          label: l10n.tabFasting,
        ),
      ],
    );
    final media = MediaQuery.of(context);
    final barHeight = tabBar.preferredSize.height + media.viewPadding.bottom;
    return Stack(
      children: [
        // Content scrolls behind the bar, but can always end above it.
        MediaQuery(
          data: media.copyWith(
            padding: media.padding.copyWith(bottom: barHeight),
          ),
          child: child,
        ),
        Align(alignment: Alignment.bottomCenter, child: tabBar),
      ],
    );
  }
}
