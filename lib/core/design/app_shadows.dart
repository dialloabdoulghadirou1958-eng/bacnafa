import 'package:material_ui/material_ui.dart';

/// BacNafa « Émeraude » — élévations. Profondeur discrète et teintée :
/// les cartes reposent surtout sur la bordure, l'ombre reste un appui.
class AppShadows {
  AppShadows._();

  static const List<BoxShadow> none = [];

  static const List<BoxShadow> subtle = [
    BoxShadow(
      color: Color(0x120B2926),
      blurRadius: 10,
      offset: Offset(0, 3),
      spreadRadius: -2,
    ),
  ];

  static const List<BoxShadow> soft = [
    BoxShadow(
      color: Color(0x160B2926),
      blurRadius: 18,
      offset: Offset(0, 8),
      spreadRadius: -6,
    ),
  ];

  static const List<BoxShadow> medium = [
    BoxShadow(
      color: Color(0x1A0B2926),
      blurRadius: 26,
      offset: Offset(0, 12),
      spreadRadius: -8,
    ),
  ];

  /// Halo émeraude pour les moments clés (CTA, logo).
  static List<BoxShadow> glow(Color color, {double alpha = 0.28}) => [
    BoxShadow(
      color: color.withValues(alpha: alpha),
      blurRadius: 24,
      offset: const Offset(0, 10),
      spreadRadius: -6,
    ),
  ];

  static const List<BoxShadow> bar = [
    BoxShadow(
      color: Color(0x140B2926),
      blurRadius: 22,
      offset: Offset(0, -6),
      spreadRadius: -8,
    ),
  ];
}
