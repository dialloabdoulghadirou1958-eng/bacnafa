import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bac_nafa/app/app.dart';
import 'package:bac_nafa/core/data/local_profile_repository.dart';
import 'package:bac_nafa/core/models/student_profile.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';

class _FakeProfileRepository implements LocalProfileRepository {
  StudentProfile get _profile => StudentProfile(
    localId: 'test-id',
    firstName: 'Mariame',
    lastName: 'Camara',
    city: 'Kindia',
    bacSeries: 'Sciences Experimentales',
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
  testWidgets('debug nav flow layout', (tester) async {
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
        child: const BacNafaApp(),
      ),
    );
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));

    await tester.tap(find.text('Sujets'));
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));

    await tester.tap(find.text('BAC 2025'));
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));

    await tester.tap(find.textContaining('Sciences Math'));
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));

    final intros = find.byType(AppPageIntro);
    debugPrint('INTRO_COUNT ${intros.evaluate().length}');
    if (intros.evaluate().isNotEmpty) {
      debugPrint('INTRO_SIZE ${tester.getSize(intros.first)}');
    }
    final heading = find.text('Toutes les matieres');
    debugPrint('HEADING_COUNT ${heading.evaluate().length}');
    final headingAny = find.textContaining('Toutes les mat');
    debugPrint('HEADING_ANY ${headingAny.evaluate().length}');
    if (headingAny.evaluate().isNotEmpty) {
      debugPrint('HEADING_RECT ${tester.getRect(headingAny.first)}');
    }
    final math = find.textContaining('Math');
    debugPrint('MATH_COUNT ${math.evaluate().length}');
    for (final m in math.evaluate()) {
      final widget = m.widget as Text;
      final box = m.renderObject as RenderBox? ?? m.renderObject as RenderBox;
      debugPrint(
        'MATH_TEXT "${widget.data}" AT ${box.localToGlobal(Offset.zero)}',
      );
    }
    final grids = find.byType(GridView);
    debugPrint('GRID_COUNT ${grids.evaluate().length}');
    for (final g in grids.evaluate()) {
      final box = g.renderObject as RenderBox;
      debugPrint(
        'GRID_AT ${box.localToGlobal(Offset.zero)} SIZE ${box.size}',
      );
    }
    final svgs = find.byType(GestureDetector);
    debugPrint('GD_COUNT ${svgs.evaluate().length}');
    final paragraphs = find.byType(Text).evaluate();
    for (final p in paragraphs) {
      final ro = p.renderObject;
      final box = ro is RenderParagraph ? ro : null;
      if (box != null && box.size.height > 100) {
        final widget = p.widget as Text;
        debugPrint(
          'HUGE_TEXT "${widget.data}" SIZE ${box.size} AT ${box.localToGlobal(Offset.zero)}',
        );
      }
    }
  });
}
