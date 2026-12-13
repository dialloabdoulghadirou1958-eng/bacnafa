# Rapport final — Refonte intégrale « BacNafa Nova »

Date : 13/12/2026 · Branche : `main`

> **Addendum (13/12/2026)** : le commit correctif `403cd4e` (navigation/overflow) avait, sans le signaler, remplacé l'identité Nova par une identité « Émeraude » (palette verte, Plus Jakarta Sans). La palette et les polices Nova ont été **restaurées sur HEAD** en conservant les correctifs de `403cd4e` (API `AppPalette`/`AppTextStyles` actuelles, tailles typographiques inchangées) : seuls les valeurs de tokens, les familles de polices et les accents des mocks ont été ré-appliqués.

## 1. Écrans entièrement refaits (100 % des écrans de l'app)

1. **Splash** (`lib/app/splash/splash_page.dart`) — aurora indigo nuit + blobs violet/orange/indigo, nouveau verbe « Révise. Progresse. Réussis ton Bac. »
2. **Onboarding** (`features/onboarding/.../onboarding_page.dart`) — fond dégradé qui évolue par étape (indigo nuit → indigo → violet), cartes de sélection repensées (pastille icône tonale + pastille de validation pilule).
3. **Authentification / inscription** (`features/auth/.../login_page.dart`) — héritage complet de la nouvelle identité : dégradés indigo→violet, logo indigo→orange, carte formulaire rayon 30, CTA pilule.
4. **Accueil** (`features/home/.../home_page.dart`) — hero dégradé avec halos décoratifs, progression animée, cartes d'action bento, carte motivation dégradé violet→indigo avec icône orange.
5. **Années** (`years_page.dart`) — carte redessinée : **numéral géant Outfit** de l'année (gradient indigo→violet pour l'année cible), pastille flèche, état d'erreur pédagogique avec encadré.
6. **Filières** (`series_page.dart`) — rail de couleur + accents de la nouvelle gamme (indigo, cyan, violet, ambre).
7. **Matières** (`subjects_page.dart`) — cartes plein dégradé avec nouvelles couleurs de matières harmonisées.
8. **Sujets d'examens** (`exam_papers_page.dart`) — recherche rayon 16 + focus renforcé, chips pilules, état vide repensé (conteneur tonal).
9. **Visualiseur d'épreuve** (`exam_viewer_page.dart` + `exam_widgets.dart`) — **carte d'en-tête dégradé indigo nuit avec motif circulaire**, chips translucides, barres de section à rail dégradé, badges exercices indigo→violet et pastilles « pts » orange, état « sujet non trouvé » complet, favoris en ambre Nova.
10. **Bibliothèque** (`library_page.dart`) — intro Nova, items favoris/historique cohérents avec la nouvelle palette.
11. **Profil** (`profile_screen.dart`) — hero dégradé + cercle décoratif, anneau de progression indigo→violet, tuiles statistiques, astuce en conteneur violet.
12. **Navigation principale** (`main_scaffold.dart` + `app_bottom_navigation.dart`) — barre rayon 26, pilule glissante avec glow indigo, statut bar adaptatif clair/sombre.

## 2. Changements majeurs d'identité

- Rupture totale avec l'ancien vert/or : nouvelle gamme **indigo vivant / violet / orange énergie**.
- Style **Material 3 Expressive Android** : boutons et chips en pilule (rayon 999), conteneurs tonaux, ombres ambiantes teintées encre indigo (plus de gris pur), motifs circulaires discrets sur les surfaces immersives.
- Thème sombre reconstruit intégralement (plus de `copyWith` sur le thème clair) avec palette « nuit indigo » dédiée.

## 3. Nouvelle palette (extraits)

| Rôle | Clair | Sombre |
|---|---|---|
| Primaire | `#4F46E5` | `#A5B4FC` |
| Secondaire (violet) | `#7C3AED` | `#C4B5FD` |
| Accent énergie | `#F97316` (forte `#C2410C`) | `#FB923C` |
| Hero (dégradés) | `#1E1B4B → #3730A3 → #7C3AED` | `#0E1030 → #312E81 → #6D28D9` |
| Fond / surface | `#F4F5FC` / `#FFFFFF` | `#0E1024` / `#1A1D3B` |
| Texte | `#191B33` / `#424A6B` / `#6C7599` | `#EDEFFC` / `#C3C9E8` / `#9AA2CC` |
| Succès / erreur / alerte | `#059669` / `#DC2626` / `#D97706` | `#34D399` / `#F87171` / `#FBBF24` |
| Favoris (étoile) | `#F59E0B` | `#FBBF24` |

