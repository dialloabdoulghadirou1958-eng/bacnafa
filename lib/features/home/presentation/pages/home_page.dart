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
import 'package:bac_nafa/core/providers/mock_providers.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';
import 'package:bac_nafa/core/services/library_counts.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                    padding: const EdgeInsets.fromLTRB(0, 24, 0, 36),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        const AppSectionHeading(
                          title: 'Ton plan de révision',
                          subtitle: 'Des raccourcis pour avancer aujourd’hui',
                        ),
                        const SizedBox(height: 12),
                        _DailyActions(
                          favoritesCount: favoritesCount,
                          onSubjectsTap: () => context.push(AppRoutes.subjects),
                          onLibraryTap: () => context.push('/library'),
                        ).withStaggeredEntrance(index: 0),
                        const SizedBox(height: 28),
                        AppSectionHeading(
                          title: 'Tes matières',
                          subtitle: 'Continue là où tu t’es arrêté',
                          actionLabel: 'Tout voir',
                          onAction: () => context.push(AppRoutes.subjects),
                        ),
                        const SizedBox(height: 14),
                        _SubjectCollection(
                          subjects: subjects,
                          onTap: () => context.push(AppRoutes.subjects),
                        ).withStaggeredEntrance(index: 1),
                        const SizedBox(height: 28),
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
      expandedHeight: 244,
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
              backgroundColor: Colors.white.withValues(alpha: 0.16),
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.person_rounded, size: 21),
            tooltip: 'Mon profil',
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.heroDeep, AppColors.heroMiddle],
            ),
          ),
          child: Stack(
            children: [
              // Halo décoratif — cercle concentrique discret.
              Positioned(
                top: -46,
                right: -38,
                child: IgnorePointer(
                  child: Container(
                    width: 168,
                    height: 168,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.06),
                        width: 18,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: -30,
                right: 96,
                child: IgnorePointer(
                  child: Container(
                    width: 86,
                    height: 86,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.tertiary.withValues(alpha: 0.16),
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 26, 24, 12),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1020),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'BONJOUR, ${userName.split(' ').first.toUpperCase()}',
                            style: AppTextStyles.labelSmall.copyWith(
                              color: Colors.white.withValues(alpha: 0.76),
                              letterSpacing: 1.2,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 7),
                          Text(
                            'Prêt pour ta prochaine révision ?',
                            style: AppTextStyles.displaySmall.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              height: 1.04,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 10),
                          _ProgressSummary(
                            progress: progress,
                            onResume: onResume,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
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
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 11),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(AppRadius.medium),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Row(
        children: [
          const Icon(Icons.insights_rounded, color: Colors.white, size: 18),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Progression globale',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: Colors.white.withValues(alpha: 0.78),
                  ),
                ),
                const SizedBox(height: 5),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: progress),
                    duration: MediaQuery.of(context).disableAnimations
                        ? Duration.zero
                        : const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) => LinearProgressIndicator(
                      value: value,
                      minHeight: 7,
                      backgroundColor: Colors.white.withValues(alpha: 0.18),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: progress),
            duration: MediaQuery.of(context).disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 500),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => Text(
              '${(value * 100).round()}%',
              style: AppTextStyles.titleMedium.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: onResume,
            tooltip: 'Reprendre ma révision',
            style: IconButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.16),
              foregroundColor: Colors.white,
              minimumSize: const Size(48, 48),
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
        color: AppColors.secondary,
        onTap: onSubjectsTap,
      ),
      _PlanAction(
        icon: Icons.bookmark_rounded,
        label: 'Mes favoris',
        detail: '$favoritesCount enregistré${favoritesCount > 1 ? 's' : ''}',
        color: AppColors.warning,
        onTap: onLibraryTap,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 640) {
          // Hauteur bornée : les cartes contiennent des Spacer, impossible
          // dans une hauteur non contrainte (CustomScrollView → infini).
          return SizedBox(
            height: 112,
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
          height: 112,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: actions.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) => SizedBox(
              width: 158,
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
    return AppCardPremium(
      onTap: action.onTap,
      padding: const EdgeInsets.all(13),
      shadows: AppShadows.subtle,
      border: AppBorders.subtle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: action.color.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(action.icon, color: action.color, size: 18),
              ),
              const Spacer(),
              Icon(Icons.arrow_outward_rounded, color: action.color, size: 17),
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
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.textTertiary,
            ),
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
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.heroEnd, AppColors.primary],
          ),
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
              ),
              child: const Icon(
                Icons.local_fire_department_rounded,
                color: AppColors.tertiaryContainer,
                size: 24,
              ),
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
              mainAxisExtent: 126,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) =>
                _SubjectCard(subject: subjects[index], onTap: onTap),
          );
        }

        return SizedBox(
          height: 126,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: subjects.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) => SizedBox(
              width: 158,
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
    return AppCardPremium(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      shadows: AppShadows.soft,
      border: AppBorders.subtle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: subject.color.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(subject.icon, color: subject.color, size: 20),
              ),
              const Spacer(),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textTertiary,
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
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: subject.progress,
                    minHeight: 5,
                    backgroundColor: AppColors.surfaceContainer,
                    valueColor: AlwaysStoppedAnimation<Color>(subject.color),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${(subject.progress * 100).round()}%',
                style: AppTextStyles.labelSmall.copyWith(
                  color: subject.color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
