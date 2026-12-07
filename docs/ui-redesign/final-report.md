# Rapport de refonte BacNafa

## 1. Écrans examinés et intégrés au nouveau système

- Écran de lancement
- Onboarding
- Authentification / création du profil élève
- Accueil
- Navigation principale
- Sélection des années
- Sélection des séries
- Sélection des matières
- Liste des sujets d'examens
- Consultation détaillée d'un sujet
- Bibliothèque, favoris et historique
- Profil utilisateur et paramètres

Les écrans non présents dans le code actuel n'ont pas été inventés. Les fichiers du module quiz sont absents du workspace au moment de la refonte.

## 2. Nouvelle identité visuelle

Direction adoptée : produit éducatif premium inspiré des matériaux naturels, avec une palette forêt/or/corail, des surfaces chaudes et une typographie Android native très lisible.

Principes appliqués :

- Surfaces sobres avec séparations fines.
- Ombres et arrondis réservés aux composants interactifs.
- Dégradés limités aux grandes zones fonctionnelles.
- États de progression, succès, erreur et avertissement clairement différenciés.
- Thème clair et thème sombre.

## 3. Palette

- Primaire : `#176B5B`
- Primaire mise en valeur : `#20977D`
- Sur primaire : `#FFFFFF`
- Conteneur primaire : `#DCEFE8`
- Secondaire / or : `#D69A2D`
- Accent corail : `#D65A5A`
- Héros profond : `#12372A`
- Fond : `#F7F8F4`
- Surface : `#FFFFFF`
- Texte principal : `#10231C`
- Texte secondaire : `#364C41`
- Texte tertiaire : `#65776D`
- Succès : `#16856B`
- Erreur : `#C84B45`
- Avertissement : `#C78A1B`
- Sépia foncé sombre : `#102019`

## 4. Typographie

Roboto est conservé comme famille système pour sa disponibilité Android, ses performances et sa lisibilité.

La hiérarchie comprend les textes display, headline, title, body, label, caption et button. Les tailles et hauteurs ont été centralisées dans `AppTextStyles`.

## 5. Animations

- Transitions fade-through, scale-fade et shared-axis conservées et centralisées.
- Apparition progressive des cartes avec décalage.
- Feedback tactile sur les actions importantes.
- Sélection animée et bascule d'icône dans les composants existants.
- Barre de navigation avec indicateur animé.
- Animation de progression des données.
- Aucun effet permanent ajouté au cœur des écrans.

## 6. Nouveaux composants et tokens

Le projet utilise déjà un ensemble centralisé de composants et de tokens. La passe complémentaire a harmonisé :

- `AppColors`
- `AppTextStyles`
- `AppTheme`
- `AppMotion`
- `AppSpacing`
- `AppRadius`
- `AppBorders`
- `AppShadows`
- `AppBottomNavigation`
- `AppCardPremium`
- `AppPrimaryButton`
- `AppProgressIndicator`
- `AppSelectionSheet`
- `AppSkeleton`
- `AppEntrance`
- `AppPageTransitions`

Les boutons principaux utilisent désormais les composants Material 3 `FilledButton` et
`OutlinedButton`, avec états chargement/désactivé, cibles tactiles adaptées et styles du thème.
Les cartes ont perdu leurs transformations qui déplaçaient le contenu; les champs exposent un
libellé; les sélecteurs annoncent leur état sélectionné; les indicateurs et squelettes s'adaptent
au thème et aux petits écrans.

Les en-têtes communs des pages utilisent une surface forestière unie plutôt que des dégradés
décoratifs. L'accueil et le profil n'animent plus de fonds aurora en continu. Le bouton d'onboarding
réutilise maintenant le bouton principal.

## 7. Skills utilisés

- `ui-ux-pro-max`
- `ui-styling`
- `design-system`
- `design`
- `brand`

Le système de design a été généré avec les scripts locaux du skill `ui-ux-pro-max` et enregistré dans `design-system/bacnafa/MASTER.md`.

## 8. Sources officielles consultées

- Documentation Flutter Accessibility
- Documentation Flutter Semantics
- Documentation GoRouter
- Documentation Riverpod
- Material 3
- API Flutter TextScaler, Semantics et PopScope

Les URLs, dates de vérification et décisions techniques sont consignées dans `docs/ui-redesign/research-sources.md`.

## 9. Fichiers importants modifiés

- `lib/app/theme/app_colors.dart`
- `lib/app/theme/app_theme.dart`
- `lib/app/app.dart`
- `lib/core/design/app_borders.dart`
- `lib/features/home/presentation/pages/home_page.dart`
- `lib/features/profile/presentation/pages/profile_screen.dart`
- `lib/features/auth/presentation/pages/login_page.dart`
- `lib/app/splash/splash_page.dart`
- `lib/features/subjects/data/repositories/mock_series_repository.dart`
- `lib/features/subjects/data/repositories/mock_subject_repository.dart`
- `lib/features/subjects/domain/models/bac_series.dart`
- `docs/brand-guidelines.md`
- `docs/ui-redesign/research-sources.md`
- `design-system/bacnafa/MASTER.md`

## 10. Vérifications

- `dart format` : exécuté sur les fichiers principaux de la refonte.
- `flutter analyze` : réussite, aucune erreur ou avertissement.
- `flutter test --concurrency=1` : précédemment essayé; les suites ne démarrent pas dans cet environnement (`WebSocketException HTTP 502`). Non relancé après la passe UI complémentaire.
- `flutter build apk --debug` : échoue avant compilation applicative. Gradle ne parvient pas à résoudre le plugin Kotlin DSL `org.gradle.kotlin.kotlin-dsl:6.7.13` depuis le dépôt configuré.

## 11. Éléments restant à résoudre

- Restaurer l'accès réseau ou les artefacts Gradle nécessaires pour résoudre le plugin Kotlin DSL `6.7.13`, puis relancer `flutter build apk --debug`.
- Résoudre l'environnement WebSocket HTTP 502 du lanceur de tests Flutter puis relancer `flutter test`.
- Vérifier visuellement les écrans sur plusieurs appareils Android et valider le thème sombre avec TalkBack.
- Un module quiz, présent dans le statut Git comme supprimé avant cette session, reste absent du workspace et n'a donc pas pu être redessiné dans cette exécution.