Tokens sémantiques par thème : classe `AppPalette` + extension `context.colors` (légère, testée, 0 dépendance).

## 4. Typographie

- **Outfit** (variable, OFL) : display/headline/titres/boutons — géométrique, jeune.
- **Work Sans** (variable, OFL) : corps, labels — lisible en longues sessions.
- Bundlées dans `assets/fonts/` (aucune dépendance réseau à l'exécution) ; échelle retravaillée (tracking négatif sur les titres, `bodySmall` 12,5).

## 5. Animations

Conservées et réharmonisées (toutes M3, respectent `disableAnimations`, RepaintBoundary, zéro animation de layout) : transitions shared-axis/fade-through/scale-fade (router), entrées décalées (`AppStaggeredItem`), aurora splash, pilule glissante de nav avec ressort, count-up, anneau de progression dégradé, particules favoris, press-scale (`AppPressable`), skeletons shimmer. Nouveautés : fond onboarding qui se transforme à chaque étape, halos décoratifs, glow de la pilule de navigation.

## 6. Nouveaux composants / systèmes

`AppPalette` + `context.colors` (tokens sémantiques clair/sombre) ; `AppShadows.glow()` ; rayons « pilule » ; `AppPageIntro` et `AppSectionHeading` restylés ; carte d'en-tête d'épreuve Nova ; carte année à numéral typographique.

## 7. Skills réellement utilisés

- **ui-ux-pro-max** : recherches exécutées (`--design-system`, `--domain color`, `--domain typography`, `--domain style`) → palette « Educational App » (indigo `#4F46E5` + orange `#EA580C/#F97316`), pairing « Geometric Modern » (Outfit + Work Sans), style « Material 3 Expressive (Mobile) », checklist accessibilité/tactile appliquée.
- **design-system** : architecture de tokens à 3 couches (primitives → sémantiques → composants) appliquée à `AppColors`/`AppPalette`.
- **brand** : cohérence de marque (docs/brand-guidelines.md à mettre à jour avec la palette Nova).
- **ui-styling / design** : principes d'états (focus, disabled, pressés) et qualité de composants appliqués aux widgets Flutter (leurs recettes sont web/shadcn — seuls les principes transposables ont été utilisés).

## 8. Sources officielles

Voir `docs/ui-redesign/research-sources.md` (Flutter, Material 3, Android, pub.dev, dépôt Google Fonts ; dates de vérification et limitations indiquées honnêtement).

## 9. Fichiers importants modifiés

`pubspec.yaml` (polices) · `lib/app/theme/app_colors.dart` (réécrit) · `app_text_styles.dart` (réécrit) · `app_theme.dart` (réécrit : 2 thèmes complets) · `lib/core/design/app_radius.dart`, `app_shadows.dart`, `app_borders.dart` · `lib/core/widgets/` : `app_bottom_navigation`, `app_responsive`, `app_animations` (défauts), `app_entrance` (inchangé, conforme) · `lib/app/main_scaffold.dart`, `splash_page.dart` · pages : `home`, `years`, `exam_papers`, `exam_viewer`, `exam_widgets`, `profile`, `onboarding`, `info_badge` · données visuelles : `mock_subject_repository`, `mock_series_repository`, `mock_providers`, `bac_series.dart` · `assets/fonts/*.ttf` (ajout).

## 10. Tests exécutés et résultats

- `flutter analyze` → **No issues found** (après corrections).
- `flutter test` → **36/36 réussis** après restauration Nova sur HEAD (avec `NO_PROXY=127.0.0.1,localhost` : le proxy d'environnement bloque sinon le WebSocket local du test runner — constaté, contourné, documenté). Le compteur initial du commit Nova était de 34 ; les 2 tests supplémentaires proviennent des tests de debug/navigation ajoutés par `403cd4e`.
- `flutter build apk --debug` → lancé puis **interrompu à la demande expresse de l'utilisateur** : **non vérifié**.

## 11. Problèmes restants

1. Vérifier une compilation APK complète sur votre machine (`flutter build apk --debug`) — aucune API instable n'a été introduite, risque faible.
2. Dark mode : les écrans utilisent désormais `context.colors`/`colorScheme`, mais un passage visuel complet des deux modes est recommandé (les dégradés hero restent identiques dans les deux thèmes par choix d'identité).
3. L'icône de lancement (`assets/branding/app_icon.png`) n'a pas été redessinée (hors périmètre code) ; elle reste cohérente avec l'identité.
4. Les notifications/téléchargements n'existent pas dans l'app (aucune fonctionnalité inventée) ; les états hors-ligne existants (erreurs réseau, bibliothèque locale) ont été restylés.
