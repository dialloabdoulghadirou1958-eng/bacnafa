import 'package:material_ui/material_ui.dart';
import '../design/app_borders.dart';
import '../design/app_radius.dart';
import '../design/app_shadows.dart';
import 'app_entrance.dart';

/// Carte « Émeraude » : surface blanche, bordure fine, ombre discrète.
/// Toute interactivité passe par [AppPressable] (pas de layout shift).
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
    return AppPressable(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color ?? Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(borderRadius),
          border: border == AppBorders.none
              ? Border.all(color: Colors.transparent)
              : Border.fromBorderSide(border),
          boxShadow: shadows,
        ),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Tuile icône — la signature visuelle Émeraude : carré arrondi teinté
/// portant une icône colorée, taille normalisée.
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
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(size * 0.30),
        border: Border.all(color: color.withValues(alpha: 0.10)),
      ),
      child: Icon(icon, color: color, size: iconSize),
    );
  }
}
