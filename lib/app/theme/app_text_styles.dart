import 'package:material_ui/material_ui.dart';

/// Échelle typographique BacNafa.
///
/// Outfit structure les titres et les libellés ; Work Sans facilite la lecture
/// des contenus pédagogiques. Les couleurs héritent du thème actif afin de
/// rester lisibles en mode clair comme en mode sombre.
class AppTextStyles {
  AppTextStyles._();

  static const String headingFamily = 'Outfit';
  static const String bodyFamily = 'Work Sans';
  static const String sansFamily = 'Outfit';
  static const String family = sansFamily;

  static const TextStyle displayLarge = TextStyle(
    fontFamily: headingFamily,
    fontSize: 36,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.8,
    height: 1.08,
  );
  static const TextStyle displayMedium = TextStyle(
    fontFamily: headingFamily,
    fontSize: 30,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.6,
    height: 1.12,
  );
  static const TextStyle displaySmall = TextStyle(
    fontFamily: headingFamily,
    fontSize: 26,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    height: 1.16,
  );
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: headingFamily,
    fontSize: 23,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.25,
    height: 1.22,
  );
  static const TextStyle headlineSmall = TextStyle(
    fontFamily: headingFamily,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.15,
    height: 1.25,
  );
  static const TextStyle titleLarge = TextStyle(
    fontFamily: sansFamily,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
    height: 1.3,
  );
  static const TextStyle titleMedium = TextStyle(
    fontFamily: sansFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
    height: 1.35,
  );
  static const TextStyle titleSmall = TextStyle(
    fontFamily: sansFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.35,
  );
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.55,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.05,
    height: 1.5,
  );
  static const TextStyle bodySmall = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 12.5,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.05,
    height: 1.45,
  );
  static const TextStyle labelLarge = TextStyle(
    fontFamily: sansFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 1.35,
  );
  static const TextStyle labelMedium = TextStyle(
    fontFamily: sansFamily,
    fontSize: 12.5,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 1.35,
  );
  static const TextStyle labelSmall = TextStyle(
    fontFamily: sansFamily,
    fontSize: 11.5,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.15,
    height: 1.3,
  );
  static const TextStyle eyebrow = TextStyle(
    fontFamily: sansFamily,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.25,
    height: 1.25,
  );
  static const TextStyle buttonText = TextStyle(
    fontFamily: sansFamily,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.1,
    height: 1.1,
  );
  static const TextStyle tabLabel = TextStyle(
    fontFamily: sansFamily,
    fontSize: 11.5,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.05,
    height: 1.2,
  );
  static const TextStyle caption = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 11.5,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.05,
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
