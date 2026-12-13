import 'package:material_ui/material_ui.dart';
import '../design/app_motion.dart';
import '../design/app_radius.dart';
import '../design/app_shadows.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

/// Bouton principal « Émeraude ».
///
/// Variantes : [variant] filled (émeraude pleine), tonal (teinte douce),
/// outline (contour), ghost (texte seul). État chargement avec anneau.
class AppPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final AppButtonVariant variant;
  final double height;

  const AppPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.backgroundColor,
    this.foregroundColor,
    this.variant = AppButtonVariant.filled,
    this.height = 54,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final disabled = onPressed == null || isLoading;

    final Color bg;
    final Color fg;
    switch (variant) {
      case AppButtonVariant.filled:
        bg = backgroundColor ?? palette.primary;
        fg = foregroundColor ?? palette.onPrimary;
      case AppButtonVariant.tonal:
        bg = backgroundColor ?? palette.primaryContainer;
        fg = foregroundColor ?? palette.onPrimaryContainer;
      case AppButtonVariant.outline:
        bg = Colors.transparent;
        fg = foregroundColor ?? palette.primaryDeep;
      case AppButtonVariant.ghost:
        bg = Colors.transparent;
        fg = foregroundColor ?? palette.primaryDeep;
    }

    final button = AnimatedOpacity(
      duration: AppMotion.instant,
      opacity: disabled ? 0.55 : 1.0,
      child: AnimatedContainer(
        duration: AppMotion.fast,
        curve: AppMotion.standardDecelerate,
        height: height,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: variant == AppButtonVariant.outline
              ? Border.all(color: palette.borderMedium, width: 1.2)
              : null,
          boxShadow: disabled || variant != AppButtonVariant.filled
              ? AppShadows.none
              : AppShadows.glow(palette.primary, alpha: 0.22),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isLoading)
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: fg,
                ),
              )
            else ...[
              if (icon != null) ...[
                Icon(icon, size: 19, color: fg),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  text,
                  style: AppTextStyles.buttonText.copyWith(color: fg),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
      ),
    );

    final semantics = Semantics(
      button: true,
      enabled: !disabled,
      label: text,
      child: GestureDetector(
        onTap: disabled ? null : onPressed,
        behavior: HitTestBehavior.opaque,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: height * 1.6),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
            child: Center(widthFactor: 1, child: button),
          ),
        ),
      ),
    );

    return Semantics(
      container: true,
      child: Material(
        type: MaterialType.transparency,
        child: semantics,
      ),
    );
  }
}

enum AppButtonVariant { filled, tonal, outline, ghost }
