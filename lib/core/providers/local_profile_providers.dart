import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bac_nafa/core/data/local_profile_repository.dart';
import 'package:bac_nafa/core/models/student_profile.dart';

final localProfileRepositoryProvider = Provider<LocalProfileRepository>(
  (ref) =>
      throw StateError('LocalProfileRepository doit être injecté au démarrage'),
);

final currentUserProvider = FutureProvider<StudentProfile?>((ref) {
  return ref.watch(localProfileRepositoryProvider).readProfile();
});
