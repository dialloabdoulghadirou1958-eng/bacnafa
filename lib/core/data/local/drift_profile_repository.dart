import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:drift/drift.dart' show Value;
import 'package:bac_nafa/core/data/local/app_database.dart';
import 'package:bac_nafa/core/data/local_profile_repository.dart';
import 'package:bac_nafa/core/models/student_profile.dart';

class DriftLocalProfileRepository implements LocalProfileRepository {
  static const _legacyProfileKey = 'local_student_profile';
  static const _legacyFirstLaunchKey = 'is_first_launch';

  final AppDatabase _database;
  final SharedPreferences _preferences;
  Future<void>? _migration;

  DriftLocalProfileRepository(this._database, this._preferences);

  StudentsDao get _dao => _database.studentsDao;

  @override
  Future<StudentProfile?> readProfile() async {
    await _migrateLegacyProfile();
    try {
      final row = await _dao.getProfile();
      return row == null ? null : _fromRow(row);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<bool> readFirstLaunch() async => (await readProfile()) == null;

  @override
  Future<void> saveProfile(StudentProfile profile) async {
    final now = DateTime.now().toUtc();
    final existing = await _dao.getProfile();
    await _dao.saveProfile(
      StudentsCompanion(
        localId: Value(existing?.localId ?? profile.localId),
        serverId: Value(profile.serverId),
        firstName: Value(profile.firstName),
        lastName: Value(profile.lastName),
        city: Value(profile.city),
        school: Value(profile.school.isEmpty ? null : profile.school),
        series: Value(profile.bacSeries),
        bacYear: Value(profile.bacYear),
        objectives: Value(
          profile.goals.isEmpty ? null : jsonEncode(profile.goals),
        ),
        syncStatus: Value(profile.syncStatus.name),
        createdAt: Value(existing?.createdAt ?? profile.createdAt ?? now),
        updatedAt: Value(existing == null ? profile.updatedAt ?? now : now),
        progress: Value(profile.progress),
        profileSlot: const Value(1),
      ),
    );
  }

  Future<void> _migrateLegacyProfile() {
    return _migration ??= _performMigration();
  }

  Future<void> _performMigration() async {
    String? encoded;
    try {
      encoded = _preferences.getString(_legacyProfileKey);
    } catch (_) {
      return;
    }
    if (encoded == null) {
      await _preferences.remove(_legacyFirstLaunchKey);
      return;
    }

    final StudentProfile profile;
    try {
      final json = jsonDecode(encoded);
      if (json is! Map<String, dynamic>) throw const FormatException();
      profile = _profileFromLegacyJson(json);
    } catch (_) {
      // Invalid legacy data is discarded so a clean onboarding can restart.
      await _preferences.remove(_legacyProfileKey);
      await _preferences.remove(_legacyFirstLaunchKey);
      return;
    }

    try {
      if (await _dao.getProfile() == null) {
        await saveProfile(profile);
      }
      await _preferences.remove(_legacyProfileKey);
      await _preferences.remove(_legacyFirstLaunchKey);
    } catch (_) {
      // Keep legacy data when SQLite is temporarily unavailable.
    }
  }

  static StudentProfile _profileFromLegacyJson(Map<String, dynamic> json) {
    String requiredString(String key) {
      final value = json[key];
      if (value is! String || value.trim().isEmpty) {
        throw const FormatException('Missing profile field');
      }
      return value;
    }

    final bacYear = json['bacYear'];
    if (bacYear is! num) throw const FormatException('Missing bac year');
    final goals = json['goals'];
    return StudentProfile(
      localId: requiredString('localId'),
      serverId: json['serverId'] as String?,
      syncStatus: ProfileSyncStatus.values.firstWhere(
        (status) => status.name == json['syncStatus'],
        orElse: () => ProfileSyncStatus.pending,
      ),
      firstName: requiredString('firstName'),
      lastName: requiredString('lastName'),
      city: requiredString('city'),
      school: json['school'] as String? ?? '',
      bacSeries: requiredString('bacSeries'),
      bacYear: bacYear.toInt(),
      goals: goals is List ? goals.whereType<String>().toList() : const [],
      progress: (json['progress'] as num?)?.toDouble() ?? 0,
    );
  }

  static StudentProfile _fromRow(Student row) {
    final goals = row.objectives;
    final decodedGoals = goals == null ? null : jsonDecode(goals);
    return StudentProfile(
      localId: row.localId,
      serverId: row.serverId,
      syncStatus: ProfileSyncStatus.values.firstWhere(
        (status) => status.name == row.syncStatus,
        orElse: () => ProfileSyncStatus.pending,
      ),
      firstName: row.firstName,
      lastName: row.lastName,
      city: row.city,
      school: row.school ?? '',
      bacSeries: row.series,
      bacYear: row.bacYear,
      goals: decodedGoals is List
          ? decodedGoals.whereType<String>().toList()
          : const [],
      progress: row.progress,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }
}
