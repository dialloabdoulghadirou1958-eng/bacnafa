import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bac_nafa/core/data/local_profile_repository.dart';
import 'package:bac_nafa/core/models/student_profile.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';
import 'package:bac_nafa/features/subjects/presentation/pages/subjects_page.dart';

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

void main() {
  testWidgets('debug layout subjects page', (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(411, 880);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          localProfileRepositoryProvider.overrideWithValue(
            _FakeProfileRepository(),
          ),
        ],
        child: const MaterialApp(home: Scaffold(body: SubjectsPage())),
      ),
    );
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pump(const Duration(milliseconds: 900));

    final grid = find.byType(GridView);
    if (grid.evaluate().isNotEmpty) {
      debugPrint('GRID size: ${tester.getSize(grid)}');
    }
    final texts = find.text('Mathématiques');
    debugPrint('Mathématiques count: ${texts.evaluate().length}');
    if (texts.evaluate().isNotEmpty) {
      debugPrint('Mathématiques rect: ${tester.getRect(texts.first)}');
    }
    final cards = find.byType(Card);
    debugPrint('Card count: ${cards.evaluate().length}');
  });
}
