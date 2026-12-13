import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/app/theme/app_theme.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/models/student_profile.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';
import 'package:bac_nafa/core/services/auth_actions.dart';
import 'package:bac_nafa/core/services/library_counts.dart';
import 'package:bac_nafa/core/widgets/app_backdrop.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_progress.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_sheets.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';

/// Mon espace : identité de l'élève, progression, statistiques,
/// réglages. Le héros sombre ancre l'identité ; le contenu respire.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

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
              message: 'Crée ton profil pour suivre ta progression.',
            ),
          );
        }
        final favoritesCount = ref.watch(favoritesCountProvider);
        final historyCount = ref.watch(historyCountProvider);

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: AppTheme.lightOnDarkStatusBar,
          child: Scaffold(
            body: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 176,
                  backgroundColor: AppColors.heroDeep,
                  foregroundColor: Colors.white,
                  systemOverlayStyle: AppTheme.lightOnDarkStatusBar,
                  title: const Text('Mon profil'),
                  actions: [
                    IconButton.filledTonal(
                      onPressed: () => _showSettingsSheet(context, ref),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.14),
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.tune_rounded, size: 20),
                      tooltip: 'Paramètres',
                    ),
                    const SizedBox(width: 10),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: _ProfileHero(user: user),
                  ),
                ),
                SliverToBoxAdapter(
                  child: AppResponsiveContent(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 22, 0, 34),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _StatsRow(
                            historyCount: historyCount,
                            favoritesCount: favoritesCount,
                          ).withStaggeredEntrance(index: 0),
                          const SizedBox(height: 24),
                          AppSectionHeading(
                            title: 'Ton évolution',
                            subtitle: 'Chaque petite session compte',
                          ),
                          const SizedBox(height: 12),
                          _ProgressCard(
                            progress: user.progress,
                          ).withStaggeredEntrance(index: 1),
                          const SizedBox(height: 24),
                          AppSectionHeading(title: 'Informations du profil'),
                          const SizedBox(height: 12),
                          _ProfileDetails(
                            user: user,
                          ).withStaggeredEntrance(index: 2),
                          const SizedBox(height: 24),
                          _ProfileTip().withStaggeredEntrance(index: 3),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSettingsSheet(BuildContext context, WidgetRef ref) {
    showAppSheet<void>(
      context: context,
      builder: (_) => _SettingsSheet(ref: ref),
    );
  }
}

class _ProfileHero extends StatelessWidget {
  final StudentProfile user;

