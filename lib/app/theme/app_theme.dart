import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

/// BacNafa « Papier académique » — thèmes clair et sombre.
///
/// Boutons rectangulaires arrondis (14), champs bordés encre, chips
/// rectangulaires, ombres franches portées par les composants custom.
class AppTheme {
  AppTheme._();

  static const SystemUiOverlayStyle lightStatusBar = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: AppColors.background,
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarDividerColor: Colors.transparent,
  );

  static const SystemUiOverlayStyle lightOnDarkStatusBar = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: AppColors.heroDeep,
    systemNavigationBarIconBrightness: Brightness.light,
    systemNavigationBarDividerColor: Colors.transparent,
  );

  static ThemeData get lightTheme => _build(
    scheme: AppColors.lightColorScheme,
    palette: AppPalette.light,
    brightness: Brightness.light,
  );

  static ThemeData get darkTheme => _build(
    scheme: AppColors.darkColorScheme,
    palette: AppPalette.dark,
    brightness: Brightness.dark,
  );

  static ThemeData _build({
    required ColorScheme scheme,
    required AppPalette palette,
    required Brightness brightness,
  }) {
    final dark = brightness == Brightness.dark;
    final inkLine = dark ? palette.borderMedium : AppColors.ink;
    final shape14 = const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(14)),
    );

    OutlineInputBorder line(Color color, double width) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color, width: width),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surfaceContainerLowest,
      textTheme: AppTextStyles.textTheme.apply(
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),
      primaryTextTheme: AppTextStyles.textTheme.apply(
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),
      splashFactory: InkSparkle.splashFactory,
      highlightColor: scheme.primary.withValues(alpha: 0.08),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: palette.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppTextStyles.headlineSmall.copyWith(
          color: palette.textPrimary,
        ),
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: dark
            ? SystemUiOverlayStyle.light.copyWith(
                systemNavigationBarColor: palette.background,
              )
            : lightStatusBar,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          disabledBackgroundColor: palette.surfaceContainerHigh,
          disabledForegroundColor: palette.textTertiary,
          textStyle: AppTextStyles.buttonText,
          elevation: 0,
          minimumSize: const Size.fromHeight(54),
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 15),
          shape: shape14,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          disabledBackgroundColor: palette.surfaceContainerHigh,
          disabledForegroundColor: palette.textTertiary,
          textStyle: AppTextStyles.buttonText,
          elevation: 0,
          minimumSize: const Size.fromHeight(54),
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 15),
          shape: shape14,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: palette.primaryDeep,
          textStyle: AppTextStyles.buttonText.copyWith(
            color: palette.primaryDeep,
          ),
          minimumSize: const Size.fromHeight(54),
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 15),
          shape: shape14,
          side: BorderSide(color: inkLine, width: 1.5),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: palette.primaryDeep,
          textStyle: TextStyle(
            fontFamily: AppTextStyles.sansFamily,
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.1,
            color: palette.primaryDeep,
          ),
          minimumSize: const Size.fromHeight(46),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          shape: shape14,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: palette.textSecondary, iconSize: 22),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: dark ? palette.surfaceContainer : palette.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        hintStyle: AppTextStyles.bodyMedium.copyWith(color: palette.textTertiary),
        labelStyle: AppTextStyles.labelMedium.copyWith(color: palette.textSecondary),
        border: line(inkLine, 1.5),
        enabledBorder: line(inkLine, 1.5),
        focusedBorder: line(palette.primary, 2),
        errorBorder: line(palette.error, 1.5),
        focusedErrorBorder: line(palette.error, 2),
      ),
      cardTheme: CardThemeData(
        color: palette.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: inkLine, width: 1.5),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: palette.surfaceContainer,
        labelStyle: AppTextStyles.labelMedium.copyWith(color: palette.textSecondary),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        side: BorderSide(color: inkLine, width: 1.2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: palette.surface,
        indicatorColor: palette.primaryContainer,
        indicatorShape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? palette.primaryDeep : palette.textTertiary,
            size: 23,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return AppTextStyles.tabLabel.copyWith(
            color: selected ? palette.primaryDeep : palette.textTertiary,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          );
        }),
        height: 72,
        surfaceTintColor: Colors.transparent,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.dragged)
              ? palette.primary.withValues(alpha: 0.7)
              : palette.textTertiary.withValues(alpha: 0.35),
        ),
        thickness: const WidgetStatePropertyAll(4),
        radius: const Radius.circular(999),
      ),
      dividerTheme: DividerThemeData(color: palette.borderSubtle, thickness: 1, space: 0),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: inkLine, width: 1.5),
        ),
        titleTextStyle: AppTextStyles.headlineSmall.copyWith(color: palette.textPrimary),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: palette.surface,
        modalBackgroundColor: palette.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        elevation: 0,
        showDragHandle: false,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: dark ? palette.surfaceContainerHigh : AppColors.ink,
        contentTextStyle: AppTextStyles.bodyMedium.copyWith(
          color: dark ? palette.textPrimary : AppColors.background,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: inkLine, width: 1.2),
        ),
        showCloseIcon: true,
      ),
      tabBarTheme: TabBarThemeData(
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: palette.primaryDeep,
        unselectedLabelColor: palette.textTertiary,
        labelStyle: AppTextStyles.titleSmall,
        unselectedLabelStyle: AppTextStyles.titleSmall.copyWith(
          fontWeight: FontWeight.w400,
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: palette.surface,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: inkLine, width: 1.2),
        ),
        textStyle: AppTextStyles.titleSmall.copyWith(color: palette.textPrimary),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: palette.textPrimary.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(10),
        ),
        textStyle: AppTextStyles.bodySmall.copyWith(color: palette.surface),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        preferBelow: false,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: NovaPageTransitionsBuilder(),
          TargetPlatform.iOS: NovaPageTransitionsBuilder(),
        },
      ),
    );
  }
}

class NovaPageTransitionsBuilder extends PageTransitionsBuilder {
  const NovaPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return _NovaTransition(animation: animation, child: child);
  }
}

class _NovaTransition extends StatelessWidget {
  final Animation<double> animation;
  final Widget child;

  const _NovaTransition({required this.animation, required this.child});

  @override
  Widget build(BuildContext context) {
    final slide = Tween(begin: const Offset(0.05, 0.0), end: Offset.zero)
        .chain(CurveTween(curve: Curves.easeOutCubic));
    final fade = Tween(begin: 0.0, end: 1.0).chain(
      CurveTween(curve: Curves.easeOut),
    );

    return SlideTransition(
      position: animation.drive(slide),
      child: FadeTransition(opacity: animation.drive(fade), child: child),
    );
  }
}
