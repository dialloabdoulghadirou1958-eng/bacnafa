import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_colors.dart';

/// Fond blanc uni : aucun motif décoratif derrière le contenu.
class AppBackdrop extends StatelessWidget {
  final Widget child;
  final List<Alignment> shapePositions;

  const AppBackdrop({
    super.key,
    required this.child,
    this.shapePositions = const [
      Alignment(-0.75, -0.85),
      Alignment(0.9, 0.4),
      Alignment(-0.4, 0.95),
    ],
  });

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: child,
    );
  }
}
