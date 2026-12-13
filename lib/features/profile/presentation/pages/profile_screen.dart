import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/models/student_profile.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';
import 'package:bac_nafa/core/services/auth_actions.dart';
import 'package:bac_nafa/core/services/library_counts.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_progress.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_sheets.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';

/// Profil « Papier académique » : en-tête crème bordé, statistiques en
/// chiffres géants, progression en anneau orange, fiche d'informations.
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
                      _ProfileHeader(
                        user: user,
                        onSettings: () => _showSettingsSheet(context, ref),
                      ).withStaggeredEntrance(index: 0),
                      const SizedBox(height: 24),
                      _StatsRow(
                        historyCount: historyCount,
                        favoritesCount: favoritesCount,
                      ).withStaggeredEntrance(index: 1),
                      const SizedBox(height: 26),
                      const AppSectionHeading(title: 'Ton évolution'),
                      const SizedBox(height: 14),
                      _ProgressCard(
                        progress: user.progress,
                      ).withStaggeredEntrance(index: 2),
                      const SizedBox(height: 26),
                      const AppSectionHeading(title: 'Informations du profil'),
                      const SizedBox(height: 14),
                      _ProfileDetails(
                        user: user,
                      ).withStaggeredEntrance(index: 3),
                      const SizedBox(height: 18),
                      const _ProfileTip().withStaggeredEntrance(index: 4),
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

  void _showSettingsSheet(BuildContext context, WidgetRef ref) {
    showAppSheet<void>(
      context: context,
      builder: (_) => _SettingsSheet(ref: ref),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final StudentProfile user;
  final VoidCallback onSettings;

  const _ProfileHeader({required this.user, required this.onSettings});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final inkLine = dark ? palette.borderMedium : AppColors.ink;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: inkLine, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: palette.primary,
                blurRadius: 0,
                offset: const Offset(3, 3),
              ),
            ],
          ),
          child: const Icon(
            Icons.person_rounded,
            color: AppColors.background,
            size: 32,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('MON ESPACE', style: AppTextStyles.eyebrow),
              const SizedBox(height: 4),
              Text(
                user.name,
                style: AppTextStyles.displaySmall.copyWith(fontSize: 23),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: palette.primaryContainer,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  border: Border.all(color: inkLine, width: 1.3),
                ),
                child: Text(
                  '${user.bacSeries}  •  BAC ${user.bacYear}',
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
        ),
        const SizedBox(width: 8),
        AppPressable(
          onTap: onSettings,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: inkLine, width: 1.5),
            ),
            child: Icon(
              Icons.tune_rounded,
              size: 20,
              color: palette.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  final int historyCount;
  final int favoritesCount;

  const _StatsRow({required this.historyCount, required this.favoritesCount});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Row(
      children: [
        Expanded(
          child: _StatTile(
            icon: Icons.history_rounded,
            label: 'Sujets vus',
            value: historyCount,
            color: palette.primaryDeep,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatTile(
            icon: Icons.star_rounded,
            label: 'Favoris',
            value: favoritesCount,
            color: palette.star,
          ),
        ),
      ],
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
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconTile(icon: icon, color: color, size: 40, iconSize: 19),
          const SizedBox(height: 12),
          AppCountUp(
            value: value.toDouble(),
            style: AppTextStyles.displaySmall.copyWith(
              color: color,
              fontSize: 32,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: palette.textTertiary,
              letterSpacing: 0.6,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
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
            size: 92,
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
                      color: palette.primary,
                      size: 17,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Garde ton rythme',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: palette.primaryDeep,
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
            size: 36,
            iconSize: 17,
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
  const _ProfileTip();

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.accentContainer,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: dark ? palette.borderMedium : AppColors.ink,
          width: 1.4,
        ),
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
          _SettingRow(icon: Icons.lock_rounded, label: 'Sécurité', onTap: () {}),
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
        constraints: const BoxConstraints(minHeight: 54),
        child: Row(
          children: [
            AppIconTile(icon: icon, color: iconColor, size: 40, iconSize: 19),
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
            Icon(Icons.chevron_right_rounded, color: palette.textTertiary),
          ],
        ),
      ),
    );
  }
}
