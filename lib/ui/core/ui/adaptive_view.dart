import 'package:material_ui/material_ui.dart';

/// Shows the Cupertino view on iOS and the Material view everywhere else.
///
/// This is the only place that checks the platform.
class AdaptiveView extends StatelessWidget {
  const AdaptiveView({
    required this.material,
    required this.cupertino,
    super.key,
  });

  final WidgetBuilder material;
  final WidgetBuilder cupertino;

  @override
  Widget build(BuildContext context) {
    final isIos = Theme.of(context).platform == TargetPlatform.iOS;
    return isIos ? cupertino(context) : material(context);
  }
}
