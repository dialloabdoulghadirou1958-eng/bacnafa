import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_colors.dart';
import '../design/app_motion.dart';

/// Complex, reusable motion effects built on the M3 easing/duration tokens.
///
/// Performance rules applied everywhere:
/// - `Transform` / `Opacity` / `CustomPainter` only — never animate layout
///   properties (width, height, padding) so compositing stays cheap.
/// - Continuous loops are wrapped in [RepaintBoundary].
/// - Every loop is a no-op when `MediaQuery.disableAnimations` is on.
/// - Static subtrees go through the `child` parameter of [AnimatedBuilder].

/// Animated numeric counter: counts from 0 to [value] with an easing curve.
class AppCountUp extends StatelessWidget {
  final double value;
  final TextStyle? style;
  final Duration duration;
  final Curve curve;
  final String? prefix;
  final String? suffix;
  final int fractionDigits;

  const AppCountUp({
    super.key,
    required this.value,
    this.style,
    this.duration = AppMotion.long2,
    this.curve = Curves.easeOutCubic,
    this.prefix,
    this.suffix,
    this.fractionDigits = 0,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),
      duration: MediaQuery.of(context).disableAnimations
          ? Duration.zero
          : duration,
      curve: curve,
      builder: (context, v, _) {
        final text = v.toStringAsFixed(fractionDigits);
        return Text('${prefix ?? ''}$text${suffix ?? ''}', style: style);
      },
    );
  }
}

/// A specular highlight sweeping across its child every [period].
///
/// Wrap a CTA button or hero card with it for a premium "light passing on
/// glass" effect. Purely compositing-based (ShaderMask + Transform).
class AppShineSweep extends StatefulWidget {
  final Widget child;
  final Duration period;
  final double highlightOpacity;
  final BorderRadius borderRadius;
  final bool enabled;

  const AppShineSweep({
    super.key,
    required this.child,
    this.period = const Duration(milliseconds: 3200),
    this.highlightOpacity = 0.16,
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
    this.enabled = true,
  });

  @override
  State<AppShineSweep> createState() => _AppShineSweepState();
}

