import 'package:material_ui/material_ui.dart';
import '../../core/design/app_radius.dart';
import '../../core/design/app_shadows.dart';
import '../../core/design/app_spacing.dart';

class AppCardPremium extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final List<BoxShadow>? shadows;
  final BorderSide? border;

  const AppCardPremium({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.shadows,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final borderRadius = BorderRadius.circular(AppRadius.card);
    final cardShape = RoundedRectangleBorder(
      borderRadius: borderRadius,
      side: border ?? BorderSide(color: scheme.outlineVariant),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: shadows ?? AppShadows.soft,
      ),
      child: Material(
        color: scheme.surface,
        shape: cardShape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: Padding(
            padding: padding ?? const EdgeInsets.all(AppSpacing.md),
            child: child,
          ),
        ),
      ),
    );
  }
}
