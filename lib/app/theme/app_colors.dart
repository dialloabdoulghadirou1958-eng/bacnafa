import 'package:material_ui/material_ui.dart';

/// Palette monochrome BacNafa : fond blanc, texte noir et niveaux de gris.
///
/// Blanc pour les surfaces principales, noir pour les actions et les titres,
/// niveaux de gris réservés à la hiérarchie secondaire et aux séparateurs.
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF111111);
  static const Color primaryDeep = Color(0xFF000000);
  static const Color primaryStrong = Color(0xFF303030);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFF1F1F1);
  static const Color onPrimaryContainer = Color(0xFF111111);

  static const Color secondary = Color(0xFF424242);
  static const Color accent = Color(0xFF262626);
  static const Color accentDeep = Color(0xFF111111);
  static const Color onAccent = Color(0xFFFFFFFF);
  static const Color accentContainer = Color(0xFFEAEAEA);
  static const Color onAccentContainer = Color(0xFF171717);

  // Les états restent volontairement neutres pour respecter l'identité
  // monochrome ; leur libellé et leur icône les distinguent également.
  static const Color success = Color(0xFF222222);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFE8E8E8);
  static const Color onSuccessContainer = Color(0xFF111111);

  static const Color error = Color(0xFF111111);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFE7E7E7);
  static const Color onErrorContainer = Color(0xFF111111);

  static const Color warning = Color(0xFF333333);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFEDEDED);
  static const Color onWarningContainer = Color(0xFF171717);

  static const Color info = Color(0xFF525252);
  static const Color star = Color(0xFF171717);

  static const Color ink = Color(0xFF111111);
  static const Color inkSoft = Color(0xFF454545);
  static const Color inkMuted = Color(0xFF666666);
  static const Color inkDisabled = Color(0xFF8A8A8A);

  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFFAFAFA);
  static const Color surfaceContainer = Color(0xFFF5F5F5);
  static const Color surfaceContainerHigh = Color(0xFFEEEEEE);
  static const Color surfaceContainerHighest = Color(0xFFE5E5E5);
  static const Color surfaceGlow = Color(0xFFFAFAFA);

  static const Color borderSubtle = Color(0xFFE8E8E8);
  static const Color borderMedium = Color(0xFFD1D1D1);
  static const Color borderStrong = Color(0xFF222222);

  static const Color heroDeep = Color(0xFF111111);
  static const Color heroMiddle = Color(0xFF222222);
  static const Color heroEnd = Color(0xFF333333);
  static const Color heroTitle = Color(0xFFFFFFFF);

  static ColorScheme get lightColorScheme => const ColorScheme.light(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: onPrimary,
    primaryContainer: primaryContainer,
    onPrimaryContainer: onPrimaryContainer,
    secondary: secondary,
    onSecondary: onPrimary,
    secondaryContainer: surfaceContainerHigh,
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
    surfaceDim: surfaceContainer,
    surfaceBright: surface,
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
    primary: Color(0xFFFFFFFF),
    onPrimary: Color(0xFF111111),
    primaryContainer: Color(0xFF303030),
    onPrimaryContainer: Color(0xFFFFFFFF),
    secondary: Color(0xFFD6D6D6),
    onSecondary: Color(0xFF111111),
    secondaryContainer: Color(0xFF333333),
    onSecondaryContainer: Color(0xFFF5F5F5),
    tertiary: Color(0xFFE0E0E0),
    onTertiary: Color(0xFF111111),
    tertiaryContainer: Color(0xFF3A3A3A),
    onTertiaryContainer: Color(0xFFF5F5F5),
    error: Color(0xFFE0E0E0),
    onError: Color(0xFF111111),
    errorContainer: Color(0xFF444444),
    onErrorContainer: Color(0xFFFFFFFF),
    surface: Color(0xFF111111),
    onSurface: Color(0xFFF5F5F5),
    surfaceDim: Color(0xFF0A0A0A),
    surfaceBright: Color(0xFF333333),
    surfaceContainerLowest: Color(0xFF0A0A0A),
    surfaceContainerLow: Color(0xFF171717),
    surfaceContainer: Color(0xFF222222),
    surfaceContainerHigh: Color(0xFF2D2D2D),
    surfaceContainerHighest: Color(0xFF383838),
    onSurfaceVariant: Color(0xFFD0D0D0),
    outline: Color(0xFF888888),
    outlineVariant: Color(0xFF444444),
    shadow: Color(0xFF000000),
  );
}

/// Tokens sémantiques accessibles depuis BuildContext.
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
    textPrimary: Color(0xFFF5F5F5),
    textSecondary: Color(0xFFD0D0D0),
    textTertiary: Color(0xFFAAAAAA),
    textDisabled: Color(0xFF777777),
    borderSubtle: Color(0xFF333333),
    borderMedium: Color(0xFF555555),
    surface: Color(0xFF111111),
    surfaceContainer: Color(0xFF222222),
    surfaceContainerLow: Color(0xFF171717),
    surfaceContainerHigh: Color(0xFF2D2D2D),
    surfaceGlow: Color(0xFF222222),
    background: Color(0xFF0A0A0A),
    primary: Color(0xFFFFFFFF),
    primaryDeep: Color(0xFFFFFFFF),
    primaryStrong: Color(0xFFE5E5E5),
    onPrimary: Color(0xFF111111),
    primaryContainer: Color(0xFF303030),
    onPrimaryContainer: Color(0xFFFFFFFF),
    accent: Color(0xFFE0E0E0),
    accentDeep: Color(0xFFFFFFFF),
    onAccent: Color(0xFF111111),
    accentContainer: Color(0xFF3A3A3A),
    onAccentContainer: Color(0xFFF5F5F5),
    success: Color(0xFFD8D8D8),
    successContainer: Color(0xFF303030),
    onSuccessContainer: Color(0xFFF5F5F5),
    error: Color(0xFFE0E0E0),
    errorContainer: Color(0xFF444444),
    onErrorContainer: Color(0xFFFFFFFF),
    warning: Color(0xFFC8C8C8),
    warningContainer: Color(0xFF3A3A3A),
    onWarningContainer: Color(0xFFF5F5F5),
    info: Color(0xFFBBBBBB),
    star: Color(0xFFE0E0E0),
    heroDeep: Color(0xFF080808),
    heroMiddle: Color(0xFF1A1A1A),
    heroEnd: Color(0xFF2A2A2A),
    heroTitle: Color(0xFFFFFFFF),
  );

  static AppPalette fromBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
}

extension AppPaletteX on BuildContext {
  AppPalette get colors => AppPalette.fromBrightness(Theme.of(this).brightness);
}
