import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bac_nafa/core/data/local/app_database.dart';
import 'package:bac_nafa/core/data/local/drift_profile_repository.dart';
import 'package:bac_nafa/core/data/local_profile_repository.dart';
import 'package:bac_nafa/core/models/student_profile.dart';

void main() {
  late Directory temporaryDirectory;
  late String databasePath;

  setUp(() async {
    temporaryDirectory = await Directory.systemTemp.createTemp('bac_nafa_');
    databasePath = '${temporaryDirectory.path}/profile.sqlite';
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() async {
    if (await temporaryDirectory.exists()) {
      await temporaryDirectory.delete(recursive: true);
    }
  });

  AppDatabase openDatabase() => AppDatabase(NativeDatabase(File(databasePath)));

  StudentProfile createProfile() => StudentProfile(
    localId: createLocalId(),
    firstName: 'Mariame',
    lastName: 'Camara',
    city: 'Kindia',
    school: 'Lycée 28 Septembre',
    bacSeries: 'Sciences Expérimentales',
    bacYear: 2026,
    goals: ['Réviser', 'Réussir'],
    progress: 0.25,
    createdAt: DateTime.utc(2026, 1, 1),
    updatedAt: DateTime.utc(2026, 1, 2),
  );

  test('une nouvelle base ne contient aucun profil', () async {
    final database = openDatabase();
    final preferences = await SharedPreferences.getInstance();
    final repository = DriftLocalProfileRepository(database, preferences);

    expect(await repository.readProfile(), isNull);
    expect(await repository.readFirstLaunch(), isTrue);
    await database.close();
  });

  test(
    'une instance B restaure le profil sauvegardé par une instance A',
    () async {
      final preferences = await SharedPreferences.getInstance();
      final profile = createProfile();
      final firstDatabase = openDatabase();
      final firstRepository = DriftLocalProfileRepository(
        firstDatabase,
        preferences,
      );

      await firstRepository.saveProfile(profile);
      await firstDatabase.close();

      final secondDatabase = openDatabase();
      final secondRepository = DriftLocalProfileRepository(
        secondDatabase,
        preferences,
      );
      final restored = await secondRepository.readProfile();

      expect(restored?.localId, profile.localId);
      expect(restored?.serverId, isNull);
      expect(restored?.firstName, profile.firstName);
      expect(restored?.lastName, profile.lastName);
      expect(restored?.city, profile.city);
      expect(restored?.school, profile.school);
      expect(restored?.bacSeries, profile.bacSeries);
      expect(restored?.bacYear, profile.bacYear);
      expect(restored?.goals, profile.goals);
      expect(restored?.syncStatus, ProfileSyncStatus.pending);
      expect(
        restored?.createdAt?.millisecondsSinceEpoch,
        profile.createdAt?.millisecondsSinceEpoch,
      );
      expect(restored?.updatedAt, isNotNull);
      expect(await secondRepository.readFirstLaunch(), isFalse);
      await secondDatabase.close();
    },
  );

  test(
    'une mise à jour conserve le localId et remplace les données métier',
    () async {
      final database = openDatabase();
      final preferences = await SharedPreferences.getInstance();
      final repository = DriftLocalProfileRepository(database, preferences);
      final profile = createProfile();

      await repository.saveProfile(profile);
      await repository.saveProfile(profile.copyWith(firstName: 'Aïssatou'));
      final restored = await repository.readProfile();

      expect(restored?.localId, profile.localId);
      expect(restored?.firstName, 'Aïssatou');
      expect(
        restored?.createdAt?.millisecondsSinceEpoch,
        profile.createdAt?.millisecondsSinceEpoch,
      );
      await database.close();
    },
  );

  test('une seconde création met à jour le profil existant', () async {
    final database = openDatabase();
    final preferences = await SharedPreferences.getInstance();
    final repository = DriftLocalProfileRepository(database, preferences);

    final firstProfile = createProfile();
    final secondProfile = firstProfile.copyWith(firstName: 'Aïssatou');
    await repository.saveProfile(firstProfile);
    await repository.saveProfile(secondProfile);

    final restored = await repository.readProfile();
    expect(await database.select(database.students).get(), hasLength(1));
    expect(restored?.localId, firstProfile.localId);
    expect(restored?.firstName, 'Aïssatou');
    await database.close();
  });

  test(
    'une ancienne donnée SharedPreferences est migrée une seule fois',
    () async {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString(
        'local_student_profile',
        '{"localId":"legacy-id","serverId":"server-id",'
            '"syncStatus":"synced",'
            '"firstName":"A","lastName":"B","city":"Kindia",'
            '"school":"Lycée","bacSeries":"Sciences","bacYear":2026,'
            '"goals":["Réussir"],"progress":0.5}',
      );
      await preferences.setBool('is_first_launch', false);
      final database = openDatabase();
      final repository = DriftLocalProfileRepository(database, preferences);

      final migrated = await repository.readProfile();

      expect(migrated?.localId, 'legacy-id');
      expect(migrated?.serverId, 'server-id');
      expect(migrated?.syncStatus, ProfileSyncStatus.synced);
      expect(migrated?.goals, ['Réussir']);
      expect(preferences.getString('local_student_profile'), isNull);
      expect(preferences.getBool('is_first_launch'), isNull);
      await database.close();

      final secondDatabase = openDatabase();
      final secondRepository = DriftLocalProfileRepository(
        secondDatabase,
        preferences,
      );
      final restoredAgain = await secondRepository.readProfile();

      expect(restoredAgain?.localId, 'legacy-id');
      expect(await secondDatabase.studentsDao.getProfile(), isNotNull);
      expect(
        await secondDatabase.select(secondDatabase.students).get(),
        hasLength(1),
      );
      await secondDatabase.close();
    },
  );

  test('une valeur syncStatus inconnue revient à pending', () async {
    final database = openDatabase();
    final preferences = await SharedPreferences.getInstance();
    await database.studentsDao.saveProfile(
      StudentsCompanion.insert(
        localId: 'stable-id',
        firstName: 'A',
        lastName: 'B',
        city: 'Kindia',
        series: 'Sciences',
        bacYear: 2026,
        syncStatus: 'unknown',
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      ),
    );
    final repository = DriftLocalProfileRepository(database, preferences);

    final restored = await repository.readProfile();

    expect(restored?.localId, 'stable-id');
    expect(restored?.syncStatus, ProfileSyncStatus.pending);
    await database.close();
  });

  test('des données legacy invalides sont rejetées sans exception', () async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString('local_student_profile', '{invalid-json');
    final database = openDatabase();
    final repository = DriftLocalProfileRepository(database, preferences);

    expect(await repository.readProfile(), isNull);
    expect(await repository.readFirstLaunch(), isTrue);
    await database.close();
  });
}
