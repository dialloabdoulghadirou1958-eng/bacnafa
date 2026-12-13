import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';
import 'package:bac_nafa/features/subjects/domain/models/bac_year.dart';
import 'package:bac_nafa/features/subjects/presentation/providers/subjects_providers.dart';

/// Étape 1 « Papier académique » : les années en grandes lignes
/// numérotées pleine largeur, l'année cible en pastille orange.
class YearsPage extends ConsumerWidget {
  const YearsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final yearsAsync = ref.watch(yearsListProvider);
    final userAsync = ref.watch(currentUserProvider);
    return userAsync.when(
      loading: () => const Scaffold(body: Center(child: AppLaunchLoader())),
      error: (_, _) => const Scaffold(
        body: AppErrorState(
          title: 'Profil indisponible',
          message:
              'Ton profil n’a pas pu être chargé. Ferme puis rouvre l’application.',
        ),
      ),
      data: (user) {
        if (user == null) {
          return const Scaffold(
            body: AppErrorState(
              title: 'Profil indisponible',
              message: 'Crée ton profil pour accéder aux sujets.',
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(title: const Text('Sujets du Bac')),
          body: yearsAsync.when(
            data: (years) => SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 112),
              child: AppResponsiveContent(
                child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppPageIntro(
                        eyebrow: 'Bibliothèque de sujets',
                        title: 'Choisis ton année',
                        description:
                            'Retrouve les épreuves et corrections qui correspondent à ton objectif.',
                        icon: Icons.calendar_month_rounded,
                        trailing: _TargetBadge(label: 'Cible ${user.bacYear}'),
                      ),
                      const SizedBox(height: 24),
                      AppSectionHeading(
                        title: 'Années disponibles',
                        subtitle: '${years.length} sessions à explorer',
                      ),
                      const SizedBox(height: 14),
                      ...years.indexed.map(
                        (record) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _YearRow(
                            year: record.$2,
                            isCurrent: record.$2.year == user.bacYear,
                            onTap: () {
                              ref
                                  .read(selectedYearProvider.notifier)
                                  .set(record.$2);
                              context.push(AppRoutes.series(record.$2.id));
                            },
                          ).withStaggeredEntrance(index: record.$1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            loading: () => const Padding(
              padding: EdgeInsets.all(20),
              child: AppSkeletonList(itemCount: 4),
            ),
            error: (error, _) => AppErrorState(
              title: 'Impossible de charger les années',
              message:
                  'Vérifie ta connexion puis réessaie. Les sujets déjà consultés restent dans ta bibliothèque.',
              onRetry: () => ref.invalidate(yearsListProvider),
            ),
          ),
        );
      },
    );
  }
}

class _TargetBadge extends StatelessWidget {
  final String label;

  const _TargetBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
        color: palette.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(
          color: dark ? palette.borderMedium : AppColors.ink,
          width: 1.4,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.flag_rounded, size: 14, color: palette.primaryDeep),
          const SizedBox(width: 5),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: palette.onPrimaryContainer,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _YearRow extends StatelessWidget {
  final BacYear year;
  final bool isCurrent;
  final VoidCallback onTap;

  const _YearRow({required this.year, required this.isCurrent, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final inkLine = dark ? palette.borderMedium : AppColors.ink;
    return AppCardPremium(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(18, 14, 14, 14),
      color: isCurrent ? palette.primaryContainer : null,
      child: Row(
        children: [
          Text(
            '${year.year}',
            style: AppTextStyles.displaySmall.copyWith(
              fontSize: 34,
              color: isCurrent ? palette.primaryDeep : palette.textPrimary,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'BAC ${year.year}',
                  style: AppTextStyles.titleLarge.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  isCurrent ? 'Ton année cible' : 'Voir les épreuves',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isCurrent ? palette.primaryDeep : palette.textTertiary,
                    fontWeight: isCurrent ? FontWeight.w700 : null,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(AppRadius.sm),
              border: Border.all(color: inkLine, width: 1.4),
            ),
            child: Icon(
              Icons.arrow_forward_rounded,
              size: 18,
              color: isCurrent ? palette.primaryDeep : palette.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
