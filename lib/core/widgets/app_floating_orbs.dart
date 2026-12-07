import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Spec for a single decorative orb.
class AppOrbSpec {
  final double size;
  final Color color;
  final Alignment position;
  final int periodSeconds;
  final double driftX;
  final double driftY;
  final double phase;

  const AppOrbSpec({
    required this.size,
    required this.color,
    required this.position,
    this.periodSeconds = 9,
    this.driftX = 10,
    this.driftY = 14,
    this.phase = 0,
  });
}

/// Slowly drifting decorative orbs for immersive headers.
///
/// Perf: the whole stack is wrapped in a [RepaintBoundary]; the loop is a
/// single ticker driving a few `Transform.translate`s, and it stops
/// altogether when `MediaQuery.disableAnimations` is set.
class AppFloatingOrbs extends StatefulWidget {
  final List<AppOrbSpec> orbs;

  const AppFloatingOrbs({super.key, required this.orbs});

  @override
  State<AppFloatingOrbs> createState() => _AppFloatingOrbsState();
}

class _AppFloatingOrbsState extends State<AppFloatingOrbs>
    with SingleTickerProviderStateMixin {
  static const int _loopSeconds = 60;

  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: _loopSeconds),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      return _OrbStack(
        orbs: widget.orbs,
        offsets: const [Offset.zero, Offset.zero, Offset.zero, Offset.zero],
      );
    }
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final t = _controller.value * _loopSeconds;
          final offsets = [
            for (final orb in widget.orbs)
              Offset(
                math.sin(((t / orb.periodSeconds) + orb.phase) * 2 * math.pi) *
                    orb.driftX,
                math.cos(((t / orb.periodSeconds) + orb.phase) * 2 * math.pi) *
                    orb.driftY,
              ),
          ];
          return _OrbStack(orbs: widget.orbs, offsets: offsets);
        },
      ),
    );
  }
}

class _OrbStack extends StatelessWidget {
  final List<AppOrbSpec> orbs;
  final List<Offset> offsets;

  const _OrbStack({required this.orbs, required this.offsets});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        for (var i = 0; i < orbs.length; i++)
          Positioned.fill(
            child: Align(
              alignment: orbs[i].position,
              child: Transform.translate(
                offset: offsets[i],
                child: _Orb(size: orbs[i].size, color: orbs[i].color),
              ),
            ),
          ),
      ],
    );
  }
}

class _Orb extends StatelessWidget {
  final double size;
  final Color color;

  const _Orb({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

/// Typical trio used by immersive gradient heroes.
List<AppOrbSpec> appHeroOrbs({
  Color base = const Color(0xFFFFFFFF),
  double opacity = 0.08,
}) {
  Color tint(double factor) => base.withValues(alpha: opacity * factor);
  return [
    AppOrbSpec(
      size: 190,
      color: tint(1),
      position: const Alignment(1.15, -1.15),
      periodSeconds: 11,
      driftX: 12,
      driftY: 16,
    ),
    AppOrbSpec(
      size: 260,
      color: tint(0.75),
      position: const Alignment(-1.2, 1.2),
      periodSeconds: 14,
      driftX: -14,
      driftY: 12,
      phase: 0.35,
    ),
    AppOrbSpec(
      size: 84,
      color: tint(0.9),
      position: const Alignment(-0.35, -0.85),
      periodSeconds: 8,
      driftX: 18,
      driftY: 10,
      phase: 0.7,
    ),
  ];
}