class _AppShineSweepState extends State<AppShineSweep>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.period)
      ..repeat();
  }

  @override
  void didUpdateWidget(covariant AppShineSweep oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.period != widget.period) {
      _controller.duration = widget.period;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled || MediaQuery.of(context).disableAnimations) {
      return widget.child;
    }
    return RepaintBoundary(
      child: ClipRRect(
        borderRadius: widget.borderRadius,
        child: AnimatedBuilder(
          animation: _controller,
          child: widget.child,
          builder: (context, child) {
            // One sweep per period: quick pass (0 → 0.45), long pause.
            final t = _controller.value;
            final sweep = t < 0.45 ? t / 0.45 : 1.0;
            return LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final x = (-0.3 + sweep * 1.6) * width;
                return Stack(
                  fit: StackFit.loose,
                  children: [
                    child!,
                    Positioned(
                      left: x - width * 0.25,
                      top: 0,
                      bottom: 0,
                      width: width * 0.5,
                      child: IgnorePointer(
                        child: Opacity(
                          opacity: t < 0.45 ? 1 : 0,
                          child: Transform.rotate(
                            angle: 0.22,
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Colors.white.withValues(alpha: 0),
                                    Colors.white.withValues(
                                      alpha: widget.highlightOpacity,
                                    ),
                                    Colors.white.withValues(alpha: 0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}

/// One drifting, blurred color blob used by [AppAuroraBackground].
class AppAuroraBlob {
  final Color color;
  final Alignment origin;
  final double radiusFactor;

  /// Full-cycle duration in seconds.
  final int periodSeconds;
  final double driftX;
  final double driftY;

  const AppAuroraBlob({
    required this.color,
    required this.origin,
    this.radiusFactor = 0.55,
    this.periodSeconds = 9,
    this.driftX = 0.10,
    this.driftY = 0.08,
  });

  Duration get period => Duration(seconds: periodSeconds);
}

/// Organic animated "aurora" background: soft, slowly morphing color blobs
/// drawn on a single CustomPainter for a mesh-gradient look.
///
/// Wrap in a RepaintBoundary (done internally); loops pause when the OS asks
/// for reduced motion.
class AppAuroraBackground extends StatefulWidget {
  final List<AppAuroraBlob> blobs;
  final Color base;
  final Widget? child;

  const AppAuroraBackground({
    super.key,
    required this.blobs,
    this.base = AppColors.heroDeep,
    this.child,
  });

  @override
  State<AppAuroraBackground> createState() => _AppAuroraBackgroundState();
}

class _AppAuroraBackgroundState extends State<AppAuroraBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 40),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final content = widget.child;
    if (MediaQuery.of(context).disableAnimations) {
      return CustomPaint(
        size: Size.infinite,
        painter: _AuroraPaint(base: widget.base, blobs: widget.blobs, time: 0),
        child: content,
      );
    }
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        child: content,
        builder: (context, child) {
          return CustomPaint(
            size: Size.infinite,
            painter: _AuroraPaint(
              base: widget.base,
              blobs: widget.blobs,
              time: _controller.value * 40,
            ),
            child: child,
          );
        },
      ),
    );
  }
}

class _AuroraPaint extends CustomPainter {
  final Color base;
  final List<AppAuroraBlob> blobs;
  final double time;

  const _AuroraPaint({
    required this.base,
    required this.blobs,
    required this.time,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..color = base);

    // Radial mask keeps the aurora confined to the canvas.
    canvas.save();
    canvas.clipRect(rect);

    final centerDx = size.width / 2;
    final centerDy = size.height / 2;

    for (final blob in blobs) {
      final phase = (time / blob.periodSeconds) * 2 * math.pi;
      final dx = math.sin(phase) * blob.driftX * size.width;
      final dy = math.cos(phase * 0.85) * blob.driftY * size.height;

      final cx = centerDx + blob.origin.x * centerDx + dx;
      final cy = centerDy + blob.origin.y * centerDy + dy;
      final radius =
          blob.radiusFactor *
          math.max(size.width, size.height) *
          (1 + 0.05 * math.sin(phase * 1.6));

      final paint = Paint()
        ..color = blob.color
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 60);

      canvas.drawCircle(Offset(cx, cy), radius, paint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _AuroraPaint oldDelegate) =>
      oldDelegate.time != time ||
      oldDelegate.base != base ||
      oldDelegate.blobs != blobs;
}

/// One-shot radial particle burst — perfect for favorite/star actions.
class AppParticleBurst extends StatefulWidget {
  final bool trigger;
  final Color color;
  final double size;
  final int particleCount;

  const AppParticleBurst({
    super.key,
    required this.trigger,
    this.color = AppColors.warning,
    this.size = 96,
    this.particleCount = 14,
  });

  @override
  State<AppParticleBurst> createState() => _AppParticleBurstState();
}

class _AppParticleBurstState extends State<AppParticleBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _wasTrigger = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppMotion.medium4,
      value: 1,
    );
    _wasTrigger = widget.trigger;
  }

  @override
  void didUpdateWidget(covariant AppParticleBurst oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.trigger && !_wasTrigger) {
      _controller.forward(from: 0);
    }
    _wasTrigger = widget.trigger;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      return const SizedBox.shrink();
    }
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          if (_controller.value >= 1) return const SizedBox.shrink();
          return CustomPaint(
            size: Size.square(widget.size),
            painter: _BurstPainter(
              progress: _controller.value,
              color: widget.color,
              count: widget.particleCount,
            ),
          );
        },
      ),
    );
  }
}

class _BurstPainter extends CustomPainter {
  final double progress;
  final Color color;
  final int count;

  static final List<double> _angles = List.generate(
    24,
    (i) => (i / 24) * 2 * math.pi + (i % 3) * 0.09,
  );
  static final List<double> _distances = List.generate(
    24,
    (i) => 0.62 + ((i * 7) % 10) / 10 * 0.38,
  );
  static final List<double> _sizes = List.generate(
    24,
    (i) => 2.0 + ((i * 5) % 7) / 7 * 2.6,
  );

