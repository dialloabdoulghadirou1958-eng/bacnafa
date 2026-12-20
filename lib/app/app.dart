import 'package:material_ui/material_ui.dart';
import 'router.dart';
import 'theme/app_theme.dart';

class BacNafaApp extends StatelessWidget {
  const BacNafaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'BacNafa',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      // Direction monochrome demandée : fond blanc et texte noir constants,
      // indépendamment du thème système de l'appareil.
      themeMode: ThemeMode.light,
      routerConfig: goRouter,
    );
  }
}
