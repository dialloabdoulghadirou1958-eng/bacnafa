import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_text_styles.dart';
import '../../core/design/app_dimensions.dart';
import '../../core/design/app_radius.dart';
import '../../core/design/app_spacing.dart';

class AppPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool outlined;
  final double? width;

  const AppPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.outlined = false,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final enabled = onPressed != null && !isLoading;
    final foreground =
        foregroundColor ?? (outlined ? scheme.primary : scheme.onPrimary);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.button),
    );
    final style = outlined
        ? OutlinedButton.styleFrom(
            foregroundColor: foreground,
            side: BorderSide(color: enabled ? scheme.primary : scheme.outline),
            shape: shape,
            minimumSize: const Size(48, AppDimensions.buttonHeight),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          )
        : FilledButton.styleFrom(
            backgroundColor: backgroundColor ?? scheme.primary,
            foregroundColor: foreground,
            disabledBackgroundColor: scheme.surfaceContainerHighest,
            disabledForegroundColor: scheme.onSurfaceVariant,
            shape: shape,
            elevation: 0,
            minimumSize: const Size(48, AppDimensions.buttonHeight),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            textStyle: AppTextStyles.buttonText,
          );
    final child = isLoading
        ? Semantics(
            liveRegion: true,
            label: 'Chargement',
            child: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: foreground,
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: AppDimensions.iconMedium),
                SizedBox(width: AppSpacing.sm),
              ],
              Flexible(
                child: Text(
                  text,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.buttonText.copyWith(color: foreground),
                ),
              ),
            ],
          );

    return SizedBox(
      width: width ?? double.infinity,
      child: outlined
          ? OutlinedButton(
              onPressed: enabled ? onPressed : null,
              style: style,
              child: child,
            )
          : FilledButton(
              onPressed: enabled ? onPressed : null,
              style: style,
              child: child,
            ),
    );
  }
}
