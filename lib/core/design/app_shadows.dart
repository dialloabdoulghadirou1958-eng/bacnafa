import 'package:material_ui/material_ui.dart';

/// BacNafa « Nova » — ombres.
///
/// Ombres ambiantes teintées indigo (jamais de gris pur), du plus subtil
/// au plus élevé. Une seule couche sauf pour [premium].
class AppShadows {
  AppShadows._();

  static const Color _ink = Color(0xFF191B33);

  static List<BoxShadow> get none => [];

  static List<BoxShadow> get subtle => [
    BoxShadow(
      color: _ink.withValues(alpha: 0.06),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> get soft => [
    BoxShadow(
      color: _ink.withValues(alpha: 0.08),
      blurRadius: 16,
      offset: const Offset(0, 6),
      spreadRadius: -4,
    ),
  ];

  static List<BoxShadow> get medium => [
    BoxShadow(
      color: _ink.withValues(alpha: 0.10),
      blurRadius: 22,
      offset: const Offset(0, 10),
      spreadRadius: -6,
    ),
  ];

  static List<BoxShadow> get elevated => [
    BoxShadow(
      color: _ink.withValues(alpha: 0.12),
      blurRadius: 30,
      offset: const Offset(0, 14),
      spreadRadius: -8,
    ),
  ];

  static List<BoxShadow> get premium => [
    BoxShadow(
      color: _ink.withValues(alpha: 0.12),
      blurRadius: 40,
      offset: const Offset(0, 20),
      spreadRadius: -10,
    ),
    BoxShadow(
      color: _ink.withValues(alpha: 0.05),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  /// Halo coloré pour les éléments porteurs de la couleur de marque
  /// (cartes primaires, FAB). Ombre douce et diffuse, jamais dure.
  static List<BoxShadow> glow(Color color, {double alpha = 0.28}) => [
    BoxShadow(
      color: color.withValues(alpha: alpha),
      blurRadius: 22,
      offset: const Offset(0, 8),
      spreadRadius: -6,
    ),
  ];
}
