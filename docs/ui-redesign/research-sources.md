# Sources de recherche — refonte UI/UX BacNafa

Date de vérification : 2026-12-06

## Flutter et Dart

- [Flutter accessibility](https://docs.flutter.dev/ui/accessibility-and-internationalization/accessibility)
- [Flutter accessibility technologies](https://docs.flutter.dev/ui/accessibility/assistive-technologies)
- [Flutter web accessibility](https://docs.flutter.dev/ui/accessibility/web-accessibility)
- [Flutter navigation and routing](https://docs.flutter.dev/ui/navigation)
- [Material 3 design](https://m3.material.io/)
- [Flutter TextScaler API](https://api.flutter.dev/flutter/widgets/TextScaler-class.html)
- [Flutter Semantics API](https://api.flutter.dev/flutter/widgets/Semantics-class.html)
- [Flutter PopScope API](https://api.flutter.dev/flutter/widgets/PopScope-class.html)
- [GoRouter package documentation](https://pub.dev/documentation/go_router/latest/)
- [Riverpod package documentation](https://riverpod.dev/)

## Décisions justifiées

- Conservation de GoRouter 17.3.0 pour une navigation déclarative déjà intégrée au projet.
- Conservation de Riverpod 3.3.2 pour les providers existants.
- Utilisation de Material 3, des tokens centralisés et de Semantics pour l'accessibilité.
- Utilisation de transitions Flutter natives, d'AnimatedContainer et d'AnimatedSwitcher plutôt que de packages externes d'animation.
- Support du thème clair/sombre via ThemeMode.system.
- Maintien d'une animation légère sans boucle permanente dans les parcours principaux.
- Conservation des zones de sécurité Android via SafeArea, app bars Material et bottom navigation safe area.
- Pas de nouvelle dépendance UI ajoutée lors de cette refonte.

## Limite

Les recherches web confirment les sources officielles ci-dessus. Les packages, API et fonctions Flutter utilisés ont été vérifiés contre les fichiers du projet et les avertissements de flutter analyze. Les versions exactes sont consignées dans pubspec.yaml.
