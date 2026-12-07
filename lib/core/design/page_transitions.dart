import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'app_motion.dart';

/// Page transitions built on the Material 3 motion spec.
///
/// - Entering elements use [AppMotion.emphasizedDecelerate] (fast start,
///   gentle rest) so pages "arrive".
/// - Exiting elements use [AppMotion.emphasizedAccelerate] so they leave
///   quickly without stealing attention.
/// - Forward navigation slides with a subtle parallax on the covered page.
class AppPageTransitions {
  AppPageTransitions._();

  static CustomTransitionPage<T> fade<T>({
    required Widget child,
    required GoRouterState state,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: AppMotion.medium2,
      reverseTransitionDuration: AppMotion.short4,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  /// M3 fade-through: the outgoing page fades out and zooms slightly while
  /// the incoming page fades in from a small scale.
  static CustomTransitionPage<T> fadeThrough<T>({
    required Widget child,
    required GoRouterState state,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: AppMotion.medium4,
      reverseTransitionDuration: AppMotion.medium4,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final fadeIn = CurvedAnimation(
          parent: animation,
          curve: const Interval(0.35, 1, curve: AppMotion.emphasizedDecelerate),
        );
        final zoomIn = Tween<double>(begin: 0.92, end: 1.0).animate(fadeIn);
        return FadeTransition(
          opacity: fadeIn,
          child: ScaleTransition(scale: zoomIn, child: child),
        );
      },
    );
  }

  static CustomTransitionPage<T> slideUp<T>({
    required Widget child,
    required GoRouterState state,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: AppMotion.medium4,
      reverseTransitionDuration: AppMotion.medium2,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final slide =
            Tween<Offset>(
              begin: const Offset(0, 0.10),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: AppMotion.emphasizedDecelerate,
              ),
            );
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: slide, child: child),
        );
      },
    );
  }

  /// M3 shared-axis X: the new page slides in from the right while the
  /// covered page parallaxes slightly to the left.
  static CustomTransitionPage<T> slideFromRight<T>({
    required Widget child,
    required GoRouterState state,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: AppMotion.medium4,
      reverseTransitionDuration: AppMotion.medium2,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final slideIn =
            Tween<Offset>(
              begin: const Offset(0.12, 0),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: AppMotion.emphasizedDecelerate,
              ),
            );
        final parallax =
            Tween<Offset>(
              begin: Offset.zero,
              end: const Offset(-0.05, 0),
            ).animate(
              CurvedAnimation(
                parent: secondaryAnimation,
                curve: AppMotion.emphasized,
              ),
            );
        return SlideTransition(
          position: parallax,
          child: FadeTransition(
            opacity: animation,
            child: SlideTransition(position: slideIn, child: child),
          ),
        );
      },
    );
  }

  static CustomTransitionPage<T> scaleFade<T>({
    required Widget child,
    required GoRouterState state,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: AppMotion.medium3,
      reverseTransitionDuration: AppMotion.medium2,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final scale = Tween<double>(begin: 0.94, end: 1.0).animate(
          CurvedAnimation(
            parent: animation,
            curve: AppMotion.emphasizedDecelerate,
          ),
        );
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: scale, child: child),
        );
      },
    );
  }
}
