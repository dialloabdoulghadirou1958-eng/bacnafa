import 'package:material_ui/material_ui.dart';
import '../design/app_radius.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import 'app_entrance.dart';

/// Titre de section « papier » : serif affirmé, filet encre dessous,
/// action en pastille bordée à droite.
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
    final dark = Theme.of(context).brightness == Brightness.dark;
    final inkLine = dark ? palette.borderMedium : AppColors.ink;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(title, style: AppTextStyles.headlineSmall),
            ),
            if (actionLabel != null && onAction != null)
              AppPressable(
                onTap: onAction,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: palette.surface,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    border: Border.all(color: inkLine, width: 1.5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        actionLabel!,
                        style: AppTextStyles.labelMedium.copyWith(
                          color: palette.textPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 15,
                        color: palette.primaryDeep,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 3),
          Text(
            subtitle!,
            style: AppTextStyles.bodySmall.copyWith(color: palette.textTertiary),
          ),
        ],
        const SizedBox(height: 10),
        Divider(height: 2, thickness: 2, color: inkLine),
      ],
    );
  }
}

/// En-tête de page éditorial : eyebrow orange, grand titre serif,
/// description, filet encre. Le badge de contexte passe en dessous.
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
    final dark = Theme.of(context).brightness == Brightness.dark;
    final inkLine = dark ? palette.borderMedium : AppColors.ink;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: palette.primaryDeep),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                eyebrow.toUpperCase(),
                style: AppTextStyles.eyebrow,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(title, style: AppTextStyles.displaySmall),
        if (description != null) ...[
          const SizedBox(height: 6),
          Text(
            description!,
            style: AppTextStyles.bodyMedium.copyWith(color: palette.textSecondary),
          ),
        ],
        const SizedBox(height: 12),
        Divider(height: 2, thickness: 2, color: inkLine),
        if (trailing != null) ...[
          const SizedBox(height: 10),
          Align(alignment: Alignment.centerLeft, child: trailing!),
        ],
      ],
    );
  }
}
