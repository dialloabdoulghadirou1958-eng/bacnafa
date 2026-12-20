import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/core/models/subject.dart';
import 'package:bac_nafa/core/providers/mock_providers.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';
import 'package:bac_nafa/core/services/library_counts.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_progress.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';

/// Tableau de bord d'étude : priorité à la prochaine action et à la lecture.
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
          message: 'Ton profil n’a pas pu être chargé. Ferme puis rouvre l’application.',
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
        final firstName = user.name.trim().split(RegExp(r'\s+')).first;
        final palette = context.colors;

        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 28),
              children: [
                AppResponsiveContent(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      _HomeTopBar(
                        onProfile: () => context.push(AppRoutes.profile),
                      ).withStaggeredEntrance(index: 0),
                      const SizedBox(height: 34),
                      Text(
                        'TON ESPACE DE RÉVISION',
                        style: AppTextStyles.eyebrow.copyWith(
                          color: palette.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Prêt à réussir${firstName.isEmpty ? ' ?' : ', $firstName ?'}',
                        style: AppTextStyles.displaySmall.copyWith(
                          color: palette.textPrimary,
                          fontSize: 30,
                          height: 1.12,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Avance à ton rythme. Une matière, un sujet, un progrès à la fois.',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: palette.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 26),
                      _ProgressOverview(
                        progress: user.progress,
                        onContinue: () => context.push(AppRoutes.subjects),
                      ).withStaggeredEntrance(index: 1),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Accès rapide',
                              style: AppTextStyles.headlineSmall.copyWith(
                                color: palette.textPrimary,
                              ),
                            ),
                          ),
                          Text(
                            'POUR AUJOURD’HUI',
                            style: AppTextStyles.labelSmall.copyWith(
                              color: palette.textTertiary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _QuickLinks(
                        favoritesCount: favoritesCount,
                        onSubjects: () => context.push(AppRoutes.subjects),
                        onLibrary: () => context.push(AppRoutes.library),
                      ).withStaggeredEntrance(index: 2),
                      const SizedBox(height: 32),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tes matières',
                                  style: AppTextStyles.headlineSmall.copyWith(
                                    color: palette.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Reprends là où tu en étais',
                                  style: AppTextStyles.bodySmall.copyWith(
                                    color: palette.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () => context.push(AppRoutes.subjects),
                            child: const Text('Tout voir'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (subjects.isEmpty)
                        const _NoSubjects()
                      else
                        ...subjects.indexed.map(
                          (entry) => _SubjectListItem(
                            subject: entry.$2,
                            onTap: () => context.push(AppRoutes.subjects),
                          ).withStaggeredEntrance(index: entry.$1 + 3),
                        ),
                      const SizedBox(height: 24),
                      _StudyTip(onTap: () => context.push(AppRoutes.profile)),
                      const SizedBox(height: 20),
                      Center(
                        child: Text(
                          'BACNAFA  ·  APPRENDRE, S’ENTRAÎNER, RÉUSSIR',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: palette.textTertiary,
                            letterSpacing: 0.7,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _HomeTopBar extends StatelessWidget {
  final VoidCallback onProfile;

  const _HomeTopBar({required this.onProfile});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: palette.textPrimary,
            borderRadius: BorderRadius.circular(13),
          ),
          padding: const EdgeInsets.all(5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: Image.asset('assets/branding/app_icon.png', fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: 11),
        Text(
          'BacNafa',
          style: AppTextStyles.titleLarge.copyWith(
            color: palette.textPrimary,
            fontWeight: FontWeight.w800,
          ),
        ),
        const Spacer(),
        Semantics(
          button: true,
          label: 'Ouvrir le profil',
          child: IconButton(
            onPressed: onProfile,
            tooltip: 'Profil',
            icon: const Icon(Icons.person_outline_rounded),
          ),
        ),
      ],
    );
  }
}

class _ProgressOverview extends StatelessWidget {
  final double progress;
  final VoidCallback onContinue;

  const _ProgressOverview({
    required this.progress,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final safeProgress = progress.clamp(0.0, 1.0).toDouble();
    return Material(
      color: palette.textPrimary,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onContinue,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Ta progression générale',
                      style: AppTextStyles.titleMedium.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ),
                  Text(
                    '${(safeProgress * 100).round()}%',
                    style: AppTextStyles.headlineLarge.copyWith(
                      color: Colors.white,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: safeProgress,
                  minHeight: 8,
                  backgroundColor: Colors.white.withValues(alpha: 0.2),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      safeProgress == 0
                          ? 'Commencer ma première révision'
                          : 'Continuer mes révisions',
                      style: AppTextStyles.labelLarge.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 20),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickLinks extends StatelessWidget {
  final int favoritesCount;
  final VoidCallback onSubjects;
  final VoidCallback onLibrary;

  const _QuickLinks({
    required this.favoritesCount,
    required this.onSubjects,
    required this.onLibrary,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _QuickLink(
            icon: Icons.menu_book_outlined,
            title: 'Sujets',
            description: 'Parcourir les épreuves',
            onTap: onSubjects,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _QuickLink(
            icon: Icons.bookmark_border_rounded,
            title: 'Favoris',
            description: '${favoritesCount} enregistré${favoritesCount == 1 ? '' : 's'}',
            onTap: onLibrary,
          ),
        ),
      ],
    );
  }
}

class _QuickLink extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _QuickLink({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Material(
      color: palette.surfaceContainerLow,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: palette.textPrimary, size: 23),
              const SizedBox(height: 18),
              Text(
                title,
                style: AppTextStyles.titleMedium.copyWith(
                  color: palette.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: AppTextStyles.bodySmall.copyWith(
                  color: palette.textSecondary,
                ),
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SubjectListItem extends StatelessWidget {
  final CoreSubject subject;
  final VoidCallback onTap;

  const _SubjectListItem({
    required this.subject,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final progress = subject.progress.clamp(0.0, 1.0).toDouble();
    return Material(
      color: palette.surface,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: palette.surfaceContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(subject.icon, color: palette.textPrimary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject.name,
                      style: AppTextStyles.titleMedium.copyWith(
                        color: palette.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subject.description,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: palette.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    AppLinearMeter(value: progress, height: 5),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${(progress * 100).round()}%',
                style: AppTextStyles.labelMedium.copyWith(
                  color: palette.textSecondary,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.chevron_right_rounded, color: palette.textTertiary, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _StudyTip extends StatelessWidget {
  final VoidCallback onTap;

  const _StudyTip({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Material(
      color: palette.surfaceContainerLow,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.lightbulb_outline_rounded, color: palette.textPrimary),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Conseil : une courte séance régulière vaut mieux qu’une longue révision rare.',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: palette.textSecondary,
                  ),
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: palette.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}

class _NoSubjects extends StatelessWidget {
  const _NoSubjects();

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: palette.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        'Les matières disponibles apparaîtront ici.',
        style: AppTextStyles.bodyMedium.copyWith(
          color: palette.textSecondary,
        ),
      ),
    );
  }
}
