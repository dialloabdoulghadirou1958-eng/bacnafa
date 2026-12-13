import 'package:material_ui/material_ui.dart';

/// BacNafa « Papier académique » — design tokens sémantiques.
///
/// Direction artistique : un cahier d'étude premium. Fond crème chaud,
/// encre noire, accent orange brûlé unique. Bordures et ombres franches
/// plutôt que dégradés et halos. Contrastes AA vérifiés sur crème.
class AppColors {
  AppColors._();

  // ── Primaire : orange brûlé ─────────────────────────────────────────────
  static const Color primary = Color(0xFFE85D1A);
  static const Color primaryDeep = Color(0xFFB33F0E);
  static const Color primaryStrong = Color(0xFFF0702A);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFFDEBD7);
  static const Color onPrimaryContainer = Color(0xFF6E2B07);

  // ── Secondaire : encre ──────────────────────────────────────────────────
  static const Color secondary = Color(0xFF17130C);

  // ── Accent : même orange brûlé (alias historique) ───────────────────────
  static const Color accent = Color(0xFFE85D1A);
  static const Color accentDeep = Color(0xFFB33F0E);
  static const Color onAccent = Color(0xFFFFFFFF);
  static const Color accentContainer = Color(0xFFFDEBD7);
  static const Color onAccentContainer = Color(0xFF6E2B07);

  // ── États ───────────────────────────────────────────────────────────────
  static const Color success = Color(0xFF1E7A4C);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFDDF0E2);
  static const Color onSuccessContainer = Color(0xFF0C3B22);

  static const Color error = Color(0xFFB3261E);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFBE3DE);
  static const Color onErrorContainer = Color(0xFF5F130E);

  static const Color warning = Color(0xFFB45309);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFFBEBD2);
  static const Color onWarningContainer = Color(0xFF5C3203);

  /// Vert olive informationnel (statistiques, badges neutres).
  static const Color info = Color(0xFF0F766E);

  /// Étoile / favoris : orange ambré, distinct du CTA.
  static const Color star = Color(0xFFE8891A);

  // ── Encres (thème clair) ────────────────────────────────────────────────
  static const Color ink = Color(0xFF17130C);
  static const Color inkSoft = Color(0xFF4A4234);
  static const Color inkMuted = Color(0xFF7A6F5C);
  static const Color inkDisabled = Color(0xFFB8AD98);

  // ── Surfaces papier (thème clair) ───────────────────────────────────────
  static const Color surface = Color(0xFFFFFDF7);
  static const Color background = Color(0xFFFAF4E8);
  static const Color surfaceContainerLow = Color(0xFFFAF4E8);
  static const Color surfaceContainer = Color(0xFFF1E9D7);
  static const Color surfaceContainerHigh = Color(0xFFE7DCC4);
  static const Color surfaceContainerHighest = Color(0xFFDCCFB2);
  static const Color surfaceGlow = Color(0xFFFFF7EA);

  // ── Bordures ────────────────────────────────────────────────────────────
  static const Color borderSubtle = Color(0xFFE0D5B8);
  static const Color borderMedium = Color(0xFFA99B7C);
  static const Color borderStrong = Color(0xFF17130C);

  // ── Dégradés « encre » (cartes pleines, moments clés) ───────────────────
  static const Color heroDeep = Color(0xFF17130C);
  static const Color heroMiddle = Color(0xFF241D12);
  static const Color heroEnd = Color(0xFF3A2E1C);
  static const Color heroTitle = Color(0xFFF3C98B);

  static ColorScheme get lightColorScheme => const ColorScheme.light(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: onPrimary,
    primaryContainer: primaryContainer,
    onPrimaryContainer: onPrimaryContainer,
    secondary: secondary,
    onSecondary: Color(0xFFFAF4E8),
    secondaryContainer: Color(0xFFECE3CC),
    onSecondaryContainer: ink,
    tertiary: accent,
    onTertiary: onAccent,
    tertiaryContainer: accentContainer,
    onTertiaryContainer: onAccentContainer,
    error: error,
    onError: onError,
    errorContainer: errorContainer,
    onErrorContainer: onErrorContainer,
    surface: surface,
    onSurface: ink,
    surfaceDim: Color(0xFFF3ECDA),
    surfaceBright: Color(0xFFFFFDF7),
    surfaceContainerLowest: surface,
    surfaceContainerLow: surfaceContainerLow,
    surfaceContainer: surfaceContainer,
    surfaceContainerHigh: surfaceContainerHigh,
    surfaceContainerHighest: surfaceContainerHighest,
    onSurfaceVariant: inkSoft,
    outline: borderMedium,
    outlineVariant: borderSubtle,
    shadow: ink,
  );

  static ColorScheme get darkColorScheme => const ColorScheme.dark(
    brightness: Brightness.dark,
    primary: Color(0xFFFF7A33),
    onPrimary: Color(0xFF2A1200),
    primaryContainer: Color(0xFF5A2A0E),
    onPrimaryContainer: Color(0xFFFDEBD7),
    secondary: Color(0xFFE9DFC8),
    onSecondary: Color(0xFF241D12),
    secondaryContainer: Color(0xFF3A2E1C),
    onSecondaryContainer: Color(0xFFF5EEDD),
    tertiary: Color(0xFFFF8A3D),
    onTertiary: Color(0xFF2A1200),
    tertiaryContainer: Color(0xFF5A2A0E),
    onTertiaryContainer: Color(0xFFFDEBD7),
    error: Color(0xFFF08A80),
    onError: Color(0xFF450A0A),
    errorContainer: Color(0xFF7F1D1D),
    onErrorContainer: Color(0xFFFEE2E2),
    surface: Color(0xFF1F1A13),
    onSurface: Color(0xFFF5EEDD),
    surfaceDim: Color(0xFF17130C),
    surfaceBright: Color(0xFF2A2318),
    surfaceContainerLowest: Color(0xFF17130C),
    surfaceContainerLow: Color(0xFF1F1A13),
    surfaceContainer: Color(0xFF2A2318),
    surfaceContainerHigh: Color(0xFF362C1E),
    surfaceContainerHighest: Color(0xFF443824),
    onSurfaceVariant: Color(0xFFD8CBAF),
    outline: Color(0xFF8A7B5F),
    outlineVariant: Color(0xFF3B3222),
    shadow: Color(0xFF000000),
  );
}

