import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../app/theme/app_text_styles.dart';
import '../../core/design/app_motion.dart';
import '../../core/design/app_radius.dart';

/// Custom bottom navigation with a shared sliding pill that springs between
/// destinations, an icon pop on selection and label emphasis, plus haptics.
///
/// The pill is a single overlay ([AnimatedAlign] + [FractionallySizedBox])
/// so switching tabs animates one transform instead of morphing every item.
class AppBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onItemSelected;

  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onItemSelected,
  });

  static const _destinations = [
    (icon: Icons.home_rounded, label: 'Accueil'),
    (icon: Icons.menu_book_rounded, label: 'Sujets'),
    (icon: Icons.person_rounded, label: 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.card),
          ),
          border: Border(
            top: BorderSide(color: scheme.outlineVariant),
            left: BorderSide(color: scheme.outlineVariant),
            right: BorderSide(color: scheme.outlineVariant),
          ),
          boxShadow: [
            BoxShadow(
              color: scheme.shadow.withValues(alpha: 0.08),
              blurRadius: 22,
              offset: const Offset(0, -7),
              spreadRadius: -12,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.card),
          ),
          child: SizedBox(
            height: 74,
            child: Stack(
              children: [
                // Sliding selection pill — springs with a slight overshoot.
                Positioned.fill(
                  child: AnimatedAlign(
                    duration: reduceMotion ? Duration.zero : AppMotion.medium2,
                    curve: AppMotion.standard,
                    alignment: Alignment(_xForIndex(currentIndex), 0),
                    child: FractionallySizedBox(
                      widthFactor: 1 / _destinations.length,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(14, 7, 14, 33),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(
                              AppRadius.circular,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: scheme.primary.withValues(alpha: 0.12),
                                blurRadius: 14,
                                offset: const Offset(0, 5),
                                spreadRadius: -4,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    for (var i = 0; i < _destinations.length; i++)
                      Expanded(
                        child: _AppNavItem(
                          icon: _destinations[i].icon,
                          label: _destinations[i].label,
                          selected: i == currentIndex,
                          onTap: () {
                            if (i != currentIndex) {
                              HapticFeedback.selectionClick();
                            }
                            onItemSelected(i);
                          },
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double _xForIndex(int index) => _destinations.length <= 1
      ? 0
      : -1 + 2 * index / (_destinations.length - 1);
}

class _AppNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _AppNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    final color = selected ? scheme.primary : scheme.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      onTap: onTap,
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        waitDuration: const Duration(milliseconds: 600),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.large),
          splashColor: scheme.primary.withValues(alpha: 0.06),
          highlightColor: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 34,
                child: Center(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: selected ? 1 : 0),
                    duration: reduceMotion
                        ? Duration.zero
                        : selected
                        ? AppMotion.medium2
                        : AppMotion.short4,
                    curve: selected ? AppMotion.bouncy : AppMotion.standard,
                    builder: (context, t, child) {
                      return Transform.scale(
                        scale: 1 + 0.16 * t,
                        child: IconTheme(
                          data: IconThemeData(
                            color: Color.lerp(
                              scheme.onSurfaceVariant,
                              scheme.primary,
                              t,
                            )!,
                            size: 24,
                          ),
                          child: child!,
                        ),
                      );
                    },
                    child: Icon(icon),
                  ),
                ),
              ),
              const SizedBox(height: 2),
              AnimatedDefaultTextStyle(
                duration: AppMotion.medium2,
                curve: AppMotion.standard,
                style: AppTextStyles.labelSmall.copyWith(
                  color: color,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
                child: Text(label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
