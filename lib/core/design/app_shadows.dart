import 'package:material_ui/material_ui.dart';

/// BacNafa « Papier académique » — ombres franches décalées (blur nul),
/// comme l'ombre portée d'une fiche posée sur le bureau.
class AppShadows {
  AppShadows._();

  static const List<BoxShadow> none = [];

  static const List<BoxShadow> subtle = [
    BoxShadow(color: Color(0xFF17130C), blurRadius: 0, offset: Offset(3, 3)),
  ];

  static const List<BoxShadow> soft = [
    BoxShadow(color: Color(0xFF17130C), blurRadius: 0, offset: Offset(4, 4)),
  ];

  static const List<BoxShadow> medium = [
    BoxShadow(color: Color(0xFF17130C), blurRadius: 0, offset: Offset(5, 5)),
  ];

  /// Ombre franche teintée pour les moments clés (CTA, logo).
  static List<BoxShadow> glow(Color color, {double alpha = 0.28}) => [
    BoxShadow(
      color: color.withValues(alpha: alpha),
      blurRadius: 0,
      offset: const Offset(4, 4),
    ),
  ];

  static const List<BoxShadow> bar = [
    BoxShadow(color: Color(0xFF17130C), blurRadius: 0, offset: Offset(0, -3)),
  ];
}
