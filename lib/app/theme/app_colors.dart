import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF176B5B);
  static const Color primaryHighlight = Color(0xFF20977D);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFDCEFE8);
  static const Color onPrimaryContainer = Color(0xFF12372A);
  static const Color primaryLight = primaryContainer;

  static const Color secondary = Color(0xFFD69A2D);
  static const Color onSecondary = Color(0xFF3B2A08);
  static const Color secondaryContainer = Color(0xFFFBEBCF);
  static const Color onSecondaryContainer = Color(0xFF5C4211);

  static const Color tertiary = Color(0xFFD65A5A);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFF9DEDC);
  static const Color onTertiaryContainer = Color(0xFF672827);
  static const Color aiAccent = tertiary;

  /// Shared tones for immersive headers and key calls to action.
  static const Color heroDeep = Color(0xFF12372A);
  static const Color heroMiddle = Color(0xFF176B5B);
  static const Color heroEnd = Color(0xFFD69A2D);
  static const Color surfaceGlow = Color(0xFFF3F7F3);

  static const Color error = Color(0xFFC84B45);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFF9DEDC);
  static const Color onErrorContainer = Color(0xFF672827);

  static const Color success = Color(0xFF16856B);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFDCEFE8);
  static const Color onSuccessContainer = Color(0xFF12372A);

  static const Color warning = Color(0xFFC78A1B);
  static const Color onWarning = Color(0xFF3B2A08);
  static const Color warningContainer = Color(0xFFFBEBCF);
  static const Color onWarningContainer = Color(0xFF5C4211);

  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF10231C);
  static const Color surfaceVariant = Color(0xFFEAF0EC);
  static const Color onSurfaceVariant = Color(0xFF4D6257);
  static const Color background = surfaceContainerLow;

  static const Color surfaceDim = Color(0xFFF1F4F0);
  static const Color surfaceBright = Color(0xFFFCFDFC);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF7F8F4);
  static const Color surfaceContainer = Color(0xFFEEF2ED);
  static const Color surfaceContainerHigh = Color(0xFFE1E8E2);
  static const Color surfaceContainerHighest = Color(0xFFCBD6CE);

  static const Color onPrimaryFixed = Color(0xFF12372A);
  static const Color onSecondaryFixed = Color(0xFF5C4211);
  static const Color outline = Color(0xFF83978C);
  static const Color outlineVariant = Color(0xFFCBD6CE);
  static const Color outlineStrong = Color(0xFF667B70);

  static const Color textPrimary = Color(0xFF10231C);
  static const Color textSecondary = Color(0xFF364C41);
  static const Color textTertiary = Color(0xFF65776D);
  static const Color textDisabled = Color(0xFF95A39B);

  static const Color tintBlue = Color(0xFFDCEFE8);
  static const Color tintGreen = Color(0xFFDCEFE8);
  static const Color tintOrange = Color(0xFFFBEBCF);
  static const Color tintPurple = Color(0xFFF9DEDC);

  static const Color borderSubtle = Color(0xFFE1E8E2);
  static const Color borderMedium = Color(0xFFCBD6CE);
  static const Color borderStrong = Color(0xFF83978C);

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
    shadow: Colors.black.withValues(alpha: 0.08),
  );
}