  const _ProfileHero({required this.user});

  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      shapePositions: const [
        Alignment(-0.75, -0.85),
        Alignment(0.9, 0.45),
        Alignment(-0.3, 1.1),
      ],
      child: SafeArea(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 44, 24, 12),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.35),
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'MON ESPACE',
                          style: AppTextStyles.eyebrow.copyWith(
                            color: AppColors.primaryStrong,
                            letterSpacing: 1.3,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          user.name,
                          style: AppTextStyles.headlineSmall.copyWith(
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 7),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(
                              AppRadius.pill,
                            ),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.16),
                            ),
                          ),
                          child: Text(
                            '${user.bacSeries}  •  BAC ${user.bacYear}',
                            style: AppTextStyles.labelSmall.copyWith(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  final int historyCount;
  final int favoritesCount;

  const _StatsRow({
    required this.historyCount,
    required this.favoritesCount,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final statWidth = constraints.maxWidth >= 700
            ? (constraints.maxWidth - 12) / 2
            : null;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(
              width: statWidth,
              child: _StatTile(
                icon: Icons.history_rounded,
                label: 'Sujets vus',
                value: historyCount,
                color: context.colors.primaryDeep,
              ),
            ),
            SizedBox(
              width: statWidth,
              child: _StatTile(
                icon: Icons.star_rounded,
                label: 'Favoris',
                value: favoritesCount,
                color: context.colors.star,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final Color color;

  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          AppIconTile(icon: icon, color: color, size: 40, iconSize: 19),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCountUp(
                  value: value.toDouble(),
                  style: AppTextStyles.titleLarge.copyWith(
                    color: color,
                    fontWeight: FontWeight.w800,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  label,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: palette.textTertiary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final double progress;

  const _ProgressCard({required this.progress});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          AppProgressRing(
            progress: progress,
            size: 86,
            strokeWidth: 9,
            colors: [palette.primaryStrong, palette.primaryDeep],
            center: AppProgressLabel(
              progress: progress,
              style: AppTextStyles.titleMedium.copyWith(
                color: palette.primaryDeep,
                fontWeight: FontWeight.w800,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Progression globale',
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Continue à avancer régulièrement pour te rapprocher de ton objectif.',
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: 11),
                Row(
                  children: [
                    Icon(
                      Icons.local_fire_department_rounded,
                      color: palette.accent,
                      size: 17,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Garde ton rythme',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: palette.accentDeep,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileDetails extends StatelessWidget {
  final StudentProfile user;

  const _ProfileDetails({required this.user});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Column(
        children: [
          _DetailRow(
            label: 'Série',
            value: user.bacSeries,
            icon: Icons.category_rounded,
          ),
          Divider(height: 1, color: palette.borderSubtle),
          _DetailRow(
            label: 'Année du Bac',
            value: '${user.bacYear}',
            icon: Icons.calendar_month_rounded,
          ),
          Divider(height: 1, color: palette.borderSubtle),
          _DetailRow(
            label: 'Ville',
            value: user.city,
            icon: Icons.location_on_outlined,
          ),
          Divider(height: 1, color: palette.borderSubtle),
          _DetailRow(
            label: 'ID étudiant',
            value: user.id,
            icon: Icons.badge_rounded,
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _DetailRow({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          AppIconTile(
            icon: icon,
            color: palette.primaryDeep,
            size: 34,
            iconSize: 16,
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyMedium.copyWith(
                color: palette.textTertiary,
              ),
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: AppTextStyles.titleSmall.copyWith(
                fontWeight: FontWeight.w800,
              ),
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: palette.accentContainer,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: [
          Icon(
            Icons.tips_and_updates_rounded,
            color: palette.onAccentContainer,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Astuce : une session de 15 minutes vaut mieux qu’une longue pause.',
              style: AppTextStyles.bodySmall.copyWith(
                color: palette.onAccentContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsSheet extends StatelessWidget {
  final WidgetRef ref;

  const _SettingsSheet({required this.ref});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          Text('Paramètres', style: AppTextStyles.headlineSmall),
          const SizedBox(height: 10),
          _SettingRow(
            icon: Icons.notifications_rounded,
            label: 'Notifications',
            onTap: () {},
          ),
          _SettingRow(
            icon: Icons.lock_rounded,
            label: 'Sécurité',
            onTap: () {},
          ),
          _SettingRow(
            icon: Icons.help_outline_rounded,
            label: 'Aide & support',
            onTap: () {},
          ),
          Divider(height: 20, color: palette.borderSubtle),
          _SettingRow(
            icon: Icons.logout_rounded,
            label: 'Se déconnecter',
            isDestructive: true,
            onTap: () {
              Navigator.of(context).pop();
              ref.read(logoutActionProvider.notifier).call();
              context.go(AppRoutes.login);
            },
          ),
        ],
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  const _SettingRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final color = isDestructive ? palette.error : palette.textPrimary;
    final iconColor = isDestructive ? palette.error : palette.primaryDeep;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        constraints: const BoxConstraints(minHeight: 50),
        child: Row(
          children: [
            AppIconTile(icon: icon, color: iconColor, size: 38, iconSize: 18),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: color,
                  fontWeight: isDestructive ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: palette.textTertiary,
            ),
          ],
        ),
      ),
    );
  }
}
