import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/app/theme/app_theme.dart';
import 'package:bac_nafa/core/design/app_borders.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/design/app_shadows.dart';
import 'package:bac_nafa/core/models/subject.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';
import 'package:bac_nafa/core/providers/mock_providers.dart';
import 'package:bac_nafa/core/services/library_counts.dart';
import 'package:bac_nafa/core/widgets/app_backdrop.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_progress.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';

/// Accueil — la mission de BacNafa en un écran : reprendre ses révisions,
/// accéder aux matières, retrouver ses favoris, suivre sa progression.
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

        return Scaffold(
          body: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _HomeHero(
                userName: user.name,
                progress: user.progress,
                onResume: () => context.push(AppRoutes.subjects),
              ),
              SliverToBoxAdapter(
                child: AppResponsiveContent(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 22, 0, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const AppSectionHeading(
                          title: 'Ton plan de révision',
                          subtitle: 'Des raccourcis pour avancer aujourd’hui',
                        ),
                        const SizedBox(height: 12),
                        _DailyActions(
                          favoritesCount: favoritesCount,
                          onSubjectsTap: () => context.push(AppRoutes.subjects),
                          onLibraryTap: () => context.push(AppRoutes.library),
                        ).withStaggeredEntrance(index: 0),
                        const SizedBox(height: 26),
                        AppSectionHeading(
                          title: 'Tes matières',
                          subtitle: 'Continue là où tu t’es arrêté',
                          actionLabel: 'Tout voir',
                          onAction: () => context.push(AppRoutes.subjects),
                        ),
                        const SizedBox(height: 12),
                        _SubjectCollection(
                          subjects: subjects,
                          onTap: () => context.push(AppRoutes.subjects),
                        ).withStaggeredEntrance(index: 1),
                        const SizedBox(height: 26),
                        _MotivationCard(
                          progress: user.progress,
                          onTap: () => context.push(AppRoutes.profile),
                        ).withStaggeredEntrance(index: 2),
                      ],
                    ),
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

/// Héros émeraude : salutation + progression globale.
class _HomeHero extends StatelessWidget {
  final String userName;
  final double progress;
  final VoidCallback onResume;

  const _HomeHero({
    required this.userName,
    required this.progress,
    required this.onResume,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 236,
      backgroundColor: AppColors.heroDeep,
      foregroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: AppTheme.lightOnDarkStatusBar,
      title: Text(
        'BacNafa',
        style: AppTextStyles.titleLarge.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w800,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: IconButton.filledTonal(
            onPressed: () => context.push(AppRoutes.profile),
            style: IconButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.15),
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.person_rounded, size: 20),
            tooltip: 'Mon profil',
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: AppBackdrop(
          shapePositions: const [
            Alignment(-0.7, -0.8),
            Alignment(0.95, 0.5),
            Alignment(-0.3, 1.1),
          ],
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'BONJOUR, ${userName.split(' ').first.toUpperCase()}',
                        style: AppTextStyles.eyebrow.copyWith(
                          color: AppColors.primaryStrong,
                          letterSpacing: 1.3,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Ta prochaine révision t’attend.',
                        style: AppTextStyles.displaySmall.copyWith(
                          color: Colors.white,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 12),
                      _ProgressSummary(
                        progress: progress,
                        onResume: onResume,
                      ),
                      const SizedBox(height: 6),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressSummary extends StatelessWidget {
  final double progress;
  final VoidCallback onResume;

  const _ProgressSummary({required this.progress, required this.onResume});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(13, 11, 10, 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: Row(
        children: [
          const Icon(Icons.insights_rounded, color: Colors.white, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Progression globale',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: Colors.white.withValues(alpha: 0.80),
                  ),
                ),
                const SizedBox(height: 6),
                AppLinearMeter(
                  value: progress,
                  height: 7,
                  color: Colors.white,
                  trackColor: Colors.white.withValues(alpha: 0.2),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          AppProgressLabel(
            progress: progress,
            style: AppTextStyles.titleMedium.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(width: 6),
          IconButton(
            onPressed: onResume,
            tooltip: 'Reprendre ma révision',
            style: IconButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.16),
              foregroundColor: Colors.white,
              minimumSize: const Size(46, 46),
            ),
            icon: const Icon(Icons.arrow_forward_rounded, size: 18),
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
    final actions = [
      _PlanAction(
        icon: Icons.description_rounded,
        label: 'Un sujet',
        detail: 'Lire & comprendre',
        color: context.colors.primary,
        onTap: onSubjectsTap,
      ),
      _PlanAction(
        icon: Icons.star_rounded,
        label: 'Mes favoris',
        detail: '$favoritesCount enregistré${favoritesCount > 1 ? 's' : ''}',
        color: context.colors.star,
        onTap: onLibraryTap,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 640) {
          return SizedBox(
            height: 110,
            child: Row(
              children: actions
                  .map(
                    (action) => Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: action == actions.last ? 0 : 12,
                        ),
                        child: _PlanActionCard(action: action),
                      ),
                    ),
                  )
                  .toList(),
            ),
          );
        }

        return SizedBox(
          height: 110,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: actions.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) => SizedBox(
              width: 164,
              child: _PlanActionCard(action: actions[index]),
            ),
          ),
        );
      },
    );
  }
}

class _PlanAction {
  final IconData icon;
  final String label;
  final String detail;
  final Color color;
  final VoidCallback onTap;

  const _PlanAction({
    required this.icon,
    required this.label,
    required this.detail,
    required this.color,
    required this.onTap,
  });
}

class _PlanActionCard extends StatelessWidget {
  final _PlanAction action;

  const _PlanActionCard({required this.action});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      onTap: action.onTap,
      padding: const EdgeInsets.all(13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIconTile(icon: action.icon, color: action.color, size: 34, iconSize: 17),
              const Spacer(),
              Icon(
                Icons.arrow_outward_rounded,
                color: palette.textTertiary,
                size: 16,
              ),
            ],
          ),
          const Spacer(),
          Text(
            action.label,
            style: AppTextStyles.titleSmall.copyWith(
              fontWeight: FontWeight.w800,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            action.detail,
            style: AppTextStyles.labelSmall,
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
    return AppCardPremium(
      onTap: onTap,
      padding: EdgeInsets.zero,
      shadows: AppShadows.medium,
      border: AppBorders.none,
      child: Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.heroMiddle, AppColors.primaryDeep],
          ),
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Row(
          children: [
            AppIconTile(
              icon: Icons.local_fire_department_rounded,
              color: context.colors.accent,
              size: 46,
              iconSize: 23,
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Petit pas, grand résultat',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tu as déjà ${(progress * 100).round()}% du chemin. Continue avec une courte session.',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: Colors.white.withValues(alpha: 0.82),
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
              color: Colors.white,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

class _SubjectCollection extends StatelessWidget {
  final List<CoreSubject> subjects;
  final VoidCallback onTap;

  const _SubjectCollection({required this.subjects, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 720) {
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: subjects.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 240,
              mainAxisExtent: 122,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) =>
                _SubjectCard(subject: subjects[index], onTap: onTap),
          );
        }

        return SizedBox(
          height: 122,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: subjects.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) => SizedBox(
              width: 160,
              child: _SubjectCard(subject: subjects[index], onTap: onTap),
            ),
          ),
        );
      },
    );
  }
}

class _SubjectCard extends StatelessWidget {
  final CoreSubject subject;
  final VoidCallback onTap;

  const _SubjectCard({required this.subject, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIconTile(
                icon: subject.icon,
                color: subject.color,
                size: 36,
                iconSize: 18,
              ),
              const Spacer(),
              Icon(
                Icons.chevron_right_rounded,
                color: palette.textTertiary,
                size: 20,
              ),
            ],
          ),
          const Spacer(),
          Text(
            subject.name,
            style: AppTextStyles.titleSmall.copyWith(
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              Expanded(
                child: AppLinearMeter(
                  value: subject.progress,
                  height: 5,
                  color: subject.color,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${(subject.progress * 100).round()}%',
                style: AppTextStyles.labelSmall.copyWith(
                  color: subject.color,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Loader de lancement interne (chargement du profil) : AppLaunchLoader
/// est fourni par app_states.dart.
