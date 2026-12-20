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
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 120),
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
                      const SizedBox(height: 22),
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
                      const SizedBox(height: 24),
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
    final inkLine = palette.borderSubtle;
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: palette.primaryContainer,
            borderRadius: BorderRadius.circular(15),
          ),
          padding: const EdgeInsets.all(5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(11),
            child: Image.asset('assets/branding/app_icon.png', fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          'BacNafa',
          style: AppTextStyles.titleLarge.copyWith(
            color: palette.textPrimary,
            fontWeight: FontWeight.w800,
          ),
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
    final safeProgress = progress.clamp(0.0, 1.0);
    return AppCardPremium(
      onTap: onResume,
      color: AppColors.heroDeep,
      border: AppBorders.none,
      borderRadius: 24,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.insights_rounded, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  'Ta progression',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ),
              AppProgressLabel(
                progress: safeProgress,
                style: AppTextStyles.headlineLarge.copyWith(
                  color: Colors.white,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          AppLinearMeter(
            value: safeProgress,
            height: 9,
            color: const Color(0xFF5EEAD4),
            trackColor: Colors.white.withValues(alpha: 0.16),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  safeProgress == 0
                      ? 'Commence par une première matière'
                      : 'Continue ta préparation, à ton rythme',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.white.withValues(alpha: 0.78),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_rounded, size: 19, color: Colors.white),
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
      padding: const EdgeInsets.all(16),
      color: palette.surfaceContainerLow,
      border: AppBorders.none,
      shadows: const [],
      borderRadius: 20,
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: palette.tertiaryContainer,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              Icons.lightbulb_outline_rounded,
              color: palette.onTertiaryContainer,
              size: 22,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Un conseil pour progresser',
                  style: AppTextStyles.titleSmall.copyWith(
                    color: palette.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  progress <= 0
                      ? 'Choisis une matière et commence par un exercice.'
                      : 'La régularité compte plus qu’une longue séance.',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: palette.textTertiary),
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
