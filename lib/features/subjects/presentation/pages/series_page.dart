import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/design/app_shadows.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';
import 'package:bac_nafa/features/subjects/domain/models/bac_series.dart';
import 'package:bac_nafa/features/subjects/presentation/providers/subjects_providers.dart';

/// Étape 2 du parcours : « Quelle filière ? » — le fil d'Ariane en tête.
class SeriesPage extends ConsumerWidget {
  final String yearId;

  const SeriesPage({super.key, required this.yearId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seriesAsync = ref.watch(seriesListProvider);
    final selectedYear = ref.watch(selectedYearProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Filières • BAC ${selectedYear?.year ?? ''}')),
      body: seriesAsync.when(
        data: (series) => SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 32),
          child: AppResponsiveContent(
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppPageIntro(
                    eyebrow: 'Deuxième étape',
                    title: 'Choisis ta filière',
                    description:
                        'Chaque parcours ouvre une sélection de sujets pensée pour tes matières fortes.',
                    icon: Icons.route_rounded,
                    accent: AppColors.accent,
                    trailing: selectedYear == null
                        ? null
                        : _ContextTag(label: 'BAC ${selectedYear.year}'),
                  ),
                  const SizedBox(height: 26),
                  AppSectionHeading(
                    title: 'Les parcours',
                    subtitle: 'Sélectionne celui qui te ressemble',
                  ),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: series.length,
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 380,
                          mainAxisExtent: 148,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                        ),
                    itemBuilder: (context, index) {
                      final item = series[index];
                      return _SeriesCard(
                        series: item,
                        onTap: () {
                          ref.read(selectedSeriesProvider.notifier).set(item);
                          context.push(AppRoutes.subjectsOf(yearId, item.id));
                        },
                      ).withStaggeredEntrance(index: index);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        loading: () => const Padding(
          padding: EdgeInsets.all(20),
          child: AppSkeletonGrid(itemCount: 4),
        ),
        error: (error, _) => AppErrorState(
          title: 'Impossible de charger les filières',
          message: 'Vérifie ta connexion puis réessaie.',
          onRetry: () => ref.invalidate(seriesListProvider),
        ),
      ),
    );
  }
}

class _ContextTag extends StatelessWidget {
  final String label;

  const _ContextTag({required this.label});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: palette.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
        child: Text(
          label,
          style: AppTextStyles.labelSmall.copyWith(
            color: palette.onPrimaryContainer,
            fontWeight: FontWeight.w800,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
    );
  }
}

class _SeriesCard extends StatelessWidget {
  final BacSeries series;
  final VoidCallback onTap;

  const _SeriesCard({required this.series, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final accent = series.accentColor;
    return AppCardPremium(
      onTap: onTap,
      padding: EdgeInsets.zero,
      shadows: AppShadows.none,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Stack(
          children: [
            // Motif discret de la filière.
            Positioned(
              top: -26,
              right: -16,
              child: Icon(
                series.icon,
                size: 118,
                color: accent.withValues(alpha: 0.08),
              ),
            ),
            // Barre latérale identitaire.
            Positioned(left: 0, top: 0, bottom: 0, child: Container(width: 5, color: accent)),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AppIconTile(
                        icon: series.icon,
                        color: accent,
                        size: 38,
                        iconSize: 19,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          series.name,
                          style: AppTextStyles.titleMedium.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Text(
                      series.description,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: palette.textTertiary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        'Explorer la filière',
                        style: AppTextStyles.labelLarge.copyWith(
                          color: accent,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.10),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          color: accent,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
