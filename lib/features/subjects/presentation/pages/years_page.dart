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
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_skeleton.dart';
import 'package:bac_nafa/features/subjects/domain/models/bac_year.dart';
import 'package:bac_nafa/features/subjects/presentation/providers/subjects_providers.dart';

class YearsPageAsYears extends ConsumerWidget {
  const YearsPageAsYears({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final yearsAsync = ref.watch(yearsListProvider);
    final userAsync = ref.watch(currentUserProvider);
    return userAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (_, _) =>
          const Scaffold(body: Center(child: Text('Profil indisponible'))),
      data: (user) {
        if (user == null) {
          return const Scaffold(
            body: Center(child: Text('Profil indisponible')),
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
                        accent: AppColors.primary,
                        trailing: _IntroBadge(
                          label: 'Cible ${user.bacYear}',
                          icon: Icons.flag_rounded,
                        ),
                      ),
                      const SizedBox(height: 28),
                      AppSectionHeading(
                        title: 'Années disponibles',
                        subtitle: '${years.length} sessions à explorer',
                      ),
                      const SizedBox(height: 14),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: years.length,
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 360,
                              mainAxisExtent: 136,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 14,
                            ),
                        itemBuilder: (context, index) {
                          final year = years[index];
                          return _YearCard(
                            year: year,
                            isCurrent: year.year == user.bacYear,
                            onTap: () {
                              ref.read(selectedYearProvider.notifier).set(year);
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
            error: (error, _) => _SubjectsError(message: '$error'),
          ),
        );
      },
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
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Numéral géant — identité typographique Outfit.
          Container(
            width: 76,
            height: 62,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: isCurrent
                  ? const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.primary, AppColors.secondary],
                    )
                  : null,
              color: isCurrent ? null : palette.surfaceContainer,
              borderRadius: BorderRadius.circular(AppRadius.medium),
            ),
            child: Text(
              '${year.year}',
              style: AppTextStyles.headlineSmall.copyWith(
                color: isCurrent ? Colors.white : palette.textSecondary,
                fontWeight: FontWeight.w700,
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
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isCurrent ? 'Ton année cible' : 'Voir les épreuves',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: palette.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: isCurrent
                  ? AppColors.primary.withValues(alpha: 0.10)
                  : palette.surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_forward_rounded,
              color: isCurrent ? AppColors.primary : palette.textTertiary,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}

class _IntroBadge extends StatelessWidget {
  final String label;
  final IconData icon;

  const _IntroBadge({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 15),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SubjectsError extends StatelessWidget {
  final String message;

  const _SubjectsError({required this.message});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.errorContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.cloud_off_rounded,
                color: AppColors.error,
                size: 30,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Impossible de charger les sujets',
              style: AppTextStyles.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(
              'Vérifie ta connexion puis réessaie. Les sujets déjà consultés restent dans ta bibliothèque.',
              style: AppTextStyles.bodySmall.copyWith(
                color: palette.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
