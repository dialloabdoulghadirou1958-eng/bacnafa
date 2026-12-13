import 'package:material_ui/material_ui.dart';
import '../design/app_dimensions.dart';

/// Contraint le contenu sur une largeur de lecture confortable
/// (le shell reste mobile-first ; les tablettes/desktop centrent).
/// Marges latérales responsives intégrées, surchargeables.
class AppResponsiveContent extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;

  const AppResponsiveContent({
    super.key,
    this.maxWidth = AppDimensions.contentMaxWidth,
    this.padding,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth >= 900 ? 32.0 : 20.0;
        return Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Padding(
              padding:
                  padding ?? EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
