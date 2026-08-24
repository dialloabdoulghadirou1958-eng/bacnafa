enum ProfileSyncStatus { pending, synced, failed }

class StudentProfile {
  final String localId;
  final String? serverId;
  final ProfileSyncStatus syncStatus;
  final String firstName;
  final String lastName;
  final String city;
  final String school;
  final String bacSeries;
  final int bacYear;
  final List<String> goals;
  final double progress;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const StudentProfile({
    required this.localId,
    this.serverId,
    this.syncStatus = ProfileSyncStatus.pending,
    required this.firstName,
    required this.lastName,
    required this.city,
    this.school = '',
    required this.bacSeries,
    required this.bacYear,
    this.goals = const [],
    required this.progress,
    this.createdAt,
    this.updatedAt,
  });

  String get id => localId;
  String get name => '$firstName $lastName'.trim();

  StudentProfile copyWith({
    String? firstName,
    String? lastName,
    String? city,
    String? school,
    String? bacSeries,
    int? bacYear,
    List<String>? goals,
    double? progress,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return StudentProfile(
      localId: localId,
      serverId: serverId,
      syncStatus: syncStatus,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      city: city ?? this.city,
      school: school ?? this.school,
      bacSeries: bacSeries ?? this.bacSeries,
      bacYear: bacYear ?? this.bacYear,
      goals: goals ?? this.goals,
      progress: progress ?? this.progress,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
