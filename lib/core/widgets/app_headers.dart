import 'package:material_ui/material_ui.dart';
import '../design/app_radius.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

/// En-tête de section : sur-titre capitales + titre + description.
class AppSectionHeading extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  const AppSectionHeading({
    super.key,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.headlineSmall.copyWith(fontSize: 17.5),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 3),
                Text(
                  subtitle!,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: palette.textTertiary,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (actionLabel != null && onAction != null)
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: GestureDetector(
              onTap: onAction,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 4,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      actionLabel!,
                      style: AppTextStyles.labelLarge.copyWith(
                        color: palette.primaryDeep,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 17,
                      color: palette.primaryDeep,
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// En-tête de page « Émeraude » : eyebrow teal, titre affirmé, description,
/// éventuelle bande de contexte et badge final. Sur fond clair — lisible,
/// respirant, distinct de l'ancienne identité « bandeau sombre partout ».
class AppPageIntro extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? description;
  final IconData icon;
  final Color accent;
  final Widget? trailing;

  const AppPageIntro({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.icon,
    this.description,
    this.accent = AppColors.primary,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: palette.borderSubtle),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D0B2926),
            blurRadius: 14,
            offset: Offset(0, 6),
            spreadRadius: -6,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: accent.withValues(alpha: 0.14)),
            ),
            child: Icon(icon, color: accent, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  eyebrow.toUpperCase(),
                  style: AppTextStyles.eyebrow.copyWith(color: palette.primaryDeep),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: AppTextStyles.headlineSmall,
                ),
                if (description != null) ...[
                  const SizedBox(height: 5),
                  Text(
                    description!,
                    style: AppTextStyles.bodySmall,
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 10),
            Flexible(
              child: Align(child: trailing!),
            ),
          ],
        ],
      ),
    );
  }
}
