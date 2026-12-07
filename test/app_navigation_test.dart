import 'package:bac_nafa/app/app.dart';
import 'package:bac_nafa/core/data/local_profile_repository.dart';
import 'package:bac_nafa/core/models/student_profile.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeProfileRepository implements LocalProfileRepository {
  StudentProfile get _profile => StudentProfile(
    localId: 'test-id',
    firstName: 'Mariame',
    lastName: 'Camara',
    city: 'Kindia',
    bacSeries: 'Sciences Expérimentales',
    bacYear: 2025,
    progress: 0.4,
  );

  @override
  Future<StudentProfile?> readProfile() async => _profile;

  @override
  Future<bool> readFirstLaunch() async => false;

  @override
  Future<void> saveProfile(StudentProfile profile) async {}
}

Widget _app() => ProviderScope(
  overrides: [
    localProfileRepositoryProvider.overrideWithValue(_FakeProfileRepository()),
  ],
  child: const BacNafaApp(),
);

/// Plain pumps (no pumpAndSettle) because ambient animations (orbes flottants)
/// bouclent volontairement à l'infini.
Future<void> _pumpThrough(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 800));
  await tester.pump(const Duration(milliseconds: 800));
}

void main() {
  testWidgets(
    'navigation complète : splash → accueil → sujets → détail → profil → bibliothèque',
    (tester) async {
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(411, 880);
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_app());
      await tester.pump(const Duration(seconds: 3)); // splash + redirection
      await _pumpThrough(tester);

      expect(find.textContaining('BONJOUR'), findsOneWidget);

      // Onglet Sujets → liste des années.
      await tester.tap(find.text('Sujets'));
      await _pumpThrough(tester);
      expect(find.text('Choisis ton année'), findsOneWidget);

      // Choisir une année → filières.
      await tester.tap(find.text('BAC 2025'));
      await _pumpThrough(tester);
      expect(find.text('Choisis ta filière'), findsOneWidget);

      // Choisir une filière → matières.
      await tester.tap(find.text('Sciences Mathématiques (SM)'));
      await _pumpThrough(tester);
      expect(find.text('Par quelle matière on commence ?'), findsOneWidget);

      // Choisir une matière → épreuves.
      await tester.tap(find.text('Mathématiques'));
      await _pumpThrough(tester);
      expect(find.text('Sujets disponibles'), findsOneWidget);

      // Ouvrir une épreuve → visualiseur.
      await tester.tap(find.text('Sujet Principal 2025'));
      await _pumpThrough(tester);
      expect(find.text('Énoncé du sujet'), findsOneWidget);

      // Retour vers la liste des épreuves.
      await tester.tap(find.byTooltip('Back'));
      await _pumpThrough(tester);
      expect(find.text('Sujets disponibles'), findsOneWidget);

      // Onglet Profil.
      await tester.tap(find.text('Profil'));
      await _pumpThrough(tester);
      expect(find.text('MON ESPACE'), findsOneWidget);
      expect(find.text('Sujets vus'), findsOneWidget);
      expect(find.text('Favoris'), findsOneWidget);

      // Retour à l'accueil puis bibliothèque.
      await tester.tap(find.text('Accueil'));
      await _pumpThrough(tester);
      expect(find.textContaining('BONJOUR'), findsOneWidget);

      await tester.tap(find.text('Mes favoris'));
      await _pumpThrough(tester);
      expect(find.text('Retrouve tes essentiels'), findsOneWidget);

      // Revenir à l'accueil via l'onglet.
      await tester.tap(find.text('Accueil'));
      await _pumpThrough(tester);
      expect(find.textContaining('BONJOUR'), findsOneWidget);
    },
  );
}