/// Tokens sémantiques résolus selon le thème actif (clair ou sombre).
class AppPalette {
  final Brightness brightness;
  final ColorScheme scheme;

  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textDisabled;

  final Color borderSubtle;
  final Color borderMedium;

  final Color surface;
  final Color surfaceContainer;
  final Color surfaceContainerLow;
  final Color surfaceContainerHigh;
  final Color surfaceGlow;
  final Color background;

  final Color primary;
  final Color primaryDeep;
  final Color primaryStrong;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;

  final Color accent;
  final Color accentDeep;
  final Color onAccent;
  final Color accentContainer;
  final Color onAccentContainer;

  final Color success;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color error;
  final Color errorContainer;
  final Color onErrorContainer;
  final Color warning;
  final Color warningContainer;
  final Color onWarningContainer;
  final Color info;

  final Color star;

  final Color heroDeep;
  final Color heroMiddle;
  final Color heroEnd;
  final Color heroTitle;

  const AppPalette({
    required this.brightness,
    required this.scheme,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textDisabled,
    required this.borderSubtle,
    required this.borderMedium,
    required this.surface,
    required this.surfaceContainer,
    required this.surfaceContainerLow,
    required this.surfaceContainerHigh,
    required this.surfaceGlow,
    required this.background,
    required this.primary,
    required this.primaryDeep,
    required this.primaryStrong,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.accent,
    required this.accentDeep,
    required this.onAccent,
    required this.accentContainer,
    required this.onAccentContainer,
    required this.success,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.error,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.warning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.info,
    required this.star,
    required this.heroDeep,
    required this.heroMiddle,
    required this.heroEnd,
    required this.heroTitle,
  });

