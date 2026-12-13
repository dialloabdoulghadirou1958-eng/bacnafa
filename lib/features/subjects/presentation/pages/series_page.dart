import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';
import 'package:bac_nafa/features/subjects/domain/models/bac_series.dart';
import 'package:bac_nafa/features/subjects/presentation/providers/subjects_providers.dart';

/// Étape 2 « Papier académique » : les filières en lignes bordées.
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
          padding: const EdgeInsets.only(bottom: 112),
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
                  const SizedBox(height: 24),
                  const AppSectionHeading(
                    title: 'Les parcours',
                    subtitle: 'Sélectionne celui qui te ressemble',
                  ),
                  const SizedBox(height: 14),
                  ...series.indexed.map(
                    (record) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _SeriesRow(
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
          child: AppSkeletonList(itemCount: 4),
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
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
        color: palette.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(
          color: dark ? palette.borderMedium : AppColors.ink,
          width: 1.4,
        ),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(
          color: palette.onPrimaryContainer,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _SeriesRow extends StatelessWidget {
  final BacSeries series;
  final VoidCallback onTap;

  const _SeriesRow({required this.series, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final accent = series.accentColor;
    return AppCardPremium(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(16, 15, 14, 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconTile(icon: series.icon, color: accent, size: 48, iconSize: 23),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  series.name,
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  series.description,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: palette.textTertiary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      'Explorer la filière',
                      style: AppTextStyles.labelLarge.copyWith(
                        color: palette.primaryDeep,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: palette.primaryDeep,
                      size: 18,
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
