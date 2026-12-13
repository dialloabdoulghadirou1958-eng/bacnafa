import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/design/app_borders.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/models/subject.dart';
import 'package:bac_nafa/core/providers/mock_providers.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';
import 'package:bac_nafa/core/services/library_counts.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_progress.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';

/// Accueil « Papier académique » : en-tête crème, salutation serif,
/// progression bordée, raccourcis, matières en liste verticale.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
              message: 'Crée ton profil pour commencer tes révisions.',
            ),
          );
        }
        final subjects = ref.watch(subjectsProvider);
        final favoritesCount = ref.watch(favoritesCountProvider);
        final palette = context.colors;

        return Scaffold(
          body: ListView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 112),
            children: [
              AppResponsiveContent(
                child: Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _TopBar(
                        onProfile: () => context.push(AppRoutes.profile),
                      ).withStaggeredEntrance(index: 0),
                      const SizedBox(height: 26),
                      Text(
                        'BONJOUR, ${user.name.split(' ').first.toUpperCase()}',
                        style: AppTextStyles.eyebrow.copyWith(letterSpacing: 2),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Ta prochaine révision t’attend.',
                        style: AppTextStyles.displayMedium,
                      ),
                      const SizedBox(height: 18),
                      _ProgressCard(
                        progress: user.progress,
                        onResume: () => context.push(AppRoutes.subjects),
                      ).withStaggeredEntrance(index: 1),
                      const SizedBox(height: 28),
                      const AppSectionHeading(
                        title: 'Ton plan de révision',
                        subtitle: 'Des raccourcis pour avancer aujourd’hui',
                      ),
                      const SizedBox(height: 14),
                      _DailyActions(
                        favoritesCount: favoritesCount,
                        onSubjectsTap: () => context.push(AppRoutes.subjects),
                        onLibraryTap: () => context.push(AppRoutes.library),
                      ).withStaggeredEntrance(index: 2),
                      const SizedBox(height: 28),
                      AppSectionHeading(
                        title: 'Tes matières',
                        subtitle: 'Continue là où tu t’es arrêté',
                        actionLabel: 'Tout voir',
                        onAction: () => context.push(AppRoutes.subjects),
                      ),
                      const SizedBox(height: 14),
                      ...subjects.indexed.map(
                        (record) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _SubjectRow(
                            subject: record.$2,
                            onTap: () => context.push(AppRoutes.subjects),
                          ).withStaggeredEntrance(index: record.$1 + 3),
                        ),
                      ),
                      const SizedBox(height: 14),
                      _MotivationCard(
                        progress: user.progress,
                        onTap: () => context.push(AppRoutes.profile),
                      ).withStaggeredEntrance(index: subjects.length + 3),
                      const SizedBox(height: 4),
                      Text(
                        'BacNafa — Sujets, corrections et progression, au même endroit.',
                        style: AppTextStyles.caption.copyWith(
                          color: palette.textTertiary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TopBar extends StatelessWidget {
  final VoidCallback onProfile;

  const _TopBar({required this.onProfile});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final inkLine = dark ? palette.borderMedium : AppColors.ink;
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: inkLine, width: 1.5),
            boxShadow: [
              BoxShadow(color: palette.primary, blurRadius: 0, offset: const Offset(2, 2)),
            ],
          ),
          padding: const EdgeInsets.all(5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: Image.asset('assets/branding/app_icon.png', fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          'BacNafa',
          style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w800),
        ),
        const Spacer(),
        AppPressable(
          onTap: onProfile,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: inkLine, width: 1.5),
            ),
            child: Icon(
              Icons.person_outline_rounded,
              size: 22,
              color: palette.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final double progress;
  final VoidCallback onResume;

  const _ProgressCard({required this.progress, required this.onResume});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      onTap: onResume,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.insights_rounded, color: palette.primaryDeep, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Progression globale',
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              AppProgressLabel(
                progress: progress,
                style: AppTextStyles.headlineSmall.copyWith(
                  color: palette.primaryDeep,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          AppLinearMeter(value: progress, height: 10, color: palette.primary),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Continue ta session en cours',
                  style: AppTextStyles.bodySmall,
                ),
              ),
              Icon(
                Icons.arrow_forward_rounded,
                size: 18,
                color: palette.primaryDeep,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DailyActions extends StatelessWidget {
  final int favoritesCount;
  final VoidCallback onSubjectsTap;
  final VoidCallback onLibraryTap;

  const _DailyActions({
    required this.favoritesCount,
    required this.onSubjectsTap,
    required this.onLibraryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _PlanActionCard(
            icon: Icons.description_rounded,
            label: 'Un sujet',
            detail: 'Lire & comprendre',
            color: context.colors.primaryDeep,
            onTap: onSubjectsTap,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _PlanActionCard(
            icon: Icons.star_rounded,
            label: 'Mes favoris',
            detail: '$favoritesCount enregistré${favoritesCount > 1 ? 's' : ''}',
            color: context.colors.star,
            onTap: onLibraryTap,
          ),
        ),
      ],
    );
  }
}

class _PlanActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String detail;
  final Color color;
  final VoidCallback onTap;

  const _PlanActionCard({
    required this.icon,
    required this.label,
    required this.detail,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIconTile(icon: icon, color: color, size: 42, iconSize: 20),
              const Spacer(),
              Icon(
                Icons.arrow_outward_rounded,
                color: palette.primaryDeep,
                size: 18,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            label,
            style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w800),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            detail,
            style: AppTextStyles.labelSmall.copyWith(color: palette.textTertiary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _MotivationCard extends StatelessWidget {
  final double progress;
  final VoidCallback onTap;

  const _MotivationCard({required this.progress, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      onTap: onTap,
      padding: const EdgeInsets.all(18),
      border: AppBorders.none,
      shadows: const [
        BoxShadow(color: Color(0xFFE85D1A), blurRadius: 0, offset: Offset(4, 4)),
      ],
      color: AppColors.ink,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: AppColors.background, width: 1.5),
            ),
            child: Icon(
              Icons.local_fire_department_rounded,
              color: palette.primary,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Petit pas, grand résultat',
                  style: AppTextStyles.headlineSmall.copyWith(
                    color: AppColors.background,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Tu as déjà ${(progress * 100).round()}% du chemin. Continue avec une courte session.',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.background.withValues(alpha: 0.75),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.arrow_forward_rounded,
            color: AppColors.background,
            size: 20,
          ),
        ],
      ),
    );
  }
}

class _SubjectRow extends StatelessWidget {
  final CoreSubject subject;
  final VoidCallback onTap;

  const _SubjectRow({required this.subject, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIconTile(
                icon: subject.icon,
                color: subject.color,
                size: 44,
                iconSize: 21,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject.name,
                      style: AppTextStyles.titleMedium.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subject.description,
                      style: AppTextStyles.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_rounded,
                size: 18,
                color: palette.primaryDeep,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: AppLinearMeter(
                  value: subject.progress,
                  height: 7,
                  color: subject.color,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${(subject.progress * 100).round()}%',
                style: AppTextStyles.labelMedium.copyWith(
                  color: subject.color,
                  fontWeight: FontWeight.w800,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
