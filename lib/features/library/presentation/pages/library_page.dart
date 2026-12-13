import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';
import 'package:bac_nafa/features/library/domain/models/library_models.dart';
import 'package:bac_nafa/features/library/providers/library_providers.dart';

/// Bibliothèque : favoris + consultations récentes.
/// Tout ce qui est enregistré reste accessible hors connexion.
class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesAsync = ref.watch(favoritesProvider);
    final history = ref.watch(historyProvider);
    final List<FavoriteItem> favorites = favoritesAsync.maybeWhen(
      data: (d) => d,
      orElse: () => <FavoriteItem>[],
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Ma bibliothèque')),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 32),
        child: AppResponsiveContent(
          child: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppPageIntro(
                  eyebrow: 'Ton espace sauvegardé',
                  title: 'Retrouve tes essentiels',
                  description:
                      'Tes favoris et tes dernières consultations restent accessibles en un geste.',
                  icon: Icons.bookmark_rounded,
                  accent: AppColors.accent,
                  trailing: _LibrarySummary(
                    favorites: favorites.length,
                    history: history.length,
                  ),
                ),
                const SizedBox(height: 26),
                AppSectionHeading(
                  title: 'Mes favoris',
                  subtitle:
                      '${favorites.length} sujet${favorites.length > 1 ? 's' : ''} enregistré${favorites.length > 1 ? 's' : ''}',
                ),
                const SizedBox(height: 12),
                if (favoritesAsync is AsyncLoading)
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: AppSkeletonList(itemCount: 3),
                  )
                else if (favorites.isEmpty)
                  const _LibraryEmptySlot(
                    icon: Icons.star_outline_rounded,
                    message:
                        'Ajoute une étoile à un sujet pour le retrouver ici.',
                  )
                else
                  ...favorites.indexed.map(
                    (record) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _LibraryItem(
                        icon: Icons.star_rounded,
                        color: context.colors.star,
                        title: record.$2.title,
                        subtitle: 'Sujet sauvegardé',
                        onTap: () => context.push('/exam/${record.$2.itemId}'),
                      ).withStaggeredEntrance(index: record.$1),
                    ),
                  ),
                const SizedBox(height: 16),
                AppSectionHeading(
                  title: 'Historique récent',
                  subtitle:
                      '${history.length} dernière${history.length > 1 ? 's' : ''} consultation${history.length > 1 ? 's' : ''}',
                ),
                const SizedBox(height: 12),
                if (history.isEmpty)
                  const _LibraryEmptySlot(
                    icon: Icons.history_rounded,
                    message: 'Tes sujets consultés apparaîtront ici.',
                  )
                else
                  ...history.indexed.map(
                    (record) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _LibraryItem(
                        icon: Icons.history_rounded,
                        color: context.colors.primaryDeep,
                        title: record.$2.title,
                        subtitle:
                            '${record.$2.subjectName} • ${record.$2.year}',
                        onTap: () => context.push('/exam/${record.$2.itemId}'),
                      ).withStaggeredEntrance(index: record.$1),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LibrarySummary extends StatelessWidget {
  final int favorites;
  final int history;

  const _LibrarySummary({required this.favorites, required this.history});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _SummaryPill(
          icon: Icons.star_rounded,
          label: '$favorites',
          color: palette.star,
        ),
        const SizedBox(height: 4),
        _SummaryPill(
          icon: Icons.history_rounded,
          label: '$history',
          color: palette.primaryDeep,
        ),
      ],
    );
  }
}

class _SummaryPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _SummaryPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: color,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _LibraryEmptySlot extends StatelessWidget {
  final IconData icon;
  final String message;

  const _LibraryEmptySlot({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: palette.borderSubtle,
        ),
      ),
      child: Row(
        children: [
          AppIconTile(
            icon: icon,
            color: palette.primaryDeep,
            size: 40,
            iconSize: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.bodySmall.copyWith(
                color: palette.textSecondary,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LibraryItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _LibraryItem({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      onTap: onTap,
      padding: const EdgeInsets.all(13),
      child: Row(
        children: [
          AppIconTile(icon: icon, color: color, size: 44, iconSize: 21),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.titleSmall.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: AppTextStyles.labelSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: palette.surfaceContainer,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.arrow_forward_rounded,
              color: palette.textTertiary,
              size: 17,
            ),
          ),
        ],
      ),
    );
  }
}
