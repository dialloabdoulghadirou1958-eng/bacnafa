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
import 'package:bac_nafa/core/widgets/app_states.dart';import 'package:bac_nafa/features/subjects/domain/models/bac_year.dart';
import 'package:bac_nafa/features/subjects/presentation/providers/subjects_providers.dart';

/// Étape 1 du parcours : « Quelle année ? ».
/// L'année cible du profil est mise en évidence pour ancrer l'élève.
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
              padding: const EdgeInsets.only(bottom: 32),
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
                      const SizedBox(height: 26),
                      AppSectionHeading(
                        title: 'Années disponibles',
                        subtitle: '${years.length} sessions à explorer',
                      ),
                      const SizedBox(height: 12),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: years.length,
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 360,
                              mainAxisExtent: 132,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 14,
                            ),
                        itemBuilder: (context, index) {
                          final year = years[index];
                          return _YearCard(
                            year: year,
                            isCurrent: year.year == user.bacYear,
                            onTap: () {
                              ref
                                  .read(selectedYearProvider.notifier)
                                  .set(year);
                              context.push(AppRoutes.series(year.id));
                            },
                          ).withStaggeredEntrance(index: index);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            loading: () => const Padding(
              padding: EdgeInsets.all(20),
              child: AppSkeletonGrid(itemCount: 4),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: palette.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.flag_rounded, size: 14, color: palette.primaryDeep),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              style: AppTextStyles.labelSmall.copyWith(
                color: palette.onPrimaryContainer,
                fontWeight: FontWeight.w800,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _YearCard extends StatelessWidget {
  final BacYear year;
  final bool isCurrent;
  final VoidCallback onTap;

  const _YearCard({
    required this.year,
    required this.isCurrent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      onTap: onTap,
      padding: const EdgeInsets.all(15),
      border: isCurrent
          ? BorderSide(color: palette.primary.withValues(alpha: 0.5), width: 1.6)
          : BorderSide(color: palette.borderSubtle),
      child: Row(
        children: [
          // Numéral géant — l'année comme objet visuel.
          Container(
            width: 74,
            height: 60,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isCurrent ? palette.primary : palette.surfaceContainer,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Text(
              '${year.year}',
              style: AppTextStyles.headlineSmall.copyWith(
                color: isCurrent ? palette.onPrimary : palette.textSecondary,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.2,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'BAC ${year.year}',
                  style: AppTextStyles.titleLarge.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    if (isCurrent) ...[
                      Icon(
                        Icons.verified_rounded,
                        size: 14,
                        color: palette.primary,
                      ),
                      const SizedBox(width: 4),
                    ],
                    Flexible(
                      child: Text(
                        isCurrent ? 'Ton année cible' : 'Voir les épreuves',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: isCurrent
                              ? palette.primaryDeep
                              : palette.textTertiary,
                          fontWeight: isCurrent ? FontWeight.w700 : null,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: isCurrent
                  ? palette.primary.withValues(alpha: 0.10)
                  : palette.surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_forward_rounded,
              color: isCurrent ? palette.primaryDeep : palette.textTertiary,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}
