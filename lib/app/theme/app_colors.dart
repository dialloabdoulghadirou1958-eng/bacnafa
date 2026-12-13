import 'package:material_ui/material_ui.dart';

/// BacNafa « Émeraude » — design tokens sémantiques.
///
/// Direction artistique : le vert émeraude (croissance, savoir, focus)
/// porté par un encre profonde et réchauffé par un ambre solaire.
/// Pensé pour de longues sessions de révision : fond papier menthe,
/// contrastes AA, aucune saturation agressive.
///
/// Architecture à 3 couches (design-system skill) :
///   primitives (AppEmerald) → sémantique (AppPalette) → composants.
///
/// Les valeurs statiques sont les primitives du thème clair ;
/// utiliser `context.colors` pour des tokens résolus selon le thème actif.
class AppColors {
  AppColors._();

  // ── Primaire : émeraude ───────────────────────────────────────────────
  static const Color primary = Color(0xFF0D9488);
  static const Color primaryDeep = Color(0xFF0F766E);
  static const Color primaryStrong = Color(0xFF14B8A6);
  static const Color onPrimary = Color(0xFF042F2E);
  static const Color primaryContainer = Color(0xFFCFF2EA);
  static const Color onPrimaryContainer = Color(0xFF0B4F48);

  // ── Accent : ambre solaire (motivation, CTA secondaire, favoris) ─────
  static const Color accent = Color(0xFFD97706);
  static const Color accentDeep = Color(0xFFB45309);
  static const Color onAccent = Color(0xFF2A1503);
  static const Color accentContainer = Color(0xFFFBEED6);
  static const Color onAccentContainer = Color(0xFF713F12);

  // ── États ─────────────────────────────────────────────────────────────
  static const Color success = Color(0xFF16A34A);
  static const Color onSuccess = Color(0xFF03190A);
  static const Color successContainer = Color(0xFFDDF3E4);
  static const Color onSuccessContainer = Color(0xFF14532D);

  static const Color error = Color(0xFFDC2626);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFDE5E3);
  static const Color onErrorContainer = Color(0xFF7F1D1D);

  static const Color warning = Color(0xFFB45309);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFFBEBC9);
  static const Color onWarningContainer = Color(0xFF78350F);

  /// Cyan informationnel (statistiques, badges neutres).
  static const Color info = Color(0xFF0891B2);

  /// Étoile / favoris.
  static const Color star = Color(0xFFF59E0B);

  // ── Encres (thème clair) ──────────────────────────────────────────────
  static const Color ink = Color(0xFF0B2926);
  static const Color inkSoft = Color(0xFF33544E);
  static const Color inkMuted = Color(0xFF5F7E77);
  static const Color inkDisabled = Color(0xFF93ABA5);

  // ── Surfaces papier (thème clair) ─────────────────────────────────────
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF2F8F6);
  static const Color surfaceContainerLow = Color(0xFFF7FBFA);
  static const Color surfaceContainer = Color(0xFFEDF4F2);
  static const Color surfaceContainerHigh = Color(0xFFE3EEEB);
  static const Color surfaceContainerHighest = Color(0xFFD6E4E0);
  static const Color surfaceGlow = Color(0xFFEAF7F3);

  // ── Bordures ──────────────────────────────────────────────────────────
  static const Color borderSubtle = Color(0xFFE0EAE7);
  static const Color borderMedium = Color(0xFFCBDCD7);
  static const Color borderStrong = Color(0xFFA8BFB9);

  // ── Dégradés immersifs (headers, moments clés) ────────────────────────
  static const Color heroDeep = Color(0xFF05332F);
  static const Color heroMiddle = Color(0xFF0B5A52);
  static const Color heroEnd = Color(0xFF0F766E);
  static const Color heroTitle = Color(0xFFAEEFE6);

  static ColorScheme get lightColorScheme => const ColorScheme.light(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: onPrimary,
    primaryContainer: primaryContainer,
    onPrimaryContainer: onPrimaryContainer,
    secondary: primaryDeep,
    onSecondary: onPrimary,
    secondaryContainer: primaryContainer,
    onSecondaryContainer: onPrimaryContainer,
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
    surfaceDim: Color(0xFFE3EEEB),
    surfaceBright: Color(0xFFF7FBFA),
    surfaceContainerLowest: surface,
    surfaceContainerLow: surfaceContainerLow,
    surfaceContainer: surfaceContainer,
    surfaceContainerHigh: surfaceContainerHigh,
    surfaceContainerHighest: surfaceContainerHighest,
    onSurfaceVariant: inkSoft,
    outline: borderStrong,
    outlineVariant: borderSubtle,
    shadow: Color(0xFF0B2926),
  );

  static ColorScheme get darkColorScheme => const ColorScheme.dark(
    brightness: Brightness.dark,
    primary: Color(0xFF2DD4BF),
    onPrimary: Color(0xFF04211F),
    primaryContainer: Color(0xFF0E5049),
    onPrimaryContainer: Color(0xFFC9F3EC),
    secondary: Color(0xFF14B8A6),
    onSecondary: Color(0xFF04211F),
    secondaryContainer: Color(0xFF0E5049),
    onSecondaryContainer: Color(0xFFC9F3EC),
    tertiary: Color(0xFFF5B13D),
    onTertiary: Color(0xFF2A1503),
    tertiaryContainer: Color(0xFF7A4A0C),
    onTertiaryContainer: Color(0xFFFBEED6),
    error: Color(0xFFF87171),
    onError: Color(0xFF450A0A),
    errorContainer: Color(0xFF7F1D1D),
    onErrorContainer: Color(0xFFFDE5E3),
    surface: Color(0xFF101E1B),
    onSurface: Color(0xFFE7F5F1),
    surfaceDim: Color(0xFF0B1513),
    surfaceBright: Color(0xFF213934),
    surfaceContainerLowest: Color(0xFF0B1513),
    surfaceContainerLow: Color(0xFF142421),
    surfaceContainer: Color(0xFF1A2E2A),
    surfaceContainerHigh: Color(0xFF213934),
    surfaceContainerHighest: Color(0xFF2B4741),
    onSurfaceVariant: Color(0xFFBFD5CF),
    outline: Color(0xFF486A62),
    outlineVariant: Color(0xFF1F3631),
    shadow: Color(0xFF000000),
  );
}

