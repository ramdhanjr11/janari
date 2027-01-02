import 'package:flutter/widgets.dart';

/// The grouped system backgrounds and labels of the iOS screens.
class IosColors {
  const IosColors({
    required this.groupedBackground,
    required this.group,
    required this.label,
    required this.secondaryLabel,
    required this.switchOn,
  });

  factory IosColors.of(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;

  static const light = IosColors(
    groupedBackground: Color(0xFFF2F2F7),
    group: Color(0xFFFFFFFF),
    label: Color(0xFF000000),
    secondaryLabel: Color(0xFF5F5F66),
    switchOn: Color(0xFF34C759),
  );

  static const dark = IosColors(
    groupedBackground: Color(0xFF000000),
    group: Color(0xFF1C1C1E),
    label: Color(0xFFFFFFFF),
    secondaryLabel: Color(0xFFA1A1A8),
    switchOn: Color(0xFF30D158),
  );

  final Color groupedBackground;
  final Color group;
  final Color label;
  final Color secondaryLabel;
  final Color switchOn;
}
