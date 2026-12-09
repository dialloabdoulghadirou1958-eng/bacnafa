import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';

/// BacNafa « Nova » — échelle typographique.
///
/// Pairing « Geometric Modern » (ui-ux-pro-max) :
/// - **Outfit** : titres, chiffres, boutons — géométrique, jeune, affirmé.
/// - **Work Sans** : textes courants — très lisible en longues sessions.
///
/// Les deux polices sont des TTF variables bundlées (100 % hors ligne) ;
/// Flutter applique l'axe `wght` pour chaque [TextStyle.fontWeight].
class AppTextStyles {
  AppTextStyles._();

  static const String _heading = 'Outfit';
  static const String _body = 'Work Sans';

  // ── Display — moments d'accueil et de célébration ─────────────────────
  static const TextStyle displayLarge = TextStyle(
    fontFamily: _heading,
    fontSize: 36,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -1.0,
    height: 1.08,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: _heading,
    fontSize: 30,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.8,
    height: 1.12,
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: _heading,
    fontSize: 25,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
    height: 1.16,
  );

  // ── Headlines — titres de pages et de sections majeures ───────────────
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: _heading,
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.4,
    height: 1.2,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontFamily: _heading,
    fontSize: 19,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: -0.2,
    height: 1.25,
  );

  // ── Titles — cartes, listes, composants ───────────────────────────────
  static const TextStyle titleLarge = TextStyle(
    fontFamily: _heading,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: -0.2,
    height: 1.3,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: _heading,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: -0.1,
    height: 1.35,
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: _heading,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: 0.0,
    height: 1.35,
  );

  // ── Body — Work Sans, lecture confortable ─────────────────────────────
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: _body,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    letterSpacing: 0.0,
    height: 1.55,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _body,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    letterSpacing: 0.1,
    height: 1.55,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: _body,
    fontSize: 12.5,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
    letterSpacing: 0.15,
    height: 1.5,
  );

  // ── Labels — badges, métadonnées ──────────────────────────────────────
  static const TextStyle labelLarge = TextStyle(
    fontFamily: _body,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
    letterSpacing: 0.1,
    height: 1.35,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: _body,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    letterSpacing: 0.3,
    height: 1.35,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: _body,
    fontSize: 10.5,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    letterSpacing: 0.5,
    height: 1.3,
  );

  // ── Boutons — Outfit, lisible et affirmé ──────────────────────────────
  static const TextStyle buttonText = TextStyle(
    fontFamily: _heading,
    fontSize: 15.5,
    fontWeight: FontWeight.w600,
    color: AppColors.onPrimary,
    letterSpacing: 0.2,
    height: 1.0,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: _body,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
    letterSpacing: 0.2,
    height: 1.4,
  );

  static TextTheme get textTheme => const TextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    displaySmall: displaySmall,
    headlineLarge: headlineLarge,
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
  );
}
