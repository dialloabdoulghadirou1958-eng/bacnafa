import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';

/// BacNafa « Émeraude » — échelle typographique.
///
/// **Plus Jakarta Sans** (variable, OFL 1.1, 100 % hors ligne) : une
/// grotesque géométrique-humaniste, jeune et chaleureuse, excellente
/// lisibilité en lecture longue comme en gros titres. Une seule famille
/// pour une identité unifiée ; la hiérarchie vient des graisses et tailles.
class AppTextStyles {
  AppTextStyles._();

  static const String family = 'Plus Jakarta Sans';

  // ── Display — accueil, célébration, splash ────────────────────────────
  static const TextStyle displayLarge = TextStyle(
    fontFamily: family,
    fontSize: 34,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
    letterSpacing: -0.9,
    height: 1.08,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: family,
    fontSize: 28,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
    letterSpacing: -0.7,
    height: 1.12,
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: family,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -0.5,
    height: 1.16,
  );

  // ── Headlines — titres de pages / sections majeures ───────────────────
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: family,
    fontSize: 21,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -0.3,
    height: 1.22,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontFamily: family,
    fontSize: 18.5,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -0.2,
    height: 1.26,
  );

  // ── Titles — cartes, listes, composants ───────────────────────────────
  static const TextStyle titleLarge = TextStyle(
    fontFamily: family,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -0.2,
    height: 1.3,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: family,
    fontSize: 15.5,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
    letterSpacing: -0.1,
    height: 1.35,
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
    letterSpacing: 0.0,
    height: 1.35,
  );

  // ── Body — lecture confortable, longues sessions ──────────────────────
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: family,
    fontSize: 15.5,
    fontWeight: FontWeight.w400,
    color: AppColors.ink,
    letterSpacing: 0.0,
    height: 1.6,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.inkSoft,
    letterSpacing: 0.1,
    height: 1.55,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: family,
    fontSize: 12.5,
    fontWeight: FontWeight.w400,
    color: AppColors.inkMuted,
    letterSpacing: 0.15,
    height: 1.5,
  );

  // ── Labels — badges, métadonnées, sur-titres ──────────────────────────
  static const TextStyle labelLarge = TextStyle(
    fontFamily: family,
    fontSize: 13.5,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryDeep,
    letterSpacing: 0.1,
    height: 1.35,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.inkSoft,
    letterSpacing: 0.2,
    height: 1.35,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.inkMuted,
    letterSpacing: 0.5,
    height: 1.3,
  );

  /// Sur-titre en capitales (eyebrow) — signature visuelle Émeraude.
  static const TextStyle eyebrow = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryDeep,
    letterSpacing: 1.1,
    height: 1.2,
  );

  // ── Boutons ────────────────────────────────────────────────────────────
  static const TextStyle buttonText = TextStyle(
    fontFamily: family,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.onPrimary,
    letterSpacing: 0.15,
    height: 1.0,
  );

  static const TextStyle tabLabel = TextStyle(
    fontFamily: family,
    fontSize: 11.5,
    fontWeight: FontWeight.w600,
    color: AppColors.inkMuted,
    letterSpacing: 0.1,
    height: 1.2,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: family,
    fontSize: 11.5,
    fontWeight: FontWeight.w400,
    color: AppColors.inkMuted,
    letterSpacing: 0.2,
    height: 1.45,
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
