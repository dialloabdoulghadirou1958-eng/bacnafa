import 'package:material_ui/material_ui.dart';

/// Ombres noires très légères pour séparer les surfaces sans ajouter de couleur.
class AppShadows {
  AppShadows._();

  static const List<BoxShadow> none = [];

  static const List<BoxShadow> subtle = [
    BoxShadow(
      color: Color(0x10000000),
      blurRadius: 14,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> soft = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 22,
      offset: Offset(0, 7),
    ),
  ];

  static const List<BoxShadow> medium = [
    BoxShadow(
      color: Color(0x18000000),
      blurRadius: 28,
      offset: Offset(0, 10),
    ),
  ];

  static List<BoxShadow> glow(Color color, {double alpha = 0.12}) => [
    BoxShadow(
      color: const Color(0xFF000000).withValues(alpha: alpha),
      blurRadius: 20,
      offset: const Offset(0, 6),
    ),
  ];

  static const List<BoxShadow> bar = [
    BoxShadow(
      color: Color(0x0D000000),
      blurRadius: 18,
      offset: Offset(0, -4),
    ),
  ];
}
