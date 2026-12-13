import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';

/// BacNafa « Papier académique » — échelle typographique.
///
/// Titres en **Playfair Display** (serif éditorial, variable bundlé),
/// texte courant **Work Sans**, boutons/libellés **Outfit**.
class AppTextStyles {
  AppTextStyles._();

  static const String headingFamily = 'Playfair Display';
  static const String bodyFamily = 'Work Sans';
  static const String sansFamily = 'Outfit';

  /// Alias historique (= famille des boutons).
  static const String family = sansFamily;

  static const TextStyle displayLarge = TextStyle(
    fontFamily: headingFamily,
    fontSize: 36,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
    letterSpacing: -0.6,
    height: 1.05,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: headingFamily,
    fontSize: 29,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
    letterSpacing: -0.5,
    height: 1.1,
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: headingFamily,
    fontSize: 25,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -0.3,
    height: 1.15,
  );

  static const TextStyle headlineLarge = TextStyle(
    fontFamily: headingFamily,
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -0.2,
    height: 1.2,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontFamily: headingFamily,
    fontSize: 19,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -0.1,
    height: 1.25,
  );

  static const TextStyle titleLarge = TextStyle(
    fontFamily: sansFamily,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -0.2,
    height: 1.3,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: sansFamily,
    fontSize: 15.5,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
    letterSpacing: -0.1,
    height: 1.35,
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: sansFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
    letterSpacing: 0.0,
    height: 1.35,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 15.5,
    fontWeight: FontWeight.w400,
    color: AppColors.ink,
    letterSpacing: 0.0,
    height: 1.6,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.inkSoft,
    letterSpacing: 0.1,
    height: 1.55,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 12.5,
    fontWeight: FontWeight.w400,
    color: AppColors.inkMuted,
    letterSpacing: 0.15,
    height: 1.5,
  );

  static const TextStyle labelLarge = TextStyle(
    fontFamily: sansFamily,
    fontSize: 13.5,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryDeep,
    letterSpacing: 0.1,
    height: 1.35,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: sansFamily,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.inkSoft,
    letterSpacing: 0.2,
    height: 1.35,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: sansFamily,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    color: AppColors.inkMuted,
    letterSpacing: 0.3,
    height: 1.3,
  );

  /// Sur-titre capitales — signature « cahier » : orange brûlé espacé.
  static const TextStyle eyebrow = TextStyle(
    fontFamily: sansFamily,
    fontSize: 11,
    fontWeight: FontWeight.w800,
    color: AppColors.primaryDeep,
    letterSpacing: 1.6,
    height: 1.2,
  );

  static const TextStyle buttonText = TextStyle(
    fontFamily: sansFamily,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.onPrimary,
    letterSpacing: 0.2,
    height: 1.0,
  );

  static const TextStyle tabLabel = TextStyle(
    fontFamily: sansFamily,
    fontSize: 11.5,
    fontWeight: FontWeight.w600,
    color: AppColors.inkMuted,
    letterSpacing: 0.1,
    height: 1.2,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: bodyFamily,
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
