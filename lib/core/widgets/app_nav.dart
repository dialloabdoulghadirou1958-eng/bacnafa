import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../design/app_motion.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

/// Onglets du shell BacNafa (4 branches).
enum AppTab { home, subjects, library, profile }

/// Barre de navigation flottante « Papier académique » : plaquette encre
/// détachée du bas de l'écran, ombre franche orange, onglet actif en
/// pastille crème. Posée en overlay par `MainScaffold`.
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
    (
      AppTab.library,
      Icons.bookmark_outline_rounded,
      Icons.bookmark_rounded,
      'Bibliothèque',
    ),
    (AppTab.profile, Icons.person_outline_rounded, Icons.person_rounded, 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final barColor = dark ? palette.surfaceContainerHigh : AppColors.ink;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: dark ? Brightness.light : Brightness.dark,
        systemNavigationBarDividerColor: Colors.transparent,
      ),
      child: Container(
        height: 66,
        decoration: BoxDecoration(
          color: barColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: dark ? palette.borderMedium : AppColors.ink,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: palette.primary,
              blurRadius: 0,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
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
    final dark = Theme.of(context).brightness == Brightness.dark;
    final activeBg = dark ? palette.primary : AppColors.background;
    final activeFg = dark ? palette.onPrimary : AppColors.ink;
    final idleFg = (dark ? palette.textSecondary : AppColors.background)
        .withValues(alpha: 0.72);

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: AppMotion.fast,
          curve: AppMotion.standardDecelerate,
          decoration: BoxDecoration(
            color: selected ? activeBg : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(vertical: 7),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 21, color: selected ? activeFg : idleFg),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.tabLabel.copyWith(
                  color: selected ? activeFg : idleFg,
                  fontSize: 10.5,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
