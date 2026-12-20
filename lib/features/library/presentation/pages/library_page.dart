import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';
import 'package:bac_nafa/features/library/domain/models/library_models.dart';
import 'package:bac_nafa/features/library/providers/library_providers.dart';

/// Bibliothèque personnelle : chiffres lisibles, favoris et historique.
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
        padding: const EdgeInsets.only(bottom: 24),
        child: AppResponsiveContent(
          child: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppPageIntro(
                  eyebrow: 'Ton espace sauvegardé',
                  title: 'Retrouve tes essentiels',
                  description:
                      'Tes favoris et tes dernières consultations restent accessibles en un geste.',
                  icon: Icons.bookmark_rounded,
                ),
                const SizedBox(height: 18),
                _Counters(favorites: favorites.length, history: history.length)
                    .withStaggeredEntrance(index: 0),
                const SizedBox(height: 26),
                AppSectionHeading(
                  title: 'Mes favoris',
                  subtitle:
                      '${favorites.length} sujet${favorites.length > 1 ? 's' : ''} enregistré${favorites.length > 1 ? 's' : ''}',
                ),
                const SizedBox(height: 14),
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
                      child: _LibraryRow(
                        icon: Icons.star_rounded,
                        color: context.colors.star,
                        title: record.$2.title,
                        subtitle: 'Sujet sauvegardé',
                        onTap: () => context.push('/exam/${record.$2.itemId}'),
                      ).withStaggeredEntrance(index: record.$1),
                    ),
                  ),
                const SizedBox(height: 20),
                AppSectionHeading(
                  title: 'Historique récent',
                  subtitle:
                      '${history.length} dernière${history.length > 1 ? 's' : ''} consultation${history.length > 1 ? 's' : ''}',
                ),
                const SizedBox(height: 14),
                if (history.isEmpty)
                  const _LibraryEmptySlot(
                    icon: Icons.history_rounded,
                    message: 'Tes sujets consultés apparaîtront ici.',
                  )
                else
                  ...history.indexed.map(
                    (record) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _LibraryRow(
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

class _Counters extends StatelessWidget {
  final int favorites;
  final int history;

  const _Counters({required this.favorites, required this.history});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Row(
      children: [
        Expanded(
          child: _CounterCard(
            value: favorites,
            label: 'Favoris',
            icon: Icons.star_rounded,
            color: palette.star,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _CounterCard(
            value: history,
            label: 'Consultations',
            icon: Icons.history_rounded,
            color: palette.primaryDeep,
          ),
        ),
      ],
    );
  }
}

class _CounterCard extends StatelessWidget {
  final int value;
  final String label;
  final IconData icon;
  final Color color;

  const _CounterCard({
    required this.value,
    required this.label,
    required this.icon,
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
          Row(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: palette.textTertiary,
                    fontSize: 10.5,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '$value',
            style: AppTextStyles.displaySmall.copyWith(
              color: color,
              fontSize: 36,
              fontFeatures: const [FontFeature.tabularFigures()],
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
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          AppIconTile(
            icon: icon,
            color: palette.primaryDeep,
            size: 42,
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

class _LibraryRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _LibraryRow({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Column(
      children: [
        Material(
          color: palette.surface,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: palette.surfaceContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, color: palette.textPrimary, size: 21),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTextStyles.titleSmall.copyWith(
                            color: palette.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          subtitle,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: palette.textSecondary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: palette.textTertiary,
                    size: 21,
                  ),
                ],
              ),
            ),
          ),
        ),
        Divider(height: 1, color: palette.borderSubtle),
      ],
    );
  }
}
