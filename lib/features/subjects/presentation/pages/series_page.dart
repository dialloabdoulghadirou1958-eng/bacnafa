import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';
import 'package:bac_nafa/features/subjects/domain/models/bac_series.dart';
import 'package:bac_nafa/features/subjects/presentation/providers/subjects_providers.dart';

/// Sélection de filière présentée comme une liste de parcours lisibles.
class SeriesPage extends ConsumerWidget {
  final String yearId;

  const SeriesPage({super.key, required this.yearId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seriesAsync = ref.watch(seriesListProvider);
    final selectedYear = ref.watch(selectedYearProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Filières · BAC ${selectedYear?.year ?? ''}')),
      body: seriesAsync.when(
        data: (series) => SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 24),
          child: AppResponsiveContent(
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppPageIntro(
                    eyebrow: 'Deuxième étape',
                    title: 'Choisis ta filière',
                    description: 'Les matières et les sujets seront adaptés à ton parcours.',
                    icon: Icons.route_outlined,
                    trailing: selectedYear == null
                        ? null
                        : _ContextTag(label: 'BAC ${selectedYear.year}'),
                  ),
                  const SizedBox(height: 28),
                  const AppSectionHeading(
                    title: 'Les parcours',
                    subtitle: 'Sélectionne ta série au baccalauréat',
                  ),
                  const SizedBox(height: 16),
                  ...series.indexed.map(
                    (record) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _SeriesCard(
                        series: record.$2,
                        onTap: () {
                          ref.read(selectedSeriesProvider.notifier).set(record.$2);
                          context.push(AppRoutes.subjectsOf(yearId, record.$2.id));
                        },
                      ).withStaggeredEntrance(index: record.$1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        loading: () => const Padding(
          padding: EdgeInsets.all(20),
          child: AppSkeletonList(itemCount: 3),
        ),
        error: (_, _) => AppErrorState(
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: palette.surfaceContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(color: palette.textPrimary),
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
    return Material(
      color: palette.surface,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 17),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: palette.surfaceContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(series.icon, color: palette.textPrimary, size: 25),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      series.name,
                      style: AppTextStyles.titleMedium.copyWith(
                        color: palette.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      series.description,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: palette.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Icon(Icons.chevron_right_rounded, color: palette.textTertiary, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}
