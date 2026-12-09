import 'package:material_ui/material_ui.dart';

/// BacNafa « Nova » palette — design tokens sémantiques.
///
/// Identité : indigo vivant (savoir, focus) + violet (ambition) +
/// orange énergie (motivation). Chaque token a une fonction précise.
///
/// Architecture à 3 couches (design-system skill) :
///   primitives (valeurs brutes) → sémantique (AppPalette) → composants.
///
/// Les valeurs statiques ci-dessous sont les primitives du thème clair ;
/// utiliser `context.colors` pour des tokens résolus selon le thème actif.
class AppColors {
  AppColors._();

  // ── Primaire : indigo vivant ──────────────────────────────────────────
  static const Color primary = Color(0xFF4F46E5);
  static const Color primaryHighlight = Color(0xFF6366F1);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFE0E7FF);
  static const Color onPrimaryContainer = Color(0xFF312E81);
  static const Color primaryLight = primaryContainer;

  // ── Secondaire : violet ambition ──────────────────────────────────────
  static const Color secondary = Color(0xFF7C3AED);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFEDE9FE);
  static const Color onSecondaryContainer = Color(0xFF4C1D95);

  // ── Tertiaire : orange énergie (accent, IA, motivation) ──────────────
  static const Color tertiary = Color(0xFFF97316);
  static const Color tertiaryStrong = Color(0xFFC2410C);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFFFEDD5);
  static const Color onTertiaryContainer = Color(0xFF7C2D12);
  static const Color aiAccent = tertiary;

  /// Dégradés immersifs pour les headers et moments clés.
  static const Color heroDeep = Color(0xFF1E1B4B);
  static const Color heroMiddle = Color(0xFF3730A3);
  static const Color heroEnd = Color(0xFF7C3AED);
  static const Color surfaceGlow = Color(0xFFF0F2FE);

  // ── États ─────────────────────────────────────────────────────────────
  static const Color error = Color(0xFFDC2626);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFEE2E2);
  static const Color onErrorContainer = Color(0xFF7F1D1D);

  static const Color success = Color(0xFF059669);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFD1FAE5);
  static const Color onSuccessContainer = Color(0xFF064E3B);

  static const Color warning = Color(0xFFD97706);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFFEF3C7);
  static const Color onWarningContainer = Color(0xFF78350F);

  // ── Surfaces (thème clair) ────────────────────────────────────────────
  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF191B33);
  static const Color surfaceVariant = Color(0xFFE6E9F8);
  static const Color onSurfaceVariant = Color(0xFF4E5677);
  static const Color background = surfaceContainerLow;

  static const Color surfaceDim = Color(0xFFEEF0F9);
  static const Color surfaceBright = Color(0xFFFCFDFF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF4F5FC);
  static const Color surfaceContainer = Color(0xFFEAECF7);
  static const Color surfaceContainerHigh = Color(0xFFDDE1F2);
  static const Color surfaceContainerHighest = Color(0xFFC9CFEA);

  static const Color onPrimaryFixed = Color(0xFF312E81);
  static const Color onSecondaryFixed = Color(0xFF4C1D95);
  static const Color outline = Color(0xFF9AA3C7);
  static const Color outlineVariant = Color(0xFFDFE2F2);
  static const Color outlineStrong = Color(0xFF6F78A2);

  // ── Textes ────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF191B33);
  static const Color textSecondary = Color(0xFF424A6B);
  static const Color textTertiary = Color(0xFF6C7599);
  static const Color textDisabled = Color(0xFFA0A7C4);

  // ── Teintes décoratives ───────────────────────────────────────────────
  static const Color tintBlue = Color(0xFFE0E7FF);
  static const Color tintGreen = Color(0xFFD1FAE5);
  static const Color tintOrange = Color(0xFFFFEDD5);
  static const Color tintPurple = Color(0xFFEDE9FE);

  static const Color borderSubtle = Color(0xFFE4E7F6);
  static const Color borderMedium = Color(0xFFC9CFEA);
  static const Color borderStrong = Color(0xFF9AA3C7);

  static ColorScheme get lightColorScheme => ColorScheme.light(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: onPrimary,
    primaryContainer: primaryContainer,
    onPrimaryContainer: onPrimaryContainer,
    secondary: secondary,
    onSecondary: onSecondary,
    secondaryContainer: secondaryContainer,
    onSecondaryContainer: onSecondaryContainer,
    tertiary: tertiary,
    onTertiary: onTertiary,
    tertiaryContainer: tertiaryContainer,
    onTertiaryContainer: onTertiaryContainer,
    error: error,
    onError: onError,
    errorContainer: errorContainer,
    onErrorContainer: onErrorContainer,
    surface: surface,
    onSurface: onSurface,
    surfaceDim: surfaceDim,
    surfaceBright: surfaceBright,
    surfaceContainerLowest: surfaceContainerLowest,
    surfaceContainerLow: surfaceContainerLow,
    surfaceContainer: surfaceContainer,
    surfaceContainerHigh: surfaceContainerHigh,
    surfaceContainerHighest: surfaceContainerHighest,
    onSurfaceVariant: onSurfaceVariant,
    outline: outline,
    outlineVariant: outlineVariant,
    shadow: Colors.black.withValues(alpha: 0.10),
  );

  static ColorScheme get darkColorScheme => const ColorScheme.dark(
    brightness: Brightness.dark,
    primary: Color(0xFFA5B4FC),
    onPrimary: Color(0xFF1E1B4B),
    primaryContainer: Color(0xFF3730A3),
    onPrimaryContainer: Color(0xFFE0E7FF),
    secondary: Color(0xFFC4B5FD),
    onSecondary: Color(0xFF2E1065),
    secondaryContainer: Color(0xFF4C1D95),
    onSecondaryContainer: Color(0xFFEDE9FE),
    tertiary: Color(0xFFFB923C),
    onTertiary: Color(0xFF431407),
    tertiaryContainer: Color(0xFF9A3412),
    onTertiaryContainer: Color(0xFFFFEDD5),
    error: Color(0xFFF87171),
    onError: Color(0xFF450A0A),
    errorContainer: Color(0xFF7F1D1D),
    onErrorContainer: Color(0xFFFEE2E2),
    surface: Color(0xFF14162B),
    onSurface: Color(0xFFEDEFFC),
    surfaceDim: Color(0xFF0E1024),
    surfaceBright: Color(0xFF20234A),
    surfaceContainerLowest: Color(0xFF0E1024),
    surfaceContainerLow: Color(0xFF151832),
    surfaceContainer: Color(0xFF1A1D3B),
    surfaceContainerHigh: Color(0xFF20234A),
    surfaceContainerHighest: Color(0xFF2A2E5C),
    onSurfaceVariant: Color(0xFFB4BADC),
    outline: Color(0xFF8A92BC),
    outlineVariant: Color(0xFF3B3F6B),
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

  // Textes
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
  final Color surfaceGlow;
  final Color background;

  // Dégradés immersifs
  final Color heroDeep;
  final Color heroMiddle;
  final Color heroEnd;
  final Color heroTitle;

  // Accent « énergie »
  final Color accent;
  final Color onAccent;
  final Color accentContainer;
  final Color onAccentContainer;

  // Étoile / favoris
  final Color star;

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
    required this.surfaceGlow,
    required this.background,
    required this.heroDeep,
    required this.heroMiddle,
    required this.heroEnd,
    required this.heroTitle,
    required this.accent,
    required this.onAccent,
    required this.accentContainer,
    required this.onAccentContainer,
    required this.star,
  });

  static const AppPalette light = AppPalette(
    brightness: Brightness.light,
    scheme: ColorScheme.light(),
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    textTertiary: AppColors.textTertiary,
    textDisabled: AppColors.textDisabled,
    borderSubtle: AppColors.borderSubtle,
    borderMedium: AppColors.borderMedium,
    borderStrong: AppColors.borderStrong,
    surface: AppColors.surface,
    surfaceContainer: AppColors.surfaceContainer,
    surfaceGlow: AppColors.surfaceGlow,
    background: AppColors.background,
    heroDeep: AppColors.heroDeep,
    heroMiddle: AppColors.heroMiddle,
    heroEnd: AppColors.heroEnd,
    heroTitle: Color(0xFFC7D2FE),
    accent: AppColors.tertiary,
    onAccent: AppColors.onTertiary,
    accentContainer: AppColors.tertiaryContainer,
    onAccentContainer: AppColors.onTertiaryContainer,
    star: Color(0xFFF59E0B),
  );

  static const AppPalette dark = AppPalette(
    brightness: Brightness.dark,
    scheme: ColorScheme.dark(),
    textPrimary: Color(0xFFEDEFFC),
    textSecondary: Color(0xFFC3C9E8),
    textTertiary: Color(0xFF9AA2CC),
    textDisabled: Color(0xFF6A719C),
    borderSubtle: Color(0xFF2C3056),
    borderMedium: Color(0xFF3B3F6B),
    borderStrong: Color(0xFF565C8C),
    surface: Color(0xFF1A1D3B),
    surfaceContainer: Color(0xFF20234A),
    surfaceGlow: Color(0xFF191C38),
    background: Color(0xFF0E1024),
    heroDeep: Color(0xFF0E1030),
    heroMiddle: Color(0xFF312E81),
    heroEnd: Color(0xFF6D28D9),
    heroTitle: Color(0xFFC7D2FE),
    accent: Color(0xFFFB923C),
    onAccent: Color(0xFF431407),
    accentContainer: Color(0xFF9A3412),
    onAccentContainer: Color(0xFFFFEDD5),
    star: Color(0xFFFBBF24),
  );

  factory AppPalette.fromBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
}

extension AppPaletteX on BuildContext {
  /// Palette sémantique du thème actif.
  AppPalette get colors =>
      AppPalette.fromBrightness(Theme.of(this).brightness);
}
