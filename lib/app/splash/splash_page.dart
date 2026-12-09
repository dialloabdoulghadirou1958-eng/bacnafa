import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/app/theme/app_theme.dart';
import 'package:bac_nafa/core/design/app_motion.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';
import 'package:bac_nafa/core/widgets/app_animations.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _fade;
  Timer? _launchTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: AppMotion.long2);
    _scale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0, 0.85, curve: AppMotion.emphasizedDecelerate),
      ),
    );
    _fade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.15, 0.9, curve: AppMotion.standardDecelerate),
      ),
    );
    _controller.forward();
    _checkLaunchStatus();
  }

  @override
  void dispose() {
    _launchTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _checkLaunchStatus() {
    _launchTimer = Timer(const Duration(seconds: 2), () async {
      final repository = ref.read(localProfileRepositoryProvider);
      final profile = await repository.readProfile();
      if (!mounted) return;

      if (profile == null) {
        context.go(AppRoutes.onboarding);
      } else {
        context.go(AppRoutes.home);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightOnDarkStatusBar,
      child: Scaffold(
        body: AppAuroraBackground(
          base: AppColors.heroDeep,
          blobs: [
            const AppAuroraBlob(
              color: Color(0x6B4F46E5),
              origin: Alignment(-0.55, -0.75),
              radiusFactor: 0.62,
              periodSeconds: 11,
            ),
            const AppAuroraBlob(
              color: Color(0x667C3AED),
              origin: Alignment(0.85, 0.55),
              radiusFactor: 0.58,
              periodSeconds: 14,
              driftX: 0.14,
              driftY: 0.10,
            ),
            const AppAuroraBlob(
              color: Color(0x4DF97316),
              origin: Alignment(0.55, -0.85),
              radiusFactor: 0.4,
              periodSeconds: 9,
              driftX: 0.12,
            ),
            const AppAuroraBlob(
              color: Color(0x4D6366F1),
              origin: Alignment(-0.85, 0.9),
              radiusFactor: 0.46,
              periodSeconds: 16,
              driftY: 0.12,
            ),
          ],
          child: Center(
            child: FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const _RotatingLogo(),
                    const SizedBox(height: 26),
                    _DelayedSlideUp(
                      delay: const Duration(milliseconds: 380),
                      child: ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.white, Color(0xFFC7D2FE)],
                        ).createShader(bounds),
                        child: Text(
                          'BacNafa',
                          style: AppTextStyles.displayLarge.copyWith(
                            color: Colors.white,
                            fontSize: 38,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    _DelayedSlideUp(
                      delay: const Duration(milliseconds: 560),
                      child: Text(
                        'Révise. Progresse. Réussis ton Bac.',
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 15,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),
                    const _PulsingLoader(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Logo wrapped in a rotating conic-gradient ring over a breathing halo.
class _RotatingLogo extends StatefulWidget {
  const _RotatingLogo();

  @override
  State<_RotatingLogo> createState() => _RotatingLogoState();
}

class _RotatingLogoState extends State<_RotatingLogo>
    with TickerProviderStateMixin {
  late final AnimationController _spin;
  late final AnimationController _breathe;

  @override
  void initState() {
    super.initState();
    _spin = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6000),
    )..repeat();
    _breathe = AnimationController(vsync: this, duration: AppMotion.ambient)
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _spin.dispose();
    _breathe.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      return _buildLogo();
    }
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge([_spin, _breathe]),
        builder: (context, child) {
          final haloT = Curves.easeInOut.transform(_breathe.value);
          return SizedBox(
            width: 196,
            height: 196,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Breathing halo.
                Container(
                  width: 190,
                  height: 190,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withValues(
                          alpha: 0.06 + 0.07 * haloT,
                        ),
                        blurRadius: 52 + 20 * haloT,
                        spreadRadius: 8 + 7 * haloT,
                      ),
                    ],
                  ),
                ),
                // Rotating conic ring.
                Transform.rotate(
                  angle: _spin.value * 2 * math.pi,
                  child: CustomPaint(
                    size: const Size.square(182),
                    painter: _ConicRingPainter(progress: _spin.value),
                  ),
                ),
                child!,
              ],
            ),
          );
        },
        child: _buildLogo(),
      ),
    );
  }

  Widget _buildLogo() {
    return Hero(
      tag: 'app_icon',
      flightShuttleBuilder:
          (
            flightContext,
            animation,
            flightDirection,
            fromHeroContext,
            toHeroContext,
          ) {
            return AnimatedBuilder(
              animation: animation,
              builder: (context, child) {
                return Opacity(opacity: 1.0, child: child);
              },
              child: toHeroContext.widget,
            );
          },
      child: Container(
        width: 148,
        height: 148,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.9),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.22),
              blurRadius: 30,
              offset: const Offset(0, 16),
            ),
          ],
        ),
        child: ClipOval(
          child: Image.asset('assets/branding/app_icon.png', fit: BoxFit.cover),
        ),
      ),
    );
  }
}

/// Thin rotating arc ring drawn around the splash logo.
class _ConicRingPainter extends CustomPainter {
  final double progress;

  const _ConicRingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 3;

    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = Colors.white.withValues(alpha: 0.10);
    canvas.drawCircle(center, radius, track);

    final sweep = SweepGradient(
      colors: [
        Colors.white.withValues(alpha: 0),
        Colors.white.withValues(alpha: 0.55),
        Colors.white,
      ],
      stops: const [0, 0.82, 1],
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..shader = sweep.createShader(
        Rect.fromCircle(center: center, radius: radius),
      );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      progress * 2 * math.pi - math.pi / 2,
      math.pi * 0.85,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _ConicRingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Loader whose ring gently pulses between two widths.
class _PulsingLoader extends StatefulWidget {
  const _PulsingLoader();

  @override
  State<_PulsingLoader> createState() => _PulsingLoaderState();
}

class _PulsingLoaderState extends State<_PulsingLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      return _buildLoader();
    }
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_controller.value);
        return Opacity(opacity: 0.7 + 0.3 * t, child: child);
      },
      child: _buildLoader(),
    );
  }

  Widget _buildLoader() {
    return SizedBox(
      width: 32,
      height: 32,
      child: CircularProgressIndicator(
        strokeWidth: 2.5,
        color: Colors.white.withValues(alpha: 0.7),
      ),
    );
  }
}

/// Content that slides up and fades in after [delay].
class _DelayedSlideUp extends StatelessWidget {
  final Duration delay;
  final Widget child;

  const _DelayedSlideUp({required this.delay, required this.child});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      return child;
    }
    final total = AppMotion.long2 + delay;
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
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 14 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
