import 'package:flutter/animation.dart';

/// Material 3 motion tokens.
///
/// Durations and easing curves follow the official M3 spec:
/// https://m3.material.io/styles/motion/easing-and-duration/tokens-specs
class AppMotion {
  AppMotion._();

  // Short — small component transitions (selection controls, chips).
  static const Duration short2 = Duration(milliseconds: 100);
  static const Duration short3 = Duration(milliseconds: 150);
  static const Duration short4 = Duration(milliseconds: 200);

  // Medium — transitions traversing a medium area of the screen.
  static const Duration medium1 = Duration(milliseconds: 250);
  static const Duration medium2 = Duration(milliseconds: 300);
  static const Duration medium3 = Duration(milliseconds: 350);
  static const Duration medium4 = Duration(milliseconds: 400);

  // Long — large-area transitions, usually paired with Emphasized easing.
  static const Duration long1 = Duration(milliseconds: 450);
  static const Duration long2 = Duration(milliseconds: 500);
  static const Duration long3 = Duration(milliseconds: 550);
  static const Duration long4 = Duration(milliseconds: 600);
  static const Duration extraLong1 = Duration(milliseconds: 700);

  /// For emphasized elements moving between screens (begin and end on screen).
  static const Curve emphasized = Cubic(0.2, 0.0, 0.0, 1.0);

  /// For an emphasized element entering the screen.
  static const Curve emphasizedDecelerate = Cubic(0.05, 0.7, 0.1, 1.0);

  /// For an emphasized element leaving the screen.
  static const Curve emphasizedAccelerate = Cubic(0.3, 0.0, 0.8, 0.15);

  /// For small utility-focused transitions that need to be quick.
  static const Curve standard = Cubic(0.2, 0.0, 0.0, 1.0);
  static const Curve standardDecelerate = Cubic(0.0, 0.0, 0.0, 1.0);
  static const Curve standardAccelerate = Cubic(0.3, 0.0, 1.0, 1.0);

  // Spring-like approximations.
  //
  // M3 Expressive uses a physics-based spring system that Flutter does not
  // expose yet, so we approximate overshoot with bouncy cubic curves. Use
  // [bouncy] for micro-interactions (icon pops, checkmarks, nav pill) and
  // [bouncySoft] when a smaller overshoot is needed.
  static const Curve bouncy = Cubic(0.34, 1.56, 0.64, 1.0);
  static const Curve bouncySoft = Cubic(0.18, 1.25, 0.42, 1.0);
  static const Curve snappy = Cubic(0.2, 1.3, 0.35, 1.0);

  /// Longest duration for ambient, non-input-driven loops.
  static const Duration ambient = Duration(milliseconds: 1200);
}
