import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class Students extends Table {
  TextColumn get localId => text()();
  TextColumn get serverId => text().nullable()();
  TextColumn get firstName => text()();
  TextColumn get lastName => text()();
  TextColumn get city => text()();
  TextColumn get school => text().nullable()();
  TextColumn get series => text()();
  IntColumn get bacYear => integer()();
  TextColumn get objectives => text().nullable()();
  TextColumn get syncStatus => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  RealColumn get progress => real().withDefault(const Constant(0))();
  IntColumn get profileSlot => integer().withDefault(const Constant(1))();

  @override
  Set<Column<Object>> get primaryKey => {localId};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    <Column<Object>>{profileSlot},
  ];
}

@DriftAccessor(tables: [Students])
class StudentsDao extends DatabaseAccessor<AppDatabase>
    with _$StudentsDaoMixin {
  StudentsDao(super.db);

  Future<Student?> getProfile() => select(students).getSingleOrNull();

  Future<void> saveProfile(StudentsCompanion profile) async {
    await into(students).insertOnConflictUpdate(profile);
  }
}

@DriftDatabase(tables: [Students], daos: [StudentsDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  AppDatabase.defaults()
    : super(
        driftDatabase(
          name: 'bac_nafa',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ),
      );

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        final rows = await select(students).get();
        if (rows.length > 1) {
          throw StateError(
            'Migration impossible : plusieurs profils locaux existent.',
          );
        }
        await m.addColumn(students, students.profileSlot);
        await customStatement(
          'CREATE UNIQUE INDEX students_profile_slot_unique '
          'ON students (profile_slot)',
        );
      }
    },
  );
}
