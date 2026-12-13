import 'package:material_ui/material_ui.dart';
import '../design/app_motion.dart';
import '../design/app_radius.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

/// Champ de saisie « Émeraude » : étiquette flottante au-dessus,
/// focus émeraude, erreurs explicites.
class AppTextField extends StatelessWidget {
  final String label;
  final String? hintText;
  final IconData? prefixIcon;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final TextCapitalization textCapitalization;
  final String? errorText;
  final TextInputAction? textInputAction;

  const AppTextField({
    super.key,
    required this.label,
    this.hintText,
    this.prefixIcon,
    this.controller,
    this.onChanged,
    this.textCapitalization = TextCapitalization.none,
    this.errorText,
    this.textInputAction,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.labelMedium.copyWith(
            color: errorText != null
                ? AppColors.error
                : context.colors.textSecondary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          onChanged: onChanged,
          textCapitalization: textCapitalization,
          textInputAction: textInputAction,
          decoration: InputDecoration(
            hintText: hintText,
            errorText: errorText,
            prefixIcon: prefixIcon != null
                ? Icon(
                    prefixIcon,
                    size: 20,
                    color: context.colors.textTertiary,
                  )
                : null,
          ),
        ),
      ],
    );
  }
}

/// Champ sélecteur (ouvre une feuille modale) — même gabarit que le champ
/// de saisie pour une cohérence parfaite du formulaire.
class AppPickerField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final String? value;
  final bool hasError;
  final String? errorText;
  final VoidCallback onTap;

  const AppPickerField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.onTap,
    this.value,
    this.hasError = false,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final borderColor = hasError ? AppColors.error : palette.borderMedium;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.labelMedium.copyWith(
            color: hasError ? AppColors.error : palette.textSecondary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: AnimatedContainer(
            duration: AppMotion.fast,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: palette.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: borderColor, width: 1.1),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 19,
                  color: value != null ? palette.primaryDeep : palette.textTertiary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    value ?? hint,
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontSize: 14.5,
                      color: value != null
                          ? palette.textPrimary
                          : palette.textTertiary,
                      fontWeight: value != null ? FontWeight.w600 : null,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 20,
                  color: palette.textTertiary,
                ),
              ],
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 4),
            child: Text(
              errorText!,
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.error),
            ),
          ),
      ],
    );
  }
}
