import 'package:material_ui/material_ui.dart';
import '../design/app_motion.dart';

/// Staggered entrance for list/grid items: fade + slide-up + subtle zoom,
/// delayed by [index] so children cascade in.
///
/// Respects `MediaQuery.disableAnimations` (accessibility) and is a no-op
/// once settled, so it costs nothing after the first build.
class AppStaggeredItem extends StatelessWidget {
  final int index;
  final Widget child;
  final Duration step;
  final double slideDistance;
  final Curve curve;

  static const int _maxDelayMs = 320;

  const AppStaggeredItem({
    super.key,
    required this.index,
    required this.child,
    this.step = const Duration(milliseconds: 55),
    this.slideDistance = 16,
    this.curve = AppMotion.emphasizedDecelerate,
  });

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      return child;
    }
    final delayMs = (index * step.inMilliseconds).clamp(0, _maxDelayMs);
    final total = AppMotion.medium4 + Duration(milliseconds: delayMs);
    final interval = Interval(
      delayMs / total.inMilliseconds,
      1.0,
      curve: curve,
    );

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      curve: interval,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, slideDistance * (1 - value)),
            child: Transform.scale(scale: 0.98 + 0.02 * value, child: child),
          ),
        );
      },
      child: child,
    );
  }
}

/// Convenience: `myWidget.withStaggeredEntrance(index: 2)`.
extension AppStaggeredEntrance on Widget {
  Widget withStaggeredEntrance({
    required int index,
    Duration step = const Duration(milliseconds: 55),
    double slideDistance = 16,
    Curve curve = AppMotion.emphasizedDecelerate,
  }) {
    return AppStaggeredItem(
      index: index,
      step: step,
      slideDistance: slideDistance,
      curve: curve,
      child: this,
    );
  }
}
