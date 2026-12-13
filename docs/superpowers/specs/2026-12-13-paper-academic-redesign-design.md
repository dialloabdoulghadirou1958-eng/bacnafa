# BacNafa — Refonte « Papier académique » (design)

**Intent.** Remplacer intégralement l'interface « Nova » (indigo/violet, héros sombres,
cartes pilules) par une direction unique : un cahier d'étude premium — fond crème,
encre noire, accent orange brûlé unique, titres serif éditoriaux (Playfair Display),
bordures encre et ombres franches décalées. Aucun écran, composant ou placement
conservé tel quel. Les fonctionnalités et les données (providers, repositories,
drift, routes métier) restent inchangées.

**Choix validés par l'utilisateur (2026-12-13).**
- Direction : Papier académique (crème #FAF4E8, encre #17130C, accent #E85D1A).
- Navigation : barre flottante noire détachée, 4 onglets (Accueil, Sujets,
  Bibliothèque, Profil) — la Bibliothèque quitte la branche Sujets.
- Police titres : Playfair Display variable bundlée (`assets/fonts/PlayfairDisplay-Variable.ttf`),
  corps Outfit/Work Sans conservés.

**Nouveau système.**
- Tokens : `AppColors` redéfinis (mêmes noms publics pour ne pas casser les appelants) —
  primary = encre, accent = orange brûlé, surfaces crème/blanc cassé, hero = encre pleine.
- `AppShadows` : ombres franches à décalage (blur 0, offset +4/+6) au lieu d'ombres ambiantes.
- `AppRadius` : 10/14/18 (cartes 18, boutons 14), plus de pilules 999 sauf badges ronds icônes.
- `AppTextStyles` : titres Playfair 800 resserrés, eyebrows capitales espacées encre/orange.
- `AppTheme` : boutons rectangulaires arrondis (14), champs blanc cassé bordure encre 1,5,
  chips rectangulaires, dialog/sheet 20, snackbar encre texte crème.
- Composants : `AppCardPremium` bordure encre 1,5 + ombre franche ; `AppIconTile` carré
  bordé encre fond teinté matière ; `AppPageIntro` éditorial (eyebrow, grand titre serif,
  règle) sans tuile icône ; `AppSectionHeading` avec règle ; `AppPrimaryButton` rectangulaire
  ombre franche ; `AppTag`/pills bordés encre ; `AppBackdrop` devient papier crème avec
  grille de points encre très claire (les écrans qui l'utilisaient en sombre sont réécrits).

**Écrans (placements nouveaux).**
- Splash : fond crème, logo en carte bordée ombre franche, « BacNafa » serif géant, loader encre.
- Onboarding : fond crème, étapes numérotées « 01 / 02 / 03 » en serif géant, choix en lignes
  bordées (sélection = fond encre texte crème), indicateur en segments encre, CTA orange.
- Login : fiche bordée sur crème, en-tête serif, champs bordés, CTA orange pleine largeur.
- Accueil : pas de SliverAppBar sombre. En-tête crème (logo + avatar bordé), « BONJOUR, X »
  serif géant, carte progression bordée crème avec barre orange, raccourcis en 2 tuiles bordées,
  matières en **liste verticale complète** bordée avec barre par matière, carte motivation encre pleine.
- Sujets : années en grandes lignes numérotées pleine largeur (serif géant) ; filières et
  matières en listes verticales bordées (plus de grille) avec pastille couleur matière ;
  épreuves : intro éditoriale, recherche bordée, filtre « Avec correction » encre, cartes bordées.
- Spectateur d'épreuve : en-tête papier bordé bandeau encre, sections numérotées, exercices
  en fiches bordées numéro orange serif, favori orange.
- Bibliothèque : intro éditoriale, compteurs en chiffres géants bordés, favoris puis historique
  en lignes bordées.
- Profil : en-tête crème (avatar encre, nom serif), stats en tuiles bordées chiffres géants,
  progression anneau orange, infos en fiche bordée, paramètres en feuille bordée.

**Navigation.** `MainScaffold` : contenu plein + barre flottante noire (marge 16, rayon 20,
ombre franche) superposée en bas ; `Router` : 4 branches shell (home / subjects… / library /
profile). Le padding bas des contenus (≈ 96) évite que la barre masque le dernier élément.

**Contraintes.** Aucun changement de logique métier, providers, repositories, modèles drift,
ni des textes attendus par les tests existants (`BONJOUR`, `Choisis ton année`,
`BAC 2025`, `Choisis ta filière`, `Par quelle matière on commence ?`, `Sujets disponibles`,
`Énoncé du sujet`, `MON ESPACE`, `Mes favoris`, `Retrouve tes essentiels`, `BacNafa`).
Mode sombre : palette encre chaude cohérente (fond #14110C, surfaces #201B14, accent inchangé).
Vérification : `flutter analyze` + `flutter test`.
