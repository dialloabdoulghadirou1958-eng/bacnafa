import 'package:material_ui/material_ui.dart';

/// BacNafa « Émeraude » — vocabulaire de mouvement.
///
/// Trois principes (ui-ux-pro-max, motion) :
///   1. Entrées décelérées, sorties rapides.
///   2. Une durée par distance, jamais une seule durée partout.
///   3. Respect systématique de `MediaQuery.disableAnimations`.
class AppMotion {
  AppMotion._();

  // ── Durées ────────────────────────────────────────────────────────────
  static const Duration instant = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration base = Duration(milliseconds: 260);
  static const Duration slow = Duration(milliseconds: 420);
  static const Duration slowest = Duration(milliseconds: 640);

  /// Seule animation ambiante tolérée (halo du splash, discret).
  static const Duration ambient = Duration(milliseconds: 2200);

  // ── Courbes ───────────────────────────────────────────────────────────
  /// Entrées « matériel » : accélération douce, arrivée franche.
  static const Curve emphasizedDecelerate = Cubic(0.05, 0.7, 0.1, 1.0);

  /// Sorties : plus rapides que les entrées.
  static const Curve emphasizedAccelerate = Cubic(0.3, 0.0, 0.8, 0.15);

  static const Curve standardDecelerate = Curves.easeOutCubic;
  static const Curve standard = Curves.easeInOut;

  /// Pop contrôlé (sélection de réponse, pastille active).
  static const Curve bouncy = Curves.easeOutBack;

  static const Curve spring = Curves.elasticOut;
}
