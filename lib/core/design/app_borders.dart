import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_colors.dart';

/// BacNafa « Émeraude » — bordures normalisées.
class AppBorders {
  AppBorders._();

  static const BorderSide none = BorderSide.none;
  static const BorderSide subtle = BorderSide(color: AppColors.borderSubtle);
  static const BorderSide medium = BorderSide(color: AppColors.borderMedium);
  static const BorderSide strong = BorderSide(color: AppColors.borderStrong);

  /// Bordure tonale pour cartes accentuées.
  static BorderSide tinted(Color color, {double alpha = 0.18}) =>
      BorderSide(color: color.withValues(alpha: alpha));
}
