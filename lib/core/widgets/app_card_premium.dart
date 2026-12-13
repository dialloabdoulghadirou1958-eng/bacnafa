import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_colors.dart';
import '../design/app_borders.dart';
import '../design/app_radius.dart';
import '../design/app_shadows.dart';
import 'app_entrance.dart';

/// Fiche « Papier académique » : surface blanche cassée, bordure encre
/// 1,5, ombre franche décalée. Toute interactivité passe par [AppPressable].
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
    final dark = Theme.of(context).brightness == Brightness.dark;
    final inkLine = dark ? palette.borderMedium : AppColors.ink;

    final Border resolved;
    if (border == AppBorders.none || border == BorderSide.none) {
      resolved = Border.all(color: Colors.transparent);
    } else if (border == AppBorders.subtle || border == AppBorders.medium) {
      resolved = Border.all(color: inkLine, width: 1.5);
    } else if (border == AppBorders.strong) {
      resolved = Border.all(color: inkLine, width: 2);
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

/// Tuile icône « papier » : carré bordé de la couleur de la matière,
/// fond blanc cassé, icône pleine.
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
    final palette = context.colors;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(size * 0.28),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Icon(icon, color: color, size: iconSize),
    );
  }
}
