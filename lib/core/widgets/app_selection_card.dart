import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_text_styles.dart';
import '../../core/design/app_spacing.dart';
import '../../core/design/app_radius.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';

class AppSelectionCard extends StatelessWidget {
  final String title;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;
  final Color? color;

  const AppSelectionCard({
    super.key,
    required this.title,
    this.icon,
    required this.isSelected,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final activeColor = color ?? scheme.primary;
    final reduceMotion = MediaQuery.of(context).disableAnimations;

    return Semantics(
      button: true,
      selected: isSelected,
      label: title,
      onTap: onTap,
      child: ExcludeSemantics(
        child: AppCardPremium(
          onTap: onTap,
          padding: EdgeInsets.zero,
          border: BorderSide(
            color: isSelected ? activeColor : scheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
          shadows: isSelected
              ? [
                  BoxShadow(
                    color: activeColor.withValues(alpha: 0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                    spreadRadius: -5,
                  ),
                ]
              : const [],
          child: AnimatedContainer(
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: isSelected
                  ? activeColor.withValues(alpha: 0.09)
                  : scheme.surface,
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            padding: EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                if (icon != null) ...[
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? activeColor.withValues(alpha: 0.12)
                          : scheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(AppRadius.medium),
                    ),
                    child: Icon(
                      icon,
                      color: isSelected ? activeColor : scheme.onSurfaceVariant,
                      size: 22,
                    ),
                  ),
                  SizedBox(width: AppSpacing.md),
                ],
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.titleSmall.copyWith(
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w600,
                    ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_circle_rounded,
                    color: activeColor,
                    size: 22,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
