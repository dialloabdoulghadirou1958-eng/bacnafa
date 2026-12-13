import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/core/widgets/app_nav.dart';

/// Shell BacNafa « Papier académique » : le contenu occupe tout l'écran,
/// la barre de navigation flotte en plaquette encre au-dessus du bas
/// (les pages ajoutent un padding bas ≥ 96 pour ne rien masquer).
class MainScaffold extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScaffold({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: navigationShell),
          Positioned(
            left: 16,
            right: 16,
            bottom: 12 + bottomInset,
            child: AppBottomNavigation(
              currentIndex: navigationShell.currentIndex,
              onItemSelected: (index) => navigationShell.goBranch(
                index,
                initialLocation: index == navigationShell.currentIndex,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
