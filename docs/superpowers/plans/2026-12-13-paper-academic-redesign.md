# Paper Academic Redesign Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Remplacer toute l'interface BacNafa par la direction « Papier académique » (crème/encre/orange brûlé, serif Playfair, barre flottante 4 onglets), sans toucher à la logique métier.

**Architecture:** Même API publique des tokens/composants (`AppColors`, `AppPalette`, `AppTextStyles`, widgets `core/widgets/*`) avec des valeurs et formes nouvelles, pour que les écrans réécrits consomment le nouveau système ; écrans réécrits un par un en gardant providers/routes/textes de test ; routeur passé à 4 branches shell.

**Tech Stack:** Flutter, material_ui (SDK), flutter_riverpod, go_router, PlayfairDisplay-Variable.ttf bundlée.

**Spec:** `docs/superpowers/specs/2026-12-13-paper-academic-redesign-design.md`

## Global Constraints

- Aucun changement de providers, repositories, modèles, drift, ni des textes attendus par `test/app_navigation_test.dart`.
- Polices : titres `Playfair Display`, corps `Work Sans`, boutons `Outfit` ; déclarer la police dans `pubspec.yaml`.
- Couleurs : fond `#FAF4E8`, encre `#17130C`, accent `#E85D1A`, surface `#FFFDF7`.
- Vérification finale obligatoire : `flutter analyze` et `flutter test` verts.

## Review Focus

- La barre flottante masque le bas des listes → padding bas ≥ 96 sur les pages du shell.
- `/exam/:id` poussé depuis la branche Bibliothèque doit ouvrir le spectateur (branche Sujets).
- Textes de test supprimés par accident par un écran réécrit.
- Le mode sombre doit rester contrasté (texte crème sur fond encre chaude).
- Le splash ne doit plus dépendre d'un fond sombre (`lightOnDarkStatusBar`).

---

### Task 1: Système de design (tokens + thème + police)

**Files:**
- Modify: `pubspec.yaml` (famille Playfair Display)
- Modify: `lib/app/theme/app_colors.dart`, `app_text_styles.dart`, `app_theme.dart`
- Modify: `lib/core/design/app_shadows.dart`, `app_radius.dart`, `app_borders.dart`

- [ ] **Step 1:** Enregistrer `Playfair Display` dans pubspec.
- [ ] **Step 2:** Redéfinir `AppColors`/`AppPalette` (mêmes noms) aux valeurs papier académique clair + sombre.
- [ ] **Step 3:** `AppTextStyles` : `headingFamily = 'Playfair Display'` pour display/headline ; eyebrow orange capitales.
- [ ] **Step 4:** `AppTheme` : boutons rayon 14, champs bordure encre, chips rectangulaires, snackbar encre.
- [ ] **Step 5:** `flutter analyze lib/app/theme lib/core/design` — aucune erreur.

### Task 2: Composants core

**Files:**
- Modify: `lib/core/widgets/app_card_premium.dart`, `app_headers.dart`, `app_button.dart`, `app_fields.dart`, `app_chips.dart`, `app_states.dart`, `app_backdrop.dart`, `app_progress.dart`, `app_sheets.dart`, `app_nav.dart`

- [ ] **Step 1:** Cartes bordées encre 1,5 + ombre franche ; tuiles icône carrées bordées.
- [ ] **Step 2:** En-têtes éditoriaux avec règle ; boutons rectangulaires ombre franche.
- [ ] **Step 3:** Tags/pills bordés ; états vide/erreur bordés ; backdrop papier à points.
- [ ] **Step 4:** `AppBottomNavigation` : barre flottante noire 4 onglets (Accueil, Sujets, Bibliothèque, Profil), pastille crème sur l'actif.
- [ ] **Step 5:** `flutter analyze lib/core/widgets` — aucune erreur.

### Task 3: Navigation (shell + routeur 4 branches)

**Files:**
- Modify: `lib/app/main_scaffold.dart`, `lib/app/router.dart`

- [ ] **Step 1:** `MainScaffold` : `Stack` contenu + barre flottante `Positioned` bas (marges 16).
- [ ] **Step 2:** Router : branche dédiée `/library` (index 2), profil index 3 ; `/exam/:id` inchangé dans la branche Sujets.
- [ ] **Step 3:** `flutter analyze` + test navigation plus tard (Task 6).

### Task 4: Écrans d'entrée (splash, onboarding, login)

**Files:**
- Modify: `lib/app/splash/splash_page.dart`, `lib/features/onboarding/presentation/pages/onboarding_page.dart`, `lib/features/auth/presentation/pages/login_page.dart`

- [ ] **Step 1:** Splash crème : logo en carte bordée, titre serif, loader encre ; logique timer inchangée.
- [ ] **Step 2:** Onboarding crème : numéros serif 01/02/03, choix en lignes bordées (sélection encre), CTA orange.
- [ ] **Step 3:** Login : fiche bordée sur crème, en-tête serif, champs inchangés fonctionnellement.
- [ ] **Step 4:** `flutter analyze` sur les 3 fichiers.

### Task 5: Écrans principaux (home, years, series, subjects, exams, viewer, library, profile)

**Files:**
- Modify: `lib/features/home/presentation/pages/home_page.dart`
- Modify: `lib/features/subjects/presentation/pages/{years_page,series_page,subjects_page,exam_papers_page}.dart`
- Modify: `lib/features/exam_viewer/presentation/pages/exam_viewer_page.dart`, `lib/features/exam_viewer/presentation/widgets/exam_widgets.dart`
- Modify: `lib/features/library/presentation/pages/library_page.dart`
- Modify: `lib/features/profile/presentation/pages/profile_screen.dart`

- [ ] **Step 1:** Accueil : en-tête crème, titre serif, progression bordée, matières en liste verticale, motivation encre.
- [ ] **Step 2:** Parcours sujets : lignes pleine largeur bordées (années serif géantes), épreuves inchangées fonctionnellement.
- [ ] **Step 3:** Spectateur : en-tête encre bordé, sections numérotées, exercices fiches bordées.
- [ ] **Step 4:** Bibliothèque et Profil : intros éditoriales, chiffres géants bordés, fiches bordées ; padding bas ≥ 96 partout.
- [ ] **Step 5:** `flutter analyze` — aucune erreur.

### Task 6: Vérification

**Files:**
- Test: `test/app_navigation_test.dart`, `test/widget_test.dart`

- [ ] **Step 1:** `flutter analyze` complet vert.
- [ ] **Step 2:** `flutter test` complet vert (adapter un test seulement si un texte d'UI a légitimement changé, en le signalant).
- [ ] **Step 3:** Commit par fichier logique si le dépôt le permet (`git add` ciblés + message `feat(ui): refonte papier académique complète`).
