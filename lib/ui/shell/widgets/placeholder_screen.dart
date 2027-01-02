import 'package:janari/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Stands in for a section until its own issue builds the screen.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({required this.titleOf, super.key});

  final String Function(AppLocalizations) titleOf;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(titleOf(context.l10n))));
  }
}
