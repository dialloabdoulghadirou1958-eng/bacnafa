import 'package:material_ui/material_ui.dart';
import 'package:bac_nafa/core/design/app_spacing.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';

/// Illustration monochrome utilisée dans les écrans de présentation.
class IllustrationCircle extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;

  const IllustrationCircle({
    super.key,
    required this.icon,
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: palette.surfaceContainer,
          ),
          child: Center(
            child: Icon(icon, size: 42, color: palette.textPrimary),
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        Text(
          label,
          style: AppTextStyles.labelSmall.copyWith(
            color: palette.textPrimary,
            letterSpacing: 0.8,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
