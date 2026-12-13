import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/core/widgets/app_nav.dart';

/// Shell de l'application : la barre de navigation reste toujours
/// présente (expérience Android native), le contenu est centré sur
/// les grands écrans par chaque page via AppResponsiveContent.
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