  const _BurstPainter({
    required this.progress,
    required this.color,
    required this.count,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxDist = size.width / 2;

    for (var i = 0; i < count; i++) {
      final angle = _angles[i % _angles.length];
      final dist = _distances[i % _distances.length] * progress;
      final pos =
          center + Offset(math.cos(angle), math.sin(angle)) * maxDist * dist;

      final fade = (1 - progress).clamp(0.0, 1.0);
      final radius = _sizes[i % _sizes.length] * (1 - progress * 0.55);

      canvas.drawCircle(
        pos,
        radius,
        Paint()
          ..color = color.withValues(alpha: 0.9 * fade)
          ..blendMode = BlendMode.plus,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BurstPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Gradient sweep arc ring with an optional count-up in the middle.
class AppGradientProgressRing extends StatelessWidget {
  final double progress;
  final double size;
  final double strokeWidth;
  final List<Color> colors;
  final Color trackColor;
  final Widget? center;

  const AppGradientProgressRing({
    super.key,
    required this.progress,
    this.size = 88,
    this.strokeWidth = 9,
    this.colors = const [AppColors.primaryHighlight, AppColors.tertiary],
    this.trackColor = AppColors.primaryContainer,
    this.center,
  });

  @override
  Widget build(BuildContext context) {
    final animated = MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : AppMotion.long2;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress.clamp(0.0, 1.0)),
            duration: animated,
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => CustomPaint(
              size: Size.square(size),
              painter: _GradientRingPaint(
                progress: value,
                strokeWidth: strokeWidth,
                colors: colors,
                trackColor: trackColor,
              ),
            ),
          ),
          if (center != null) ?center,
        ],
      ),
    );
  }
}

class _GradientRingPaint extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final List<Color> colors;
  final Color trackColor;

  const _GradientRingPaint({
    required this.progress,
    required this.strokeWidth,
    required this.colors,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = strokeWidth;
    final rect = Offset.zero & size;
    final inset = stroke / 2;
    final arcRect = rect.deflate(inset);

    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = trackColor;
    canvas.drawArc(arcRect, 0, 2 * math.pi, false, track);

    if (progress <= 0) return;

    final start = -math.pi / 2;
    final sweep = 2 * math.pi * progress;
    final gradient = SweepGradient(
      startAngle: start,
      endAngle: start + sweep,
      colors: colors,
      transform: const GradientRotation(-math.pi / 2),
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..shader = gradient.createShader(arcRect);
    canvas.drawArc(arcRect, start, sweep, false, paint);
  }

  @override
  bool shouldRepaint(covariant _GradientRingPaint oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.colors != colors ||
      oldDelegate.trackColor != trackColor;
}

/// Gentle idle float (bob) for hero icons — a few pixels up and down.
class AppIdleFloat extends StatefulWidget {
  final Widget child;
  final double amplitude;
  final Duration period;

  const AppIdleFloat({
    super.key,
    required this.child,
    this.amplitude = 6,
    this.period = const Duration(milliseconds: 2600),
  });

  @override
  State<AppIdleFloat> createState() => _AppIdleFloatState();
}

class _AppIdleFloatState extends State<AppIdleFloat>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.period)
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      return widget.child;
    }
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        child: widget.child,
        builder: (context, child) {
          final t = Curves.easeInOut.transform(_controller.value);
          return Transform.translate(
            offset: Offset(0, widget.amplitude * (t * 2 - 1)),
            child: child,
          );
        },
      ),
    );
  }
}

/// Spring-style pressable: compresses on press and overshoots slightly on
/// release, giving every tap a physical, bouncy feel.
class AppPressable extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double pressedScale;
  final BorderRadius? borderRadius;

  const AppPressable({
    super.key,
    required this.child,
    this.onTap,
    this.pressedScale = 0.94,
    this.borderRadius,
  });

  @override
  State<AppPressable> createState() => _AppPressableState();
}

class _AppPressableState extends State<AppPressable> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      return Semantics(
        button: widget.onTap != null,
        enabled: widget.onTap != null,
        onTap: widget.onTap,
        child: GestureDetector(onTap: widget.onTap, child: widget.child),
      );
    }
    return Semantics(
      button: widget.onTap != null,
      enabled: widget.onTap != null,
      onTap: widget.onTap,
      child: GestureDetector(
        onTapDown: widget.onTap == null
            ? null
            : (_) => setState(() => _down = true),
        onTapUp: widget.onTap == null
            ? null
            : (_) => setState(() => _down = false),
        onTapCancel: widget.onTap == null
            ? null
            : () => setState(() => _down = false),
        onTap: widget.onTap,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: _down ? widget.pressedScale : 1.0),
          curve: _down ? Curves.easeOutCubic : AppMotion.bouncy,
          duration: _down ? AppMotion.short2 : AppMotion.medium1,
          builder: (context, scale, child) =>
              Transform.scale(scale: scale, child: child),
          child: widget.child,
        ),
      ),
    );
  }
}
