import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_colors.dart';

/// BacNafa « Papier académique » — bordures : encre 1,5 sur les fiches,
/// filet sable pour les séparateurs internes.
class AppBorders {
  AppBorders._();

  static const BorderSide none = BorderSide.none;
  static const BorderSide subtle = BorderSide(color: AppColors.ink, width: 1.5);
  static const BorderSide medium = BorderSide(color: AppColors.ink, width: 1.5);
  static const BorderSide strong = BorderSide(color: AppColors.ink, width: 2);

  /// Filet clair (séparateurs internes, champs secondaires).
  static const BorderSide hairline = BorderSide(color: AppColors.borderMedium);

  /// Bordure tonale pour cartes accentuées.
  static BorderSide tinted(Color color, {double alpha = 0.55}) =>
      BorderSide(color: color.withValues(alpha: alpha), width: 1.5);
}
