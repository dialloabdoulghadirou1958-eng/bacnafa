import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import '../design/app_motion.dart';

/// Pressage premium : réduction d'échelle (sans déplacement de layout)
/// + fondu léger. Retour visuel < 80 ms, respecte `disableAnimations`.
class AppPressable extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double pressedScale;

  const AppPressable({
    super.key,
    required this.child,
    required this.onTap,
    this.pressedScale = 0.975,
  });

  @override
  State<AppPressable> createState() => _AppPressableState();
}

class _AppPressableState extends State<AppPressable> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final disabled = widget.onTap == null;
    final reduce = MediaQuery.of(context).disableAnimations;

    return GestureDetector(
      onTapDown: disabled || reduce ? null : (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
        child: AnimatedScale(
        scale: _down ? widget.pressedScale : 1.0,
        duration: AppMotion.instant,
        curve: Curves.easeOut,
        child: AnimatedOpacity(
          opacity: _down ? 0.92 : 1.0,
          duration: AppMotion.instant,
          child: widget.child,
        ),
      ),
    );
  }
}

/// Apparition progressive décalée — un seul TweenAnimationBuilder par
/// élément (aucun contrôleur permanent, zéro coût au repos).
extension AppEntranceX on Widget {
  Widget withStaggeredEntrance({
    required int index,
    Duration step = const Duration(milliseconds: 55),
    double slideDistance = 18,
  }) {
    final delay = step * index;
    final total = AppMotion.slow + delay;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      curve: Interval(
        delay.inMilliseconds / total.inMilliseconds,
        1,
        curve: AppMotion.emphasizedDecelerate,
      ),
      builder: (context, value, child) {
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, slideDistance * (1 - value)),
            child: child,
          ),
        );
      },
      child: this,
    );
  }
}

/// Compteur animé pour les statistiques.
class AppCountUp extends StatelessWidget {
  final double value;
  final TextStyle style;

  const AppCountUp({super.key, required this.value, required this.style});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),
      duration: MediaQuery.of(context).disableAnimations
          ? Duration.zero
          : AppMotion.slow,
      curve: AppMotion.standardDecelerate,
      builder: (context, value, _) =>
          Text(value.round().toString(), style: style),
    );
  }
}

/// Explosion de particules discrète (favoris, validation).
class AppParticleBurst extends StatefulWidget {
  final bool trigger;
  final Color color;
  final double size;

  const AppParticleBurst({
    super.key,
    required this.trigger,
    required this.color,
    this.size = 64,
  });

  @override
  State<AppParticleBurst> createState() => _AppParticleBurstState();
}

class _AppParticleBurstState extends State<AppParticleBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: AppMotion.base);
  }

  @override
  void didUpdateWidget(covariant AppParticleBurst oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.trigger && !oldWidget.trigger) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        if (t == 0) return const SizedBox.shrink();
        return CustomPaint(
          size: Size.square(widget.size),
          painter: _BurstPainter(
            progress: t,
            color: widget.color,
          ),
        );
      },
    );
  }
}

class _BurstPainter extends CustomPainter {
  final double progress;
  final Color color;

  const _BurstPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2;
    final paint = Paint()..color = color.withValues(alpha: 1 - progress);

    for (var i = 0; i < 8; i++) {
      final angle = i * 2 * 3.14159 / 8;
      final distance = maxRadius * (0.35 + 0.65 * progress);
      final position = center +
          Offset(
            distance * math.cos(angle),
            distance * math.sin(angle),
          );
      final radius = 2.4 * (1 - progress);
      if (radius > 0.2) canvas.drawCircle(position, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BurstPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}
