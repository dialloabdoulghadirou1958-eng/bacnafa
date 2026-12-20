import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/core/widgets/app_nav.dart';

/// Shell de navigation : contenu plein écran et barre Material 3 ancrée
/// en bas, sans panneau flottant ni chevauchement avec le contenu.
class MainScaffold extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScaffold({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: navigationShell.currentIndex,
        onItemSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
      ),
    );
  }
}