  static const AppPalette light = AppPalette(
    brightness: Brightness.light,
    scheme: ColorScheme.light(),
    textPrimary: AppColors.ink,
    textSecondary: AppColors.inkSoft,
    textTertiary: AppColors.inkMuted,
    textDisabled: AppColors.inkDisabled,
    borderSubtle: AppColors.borderSubtle,
    borderMedium: AppColors.borderMedium,
    surface: AppColors.surface,
    surfaceContainer: AppColors.surfaceContainer,
    surfaceContainerLow: AppColors.surfaceContainerLow,
    surfaceContainerHigh: AppColors.surfaceContainerHigh,
    surfaceGlow: AppColors.surfaceGlow,
    background: AppColors.background,
    primary: AppColors.primary,
    primaryDeep: AppColors.primaryDeep,
    primaryStrong: AppColors.primaryStrong,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppColors.primaryContainer,
    onPrimaryContainer: AppColors.onPrimaryContainer,
    accent: AppColors.accent,
    accentDeep: AppColors.accentDeep,
    onAccent: AppColors.onAccent,
    accentContainer: AppColors.accentContainer,
    onAccentContainer: AppColors.onAccentContainer,
    success: AppColors.success,
    successContainer: AppColors.successContainer,
    onSuccessContainer: AppColors.onSuccessContainer,
    error: AppColors.error,
    errorContainer: AppColors.errorContainer,
    onErrorContainer: AppColors.onErrorContainer,
    warning: AppColors.warning,
    warningContainer: AppColors.warningContainer,
    onWarningContainer: AppColors.onWarningContainer,
    info: AppColors.info,
    star: AppColors.star,
    heroDeep: AppColors.heroDeep,
    heroMiddle: AppColors.heroMiddle,
    heroEnd: AppColors.heroEnd,
    heroTitle: AppColors.heroTitle,
  );

  static const AppPalette dark = AppPalette(
    brightness: Brightness.dark,
    scheme: ColorScheme.dark(),
    textPrimary: Color(0xFFF5EEDD),
    textSecondary: Color(0xFFD8CBAF),
    textTertiary: Color(0xFFA99B7C),
    textDisabled: Color(0xFF6E6350),
    borderSubtle: Color(0xFF3B3222),
    borderMedium: Color(0xFF57492E),
    surface: Color(0xFF1F1A13),
    surfaceContainer: Color(0xFF2A2318),
    surfaceContainerLow: Color(0xFF1F1A13),
    surfaceContainerHigh: Color(0xFF362C1E),
    surfaceGlow: Color(0xFF241D12),
    background: Color(0xFF14110C),
    primary: Color(0xFFFF7A33),
    primaryDeep: Color(0xFFFFA25E),
    primaryStrong: Color(0xFFFF8A3D),
    onPrimary: Color(0xFF2A1200),
    primaryContainer: Color(0xFF5A2A0E),
    onPrimaryContainer: Color(0xFFFDEBD7),
    accent: Color(0xFFFF7A33),
    accentDeep: Color(0xFFFFA25E),
    onAccent: Color(0xFF2A1200),
    accentContainer: Color(0xFF5A2A0E),
    onAccentContainer: Color(0xFFFDEBD7),
    success: Color(0xFF4CC38A),
    successContainer: Color(0xFF14532D),
    onSuccessContainer: Color(0xFFDDF0E2),
    error: Color(0xFFF08A80),
    errorContainer: Color(0xFF7F1D1D),
    onErrorContainer: Color(0xFFFEE2E2),
    warning: Color(0xFFF0B35E),
    warningContainer: Color(0xFF5C3203),
    onWarningContainer: Color(0xFFFBEBD2),
    info: Color(0xFF3DBDB4),
    star: Color(0xFFF0A53E),
    heroDeep: Color(0xFF0E0B07),
    heroMiddle: Color(0xFF1F1A13),
    heroEnd: Color(0xFF2A2318),
    heroTitle: Color(0xFFF3C98B),
  );

  static AppPalette fromBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
}

extension AppPaletteX on BuildContext {
  AppPalette get colors => AppPalette.fromBrightness(Theme.of(this).brightness);
}
