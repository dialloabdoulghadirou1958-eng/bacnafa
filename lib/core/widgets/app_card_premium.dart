import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_colors.dart';
import '../design/app_borders.dart';
import '../design/app_radius.dart';
import '../design/app_shadows.dart';
import 'app_entrance.dart';

/// Carte de surface moderne : bordure discrète, rayon généreux et ombre douce.
/// Toute interactivité passe par [AppPressable].
class AppCardPremium extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final List<BoxShadow> shadows;
  final BorderSide border;
  final double borderRadius;
  final Color? color;

  const AppCardPremium({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.shadows = AppShadows.subtle,
    this.border = AppBorders.subtle,
    this.borderRadius = AppRadius.card,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final inkLine = palette.borderSubtle;

    final Border resolved;
    if (border == AppBorders.none || border == BorderSide.none) {
      resolved = Border.all(color: Colors.transparent);
    } else if (border == AppBorders.subtle || border == AppBorders.medium) {
      resolved = Border.all(color: inkLine, width: 1);
    } else if (border == AppBorders.strong) {
      resolved = Border.all(color: palette.borderMedium, width: 1.25);
    } else {
      resolved = Border.fromBorderSide(border);
    }

    return AppPressable(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color ?? palette.surface,
          borderRadius: BorderRadius.circular(borderRadius),
          border: resolved,
          boxShadow: shadows,
        ),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Tuile d'icône tonale : fond légèrement teinté, sans contour décoratif.
class AppIconTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final double iconSize;

  const AppIconTile({
    super.key,
    required this.icon,
    required this.color,
    this.size = 40,
    this.iconSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(icon, color: color, size: iconSize),
    );
  }
}
