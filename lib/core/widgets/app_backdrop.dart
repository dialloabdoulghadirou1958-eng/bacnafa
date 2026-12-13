import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_colors.dart';

/// Toile de fond immersive « Émeraude » pour les écrans d'accueil
/// (splash, héros sombres) : dégradé profond + formes géométriques
/// statiques et discrètes. Aucune animation permanente — performance
/// sur appareils d'entrée de gamme.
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
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.heroDeep, AppColors.heroMiddle, AppColors.heroEnd],
          stops: [0.0, 0.55, 1.0],
        ),
      ),
      child: Stack(
        children: [
          for (var i = 0; i < shapePositions.length; i++)
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _ShapePainter(
                    alignment: shapePositions[i],
                    variant: i,
                  ),
                ),
              ),
            ),
          child,
        ],
      ),
    );
  }
}

class _ShapePainter extends CustomPainter {
  final Alignment alignment;
  final int variant;

  const _ShapePainter({required this.alignment, required this.variant});

  @override
  void paint(Canvas canvas, Size size) {
    final center = alignment.withinRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
    );

    switch (variant % 3) {
      case 0:
        // Anneau concentrique.
        canvas.drawCircle(
          center,
          size.shortestSide * 0.22,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 16
            ..color = Colors.white.withValues(alpha: 0.05),
        );
      case 1:
        // Halo plein doux.
        canvas.drawCircle(
          center,
          size.shortestSide * 0.16,
          Paint()..color = Colors.white.withValues(alpha: 0.05),
        );
      case 2:
        // Points de connaissance.
        final paint = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = Colors.white.withValues(alpha: 0.07);
        final step = size.shortestSide * 0.09;
        for (var i = -2; i <= 2; i++) {
          for (var j = -2; j <= 2; j++) {
            canvas.drawCircle(
              Offset(center.dx + i * step, center.dy + j * step),
              2.2,
              paint..style = PaintingStyle.fill,
            );
          }
        }
    }
  }

  @override
  bool shouldRepaint(covariant _ShapePainter oldDelegate) =>
      oldDelegate.variant != variant || oldDelegate.alignment != alignment;
}
