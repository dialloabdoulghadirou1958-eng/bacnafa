import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/widgets/app_button.dart';

/// Page 404 — jamais un message technique brut : un écran d'accueil
/// clair avec un chemin de retour évident.
class NotFoundPage extends StatelessWidget {
  final String? details;

  const NotFoundPage({super.key, this.details});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: palette.primaryContainer,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Icon(
                  Icons.compass_calibration_rounded,
                  color: palette.primaryDeep,
                  size: 34,
                ),
              ),
              const SizedBox(height: 18),
              Text('Page introuvable', style: AppTextStyles.headlineSmall),
              const SizedBox(height: 6),
              Text(
                'Cette page n’existe pas ou a été déplacée. Reviens à l’accueil pour continuer tes révisions.',
                style: AppTextStyles.bodySmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 22),
              AppPrimaryButton(
                text: 'Retour à l’accueil',
                icon: Icons.home_rounded,
                onPressed: () => context.go(AppRoutes.home),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
