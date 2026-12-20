import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';
import 'package:bac_nafa/features/subjects/domain/models/bac_year.dart';
import 'package:bac_nafa/features/subjects/presentation/providers/subjects_providers.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';

/// Sélection de l'année : grille compacte de sessions, avec l'année cible repérée.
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
          message: 'Ton profil n’a pas pu être chargé. Ferme puis rouvre l’application.',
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
              padding: const EdgeInsets.only(bottom: 24),
              child: AppResponsiveContent(
                child: Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppPageIntro(
                        eyebrow: 'Bibliothèque',
                        title: 'Choisis ton année',
                        description: 'Accède aux épreuves et aux corrigés de chaque session.',
                        icon: Icons.calendar_month_outlined,
                        trailing: _TargetBadge(label: 'Objectif : BAC ${user.bacYear}'),
                      ),
                      const SizedBox(height: 28),
                      AppSectionHeading(
                        title: 'Sessions disponibles',
                        subtitle: '${years.length} années à explorer',
                      ),
                      const SizedBox(height: 16),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final columns = constraints.maxWidth >= 520 ? 3 : 2;
                          final width = (constraints.maxWidth - (columns - 1) * 12) / columns;
                          return Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: years.indexed.map((record) {
                              return SizedBox(
                                width: width,
                                child: _YearCard(
                                  year: record.$2,
                                  isCurrent: record.$2.year == user.bacYear,
                                  onTap: () {
                                    ref.read(selectedYearProvider.notifier).set(record.$2);
                                    context.push(AppRoutes.series(record.$2.id));
                                  },
                                ).withStaggeredEntrance(index: record.$1),
                              );
                            }).toList(),
                          );
                        },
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
            error: (_, _) => AppErrorState(
              title: 'Impossible de charger les années',
              message: 'Vérifie ta connexion puis réessaie.',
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: palette.textPrimary,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(
          color: palette.surface,
          fontWeight: FontWeight.w700,
        ),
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
    return Material(
      color: palette.surfaceContainerLow,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 136),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.calendar_today_outlined, size: 18, color: palette.textSecondary),
                    const Spacer(),
                    if (isCurrent)
                      Icon(Icons.check_circle_rounded, color: palette.textPrimary, size: 19),
                    if (!isCurrent)
                      Icon(Icons.arrow_outward_rounded, color: palette.textTertiary, size: 18),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  '${year.year}',
                  style: AppTextStyles.displaySmall.copyWith(
                    color: palette.textPrimary,
                    fontSize: 30,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                Text(
                  isCurrent ? 'Ton année cible' : 'Voir la session',
                  style: AppTextStyles.bodySmall.copyWith(color: palette.textSecondary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
