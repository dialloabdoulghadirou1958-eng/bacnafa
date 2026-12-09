import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/app_bottom_navigation.dart';

/// Shell mobile-first : la barre de navigation est toujours présente, comme
/// sur un téléphone. Le contenu est simplement centré (maxWidth) sur les
/// grands écrans via AppResponsiveContent.
class MainScaffold extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScaffold({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark
          ? SystemUiOverlayStyle.light.copyWith(
              systemNavigationBarColor: Theme.of(
                context,
              ).colorScheme.surfaceContainerLow,
              systemNavigationBarIconBrightness: Brightness.light,
              systemNavigationBarDividerColor: Theme.of(
                context,
              ).colorScheme.outlineVariant,
            )
          : SystemUiOverlayStyle.dark.copyWith(
              systemNavigationBarColor: Theme.of(
                context,
              ).colorScheme.surfaceContainerLow,
              systemNavigationBarIconBrightness: Brightness.dark,
              systemNavigationBarDividerColor: Theme.of(
                context,
              ).colorScheme.outlineVariant,
            ),
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: AppBottomNavigation(
          currentIndex: navigationShell.currentIndex,
          onItemSelected: (index) => navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          ),
        ),
      ),
    );
  }
}
