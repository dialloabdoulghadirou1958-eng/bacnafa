import 'package:material_ui/material_ui.dart';
import 'package:flutter_driver/driver_extension.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/data/local/app_database.dart';
import 'core/data/local/drift_profile_repository.dart';
import 'core/providers/local_profile_providers.dart';

Future<void> main() async {
  // Active Flutter Driver uniquement pour les tests automatisés :
  // flutter run --dart-define=ENABLE_FLUTTER_DRIVER=true
  // Doit passer avant toute initialisation de binding.
  if (const bool.fromEnvironment('ENABLE_FLUTTER_DRIVER')) {
    enableFlutterDriverExtension();
  }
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
