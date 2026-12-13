import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'app_motion.dart';

/// BacNafa « Émeraude » — transitions de navigation.
///
/// Vocabulaire :
///   - fadeThrough : changement de niveau (onglets, entrée principale).
///   - slideFromRight : progression dans un parcours (drill-down).
///   - slideUp : ouverture d'un flux immersif (formulaire).
///   - scaleFade : lancement / retour au hub.
class AppPageTransitions {
  AppPageTransitions._();

  static CustomTransitionPage<void> _page({
    required Widget child,
    required GoRouterState state,
    required Widget Function(
      BuildContext,
      Animation<double>,
      Animation<double>,
      Widget,
    )
    builder,
    LocalKey? key,
  }) {
    return CustomTransitionPage<void>(
      key: key,
      child: child,
      transitionsBuilder:
          (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
            Widget child,
          ) => builder(context, animation, secondaryAnimation, child),
      transitionDuration: AppMotion.base,
      reverseTransitionDuration: AppMotion.fast,
    );
  }

  /// Entrée principale : léger zoom arrière + fondu.
  static CustomTransitionPage<void> scaleFade({
    required Widget child,
    required GoRouterState state,
  }) {
    return _page(
      child: child,
      state: state,
      builder: (context, animation, secondary, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: AppMotion.emphasizedDecelerate,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.96, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  /// Changement de niveau : fondu + micro-curseur vertical.
  static CustomTransitionPage<void> fadeThrough({
    required Widget child,
    required GoRouterState state,
  }) {
    return _page(
      child: child,
      state: state,
      builder: (context, animation, secondary, child) {
        final inCurve = CurvedAnimation(
          parent: animation,
          curve: const Interval(0.2, 1, curve: AppMotion.standardDecelerate),
        );
        return FadeTransition(
          opacity: inCurve,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.015),
              end: Offset.zero,
            ).animate(inCurve),
            child: child,
          ),
        );
      },
    );
  }

  /// Drill-down : la page arrive de la droite.
  static CustomTransitionPage<void> slideFromRight({
    required Widget child,
    required GoRouterState state,
  }) {
    return _page(
      child: child,
      state: state,
      builder: (context, animation, secondary, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: AppMotion.emphasizedDecelerate,
        );
        final parallax = CurvedAnimation(
          parent: secondary,
          curve: AppMotion.standardDecelerate,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.12, 0),
            end: Offset.zero,
          ).animate(curved),
          child: SlideTransition(
            // La page couverte glisse légèrement vers la gauche pendant
            // l'arrivée de la nouvelle (parallaxe). À l'entrée, secondary vaut
            // zéro : la page courante reste exactement en place.
            position: Tween<Offset>(
              begin: Offset.zero,
              end: const Offset(-0.08, 0),
            ).animate(parallax),
            child: FadeTransition(opacity: curved, child: child),
          ),
        );
      },
    );
  }

  /// Flux modal : la page monte du bas.
  static CustomTransitionPage<void> slideUp({
    required Widget child,
    required GoRouterState state,
  }) {
    return _page(
      child: child,
      state: state,
      builder: (context, animation, secondary, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: AppMotion.emphasizedDecelerate,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.08),
            end: Offset.zero,
          ).animate(curved),
          child: FadeTransition(opacity: curved, child: child),
        );
      },
    );
  }
}
