import 'package:material_ui/material_ui.dart';

/// BacNafa — design tokens sémantiques du système visuel modernisé.
///
/// Direction artistique : expérience d'étude contemporaine, claire et accessible.
/// Indigo pour guider l'apprentissage, turquoise pour les accents, surfaces
/// neutres et hiérarchie visuelle douce. Vérifier les contrastes sur chaque écran.
class AppColors {
  AppColors._();

  // ── Primaire : orange brûlé ─────────────────────────────────────────────
  static const Color primary = Color(0xFF4056B5);
  static const Color primaryDeep = Color(0xFF293B8F);
  static const Color primaryStrong = Color(0xFF5C6BC0);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFE8EAF6);
  static const Color onPrimaryContainer = Color(0xFF1A237E);

  // ── Secondaire : encre ──────────────────────────────────────────────────
  static const Color secondary = Color(0xFF344054);

  // ── Accent : même orange brûlé (alias historique) ───────────────────────
  static const Color accent = Color(0xFF0F9D8A);
  static const Color accentDeep = Color(0xFF087F70);
  static const Color onAccent = Color(0xFFFFFFFF);
  static const Color accentContainer = Color(0xFFD5F5EF);
  static const Color onAccentContainer = Color(0xFF064E45);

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
  static const Color info = Color(0xFF2563EB);

  /// Étoile / favoris : orange ambré, distinct du CTA.
  static const Color star = Color(0xFFD97706);

  // ── Encres (thème clair) ────────────────────────────────────────────────
  static const Color ink = Color(0xFF182230);
  static const Color inkSoft = Color(0xFF475467);
  static const Color inkMuted = Color(0xFF667085);
  static const Color inkDisabled = Color(0xFF98A2B3);

  // ── Surfaces papier (thème clair) ───────────────────────────────────────
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF7F8FC);
  static const Color surfaceContainerLow = Color(0xFFF7F8FC);
  static const Color surfaceContainer = Color(0xFFF2F4F7);
  static const Color surfaceContainerHigh = Color(0xFFEAECF0);
  static const Color surfaceContainerHighest = Color(0xFFD0D5DD);
  static const Color surfaceGlow = Color(0xFFEEF2FF);

  // ── Bordures ────────────────────────────────────────────────────────────
  static const Color borderSubtle = Color(0xFFEAECF0);
  static const Color borderMedium = Color(0xFFD0D5DD);
  static const Color borderStrong = Color(0xFF344054);

  // ── Dégradés « encre » (cartes pleines, moments clés) ───────────────────
  static const Color heroDeep = Color(0xFF1E2A5A);
  static const Color heroMiddle = Color(0xFF283C7A);
  static const Color heroEnd = Color(0xFF4056B5);
  static const Color heroTitle = Color(0xFFE8EAF6);

  static ColorScheme get lightColorScheme => const ColorScheme.light(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: onPrimary,
    primaryContainer: primaryContainer,
    onPrimaryContainer: onPrimaryContainer,
    secondary: secondary,
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFEAECF0),
    onSecondaryContainer: Color(0xFF182230),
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
    surfaceDim: Color(0xFFF2F4F7),
    surfaceBright: Color(0xFFFFFFFF),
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
    primary: Color(0xFFA5B4FC),
    onPrimary: Color(0xFF1B245C),
    primaryContainer: Color(0xFF303F85),
    onPrimaryContainer: Color(0xFFE0E7FF),
    secondary: Color(0xFFD0D5DD),
    onSecondary: Color(0xFF1D2939),
    secondaryContainer: Color(0xFF344054),
    onSecondaryContainer: Color(0xFFF2F4F7),
    tertiary: Color(0xFF5EEAD4),
    onTertiary: Color(0xFF003A33),
    tertiaryContainer: Color(0xFF064E45),
    onTertiaryContainer: Color(0xFFCCFBF1),
    error: Color(0xFFF08A80),
    onError: Color(0xFF450A0A),
    errorContainer: Color(0xFF7F1D1D),
    onErrorContainer: Color(0xFFFEE2E2),
    surface: Color(0xFF101828),
    onSurface: Color(0xFFF2F4F7),
    surfaceDim: Color(0xFF0C1220),
    surfaceBright: Color(0xFF28344A),
    surfaceContainerLowest: Color(0xFF0C1220),
    surfaceContainerLow: Color(0xFF101828),
    surfaceContainer: Color(0xFF1D2939),
    surfaceContainerHigh: Color(0xFF28344A),
    surfaceContainerHighest: Color(0xFF344054),
    onSurfaceVariant: Color(0xFFD0D5DD),
    outline: Color(0xFF667085),
    outlineVariant: Color(0xFF344054),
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
    textPrimary: Color(0xFFF2F4F7),
    textSecondary: Color(0xFFD0D5DD),
    textTertiary: Color(0xFF98A2B3),
    textDisabled: Color(0xFF667085),
    borderSubtle: Color(0xFF344054),
    borderMedium: Color(0xFF475467),
    surface: Color(0xFF101828),
    surfaceContainer: Color(0xFF1D2939),
    surfaceContainerLow: Color(0xFF101828),
    surfaceContainerHigh: Color(0xFF28344A),
    surfaceGlow: Color(0xFF1B245C),
    background: Color(0xFF0C1220),
    primary: Color(0xFFA5B4FC),
    primaryDeep: Color(0xFFC7D2FE),
    primaryStrong: Color(0xFF818CF8),
    onPrimary: Color(0xFF1B245C),
    primaryContainer: Color(0xFF303F85),
    onPrimaryContainer: Color(0xFFE0E7FF),
    accent: Color(0xFF5EEAD4),
    accentDeep: Color(0xFF2DD4BF),
    onAccent: Color(0xFF003A33),
    accentContainer: Color(0xFF064E45),
    onAccentContainer: Color(0xFFCCFBF1),
    success: Color(0xFF4CC38A),
    successContainer: Color(0xFF14532D),
    onSuccessContainer: Color(0xFFDDF0E2),
    error: Color(0xFFF08A80),
    errorContainer: Color(0xFF7F1D1D),
    onErrorContainer: Color(0xFFFEE2E2),
    warning: Color(0xFFF0B35E),
    warningContainer: Color(0xFF5C3203),
    onWarningContainer: Color(0xFFFBEBD2),
    info: Color(0xFF60A5FA),
    star: Color(0xFFFBBF24),
    heroDeep: Color(0xFF0C1220),
    heroMiddle: Color(0xFF1E2A5A),
    heroEnd: Color(0xFF283C7A),
    heroTitle: Color(0xFFE0E7FF),
  );

  static AppPalette fromBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
}

extension AppPaletteX on BuildContext {
  AppPalette get colors => AppPalette.fromBrightness(Theme.of(this).brightness);
}
