import 'package:material_ui/material_ui.dart';

/// Ombres douces et discrètes qui séparent les surfaces sans contour dur.
class AppShadows {
  AppShadows._();

  static const List<BoxShadow> none = [];

  static const List<BoxShadow> subtle = [
    BoxShadow(
      color: Color(0x120E1628),
      blurRadius: 14,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> soft = [
    BoxShadow(
      color: Color(0x160E1628),
      blurRadius: 22,
      offset: Offset(0, 7),
    ),
  ];

  static const List<BoxShadow> medium = [
    BoxShadow(
      color: Color(0x1A0E1628),
      blurRadius: 28,
      offset: Offset(0, 10),
    ),
  ];

  static List<BoxShadow> glow(Color color, {double alpha = 0.14}) => [
    BoxShadow(
      color: color.withValues(alpha: alpha),
      blurRadius: 20,
      offset: const Offset(0, 6),
    ),
  ];

  static const List<BoxShadow> bar = [
    BoxShadow(
      color: Color(0x100E1628),
      blurRadius: 18,
      offset: Offset(0, -4),
    ),
  ];
}
