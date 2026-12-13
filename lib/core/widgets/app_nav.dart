import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../design/app_dimensions.dart';
import '../design/app_motion.dart';
import '../design/app_radius.dart';
import '../design/app_shadows.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

/// Onglets du shell BacNafa.
enum AppTab { home, subjects, profile }

/// Barre de navigation inférieure « Émeraude ».
///
/// Custom au lieu de NavigationBar : pastille animée qui glisse sous
/// l'onglet actif, libellés compacts, zones tactiles 48dp+, barre système
/// gérée par le shell. Aucune animation permanente (coût au repos : zéro).
class AppBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onItemSelected;

  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onItemSelected,
  });

  static const _items = <(AppTab, IconData, IconData, String)>[
    (AppTab.home, Icons.home_outlined, Icons.home_rounded, 'Accueil'),
    (AppTab.subjects, Icons.menu_book_outlined, Icons.menu_book_rounded, 'Sujets'),
    (AppTab.profile, Icons.person_outline_rounded, Icons.person_rounded, 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark
          ? SystemUiOverlayStyle.light.copyWith(
              systemNavigationBarColor: palette.surface,
              systemNavigationBarIconBrightness: Brightness.light,
            )
          : SystemUiOverlayStyle.dark.copyWith(
              systemNavigationBarColor: palette.surface,
              systemNavigationBarIconBrightness: Brightness.dark,
            ),
      child: Container(
        decoration: BoxDecoration(
          color: palette.surface,
          border: Border(top: BorderSide(color: palette.borderSubtle)),
          boxShadow: AppShadows.bar,
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: AppDimensions.navHeight,
            child: Row(
              children: List.generate(_items.length, (index) {
                final (_, outlined, filled, label) = _items[index];
                final selected = index == currentIndex;
                return Expanded(
                  child: _NavItem(
                    label: label,
                    icon: selected ? filled : outlined,
                    selected: selected,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onItemSelected(index);
                    },
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final color = selected ? palette.primaryDeep : palette.textTertiary;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                // Pastille tonale animée derrière l'icône.
                AnimatedContainer(
                  duration: AppMotion.base,
                  curve: AppMotion.standardDecelerate,
                  width: selected ? 56 : 0,
                  height: 30,
                  decoration: BoxDecoration(
                    color: selected
                        ? palette.primaryContainer
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
                Icon(icon, size: 22, color: color),
              ],
            ),
            const SizedBox(height: 3),
            AnimatedDefaultTextStyle(
              duration: AppMotion.fast,
              style: AppTextStyles.tabLabel.copyWith(
                color: color,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