/// Tokens sémantiques résolus selon le thème actif (clair ou sombre).
///
/// Utilisation : `context.colors.textTertiary`, `context.colors.heroDeep`…
/// Garantit des contrastes corrects dans les deux thèmes (exigence M3).
class AppPalette {
  final Brightness brightness;
  final ColorScheme scheme;

  // Encres / textes
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textDisabled;

  // Bordures
  final Color borderSubtle;
  final Color borderMedium;
  final Color borderStrong;

  // Surfaces
  final Color surface;
  final Color surfaceContainer;
  final Color surfaceContainerLow;
  final Color surfaceContainerHigh;
  final Color surfaceGlow;
  final Color background;

  // Primaire
  final Color primary;
  final Color primaryDeep;
  final Color primaryStrong;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;

  // Accent « énergie »
  final Color accent;
  final Color accentDeep;
  final Color onAccent;
  final Color accentContainer;
  final Color onAccentContainer;

  // États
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

  // Étoile / favoris
  final Color star;

  // Dégradés immersifs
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
    required this.borderStrong,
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
    borderStrong: AppColors.borderStrong,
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
    textPrimary: Color(0xFFE7F5F1),
    textSecondary: Color(0xFFBFD5CF),
    textTertiary: Color(0xFF8FA8A2),
    textDisabled: Color(0xFF5E766F),
    borderSubtle: Color(0xFF1F3631),
    borderMedium: Color(0xFF2C4740),
    borderStrong: Color(0xFF486A62),
    surface: Color(0xFF142421),
    surfaceContainer: Color(0xFF1A2E2A),
    surfaceContainerLow: Color(0xFF0F1E1B),
    surfaceContainerHigh: Color(0xFF213934),
    surfaceGlow: Color(0xFF122220),
    background: Color(0xFF0B1513),
    primary: Color(0xFF2DD4BF),
    primaryDeep: Color(0xFF14B8A6),
    primaryStrong: Color(0xFF5EEAD4),
    onPrimary: Color(0xFF04211F),
    primaryContainer: Color(0xFF0E5049),
    onPrimaryContainer: Color(0xFFC9F3EC),
    accent: Color(0xFFF5B13D),
    accentDeep: Color(0xFFFBBF24),
    onAccent: Color(0xFF2A1503),
    accentContainer: Color(0xFF7A4A0C),
    onAccentContainer: Color(0xFFFBEED6),
    success: Color(0xFF4ADE80),
    successContainer: Color(0xFF14532D),
    onSuccessContainer: Color(0xFFDCFCE7),
    error: Color(0xFFF87171),
    errorContainer: Color(0xFF7F1D1D),
    onErrorContainer: Color(0xFFFDE5E3),
    warning: Color(0xFFFBBF24),
    warningContainer: Color(0xFF78350F),
    onWarningContainer: Color(0xFFFDEBC9),
    info: Color(0xFF22D3EE),
    star: Color(0xFFFBBF24),
    heroDeep: Color(0xFF06201D),
    heroMiddle: Color(0xFF0A3B35),
    heroEnd: Color(0xFF0E5049),
    heroTitle: Color(0xFFAEEFE6),
  );

  static AppPalette fromBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
}

extension AppPaletteX on BuildContext {
  /// Palette sémantique du thème actif.
  AppPalette get colors => AppPalette.fromBrightness(Theme.of(this).brightness);
}
