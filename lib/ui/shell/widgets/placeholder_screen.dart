import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:janari/l10n/l10n.dart';
import 'package:janari/ui/core/ui/adaptive_view.dart';
import 'package:material_ui/material_ui.dart';

/// Stands in for a section until its own issue builds the screen.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({
    required this.materialTitle,
    this.cupertinoTitle,
    super.key,
  });

  final String Function(AppLocalizations) materialTitle;

  /// The title on iOS, when it differs.
  final String Function(AppLocalizations)? cupertinoTitle;

  @override
  Widget build(BuildContext context) {
    return AdaptiveView(
      material: (context) =>
          Scaffold(appBar: AppBar(title: Text(materialTitle(context.l10n)))),
      cupertino: (context) => CupertinoPageScaffold(
        child: CustomScrollView(
          slivers: [
            CupertinoSliverNavigationBar(
              largeTitle: Text((cupertinoTitle ?? materialTitle)(context.l10n)),
            ),
          ],
        ),
      ),
    );
  }
}
