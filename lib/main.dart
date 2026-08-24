import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/data/local/app_database.dart';
import 'core/data/local/drift_profile_repository.dart';
import 'core/providers/local_profile_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  final database = AppDatabase.defaults();
  runApp(
    ProviderScope(
      overrides: [
        localProfileRepositoryProvider.overrideWithValue(
          DriftLocalProfileRepository(database, preferences),
        ),
      ],
      child: const BacNafaApp(),
    ),
  );
}
