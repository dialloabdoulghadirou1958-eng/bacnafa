import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_colors.dart';

/// Bordures discrètes : la hiérarchie vient d'abord de l'espacement et du texte.
class AppBorders {
  AppBorders._();

  static const BorderSide none = BorderSide.none;
  static const BorderSide subtle = BorderSide(color: AppColors.borderSubtle, width: 1);
  static const BorderSide medium = BorderSide(color: AppColors.borderMedium, width: 1);
  static const BorderSide strong = BorderSide(color: AppColors.borderStrong, width: 1);

  static const BorderSide hairline = BorderSide(color: AppColors.borderSubtle);

  static BorderSide tinted(Color color, {double alpha = 0.55}) =>
      const BorderSide(color: AppColors.borderMedium, width: 1);
}
