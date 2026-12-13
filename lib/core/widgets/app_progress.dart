import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import '../design/app_motion.dart';
import '../../app/theme/app_colors.dart';

/// Jauge linéaire animée « Émeraude » (progression, statistiques).
class AppLinearMeter extends StatelessWidget {
  final double value;
  final double height;
  final Color? color;
  final Color? trackColor;

  const AppLinearMeter({
    super.key,
    required this.value,
    this.height = 7,
    this.color,
    this.trackColor,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final reduced = MediaQuery.of(context).disableAnimations;
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: SizedBox(
        height: height,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: value.clamp(0.0, 1.0)),
          duration: reduced ? Duration.zero : AppMotion.slow,
          curve: AppMotion.standardDecelerate,
          builder: (context, value, _) => LinearProgressIndicator(
            value: value,
            minHeight: height,
            backgroundColor: trackColor ?? palette.surfaceContainer,
            valueColor: AlwaysStoppedAnimation<Color>(color ?? palette.primary),
          ),
        ),
      ),
    );
  }
}

/// Anneau de progression dégradé, traînée arrondie.
/// Le contenu central est statique ; l'animation du pourcentage passe
/// par [AppProgressLabel] fourni par l'appelant.
class AppProgressRing extends StatelessWidget {
  final double progress;
  final double size;
  final double strokeWidth;
  final List<Color> colors;
  final Widget? center;

  const AppProgressRing({
    super.key,
    required this.progress,
    this.size = 84,
    this.strokeWidth = 9,
    this.colors = const [AppColors.primaryStrong, AppColors.primaryDeep],
    this.center,
  });

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.of(context).disableAnimations;
    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: progress.clamp(0.0, 1.0)),
        duration: reduced ? Duration.zero : AppMotion.slowest,
        curve: AppMotion.standardDecelerate,
        builder: (context, value, child) => CustomPaint(
          painter: _RingPainter(
            progress: value,
            colors: colors,
            strokeWidth: strokeWidth,
          ),
          child: child,
        ),
        child: center != null
            ? Center(child: center)
            : null,
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final List<Color> colors;
  final double strokeWidth;

  const _RingPainter({
    required this.progress,
    required this.colors,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = colors.first.withValues(alpha: 0.14);
    canvas.drawArc(rect, 0, 2 * math.pi, false, track);

    if (progress > 0) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..shader = LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(rect);
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Pourcentage animé prêt à l'emploi.
class AppProgressLabel extends StatelessWidget {
  final double progress;
  final TextStyle style;

  const AppProgressLabel({
    super.key,
    required this.progress,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: progress),
      duration: MediaQuery.of(context).disableAnimations
          ? Duration.zero
          : AppMotion.slowest,
      curve: AppMotion.standardDecelerate,
      builder: (context, value, _) =>
          Text('${(value * 100).round()}%', style: style),
    );
  }
}
