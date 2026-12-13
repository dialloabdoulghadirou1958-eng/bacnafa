import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_colors.dart';

/// Fond « papier » : crème avec grille de points encre très claire.
/// [shapePositions] est conservé pour compatibilité d'API.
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
    final palette = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(color: palette.background),
      child: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: _DotsPainter(palette: palette)),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _DotsPainter extends CustomPainter {
  final AppPalette palette;

  const _DotsPainter({required this.palette});

  @override
  void paint(Canvas canvas, Size size) {
    final dark = palette.brightness == Brightness.dark;
    final paint = Paint()
      ..color = (dark ? AppColors.background : AppColors.ink).withValues(
        alpha: dark ? 0.05 : 0.07,
      );
    const step = 26.0;
    for (var x = step / 2; x < size.width; x += step) {
      for (var y = step / 2; y < size.height; y += step) {
        canvas.drawCircle(Offset(x, y), 1.4, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotsPainter oldDelegate) =>
      oldDelegate.palette != palette;
}
