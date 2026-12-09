import 'package:material_ui/material_ui.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';

/// Bordures sémantiques (thème clair).
/// Dans les composants, préférer `context.colors.borderSubtle` pour
/// la cohérence sombre.
class AppBorders {
  AppBorders._();

  static BorderSide get none => BorderSide.none;

  static BorderSide get subtle =>
      const BorderSide(color: AppColors.borderSubtle, width: 1.0);

  static BorderSide get medium =>
      const BorderSide(color: AppColors.borderMedium, width: 1.0);

  static BorderSide get strong =>
      const BorderSide(color: AppColors.borderStrong, width: 1.0);

  static BorderSide get focus =>
      const BorderSide(color: AppColors.primary, width: 2.0);

  static BorderSide get error =>
      const BorderSide(color: AppColors.error, width: 1.0);

  static BorderSide get success =>
      const BorderSide(color: AppColors.success, width: 1.0);
}
