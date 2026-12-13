import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_chips.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';
import 'package:bac_nafa/features/subjects/domain/models/subject.dart';
import 'package:bac_nafa/features/subjects/presentation/providers/subjects_providers.dart';

/// Étape 3 « Papier académique » : les matières en lignes bordées,
/// couleur de matière en bordure de tuile et de pastille catégorie.
class SubjectsPage extends ConsumerWidget {
  const SubjectsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subjectsAsync = ref.watch(subjectsListProvider);
    final selectedSeries = ref.watch(selectedSeriesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Matières')),
      body: subjectsAsync.when(
        data: (subjects) => SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 112),
          child: AppResponsiveContent(
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppPageIntro(
                    eyebrow: 'Ton espace de travail',
                    title: 'Par quelle matière on commence ?',
                    description:
                        'Choisis une matière pour accéder aux sujets, aux corrections et aux sessions d’entraînement.',
                    icon: Icons.menu_book_rounded,
                    trailing: selectedSeries == null
                        ? null
                        : _SeriesTag(label: selectedSeries.name),
                  ),
                  const SizedBox(height: 24),
                  AppSectionHeading(
                    title: 'Toutes les matières',
                    subtitle: '${subjects.length} matières disponibles',
                  ),
                  const SizedBox(height: 14),
                  ...subjects.indexed.map(
                    (record) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _SubjectRow(
                        subject: record.$2,
                        onTap: () {
                          ref
                              .read(selectedSubjectProvider.notifier)
                              .set(record.$2);
                          context.push(AppRoutes.exams);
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
          child: AppSkeletonList(itemCount: 6),
        ),
        error: (error, _) => AppErrorState(
          title: 'Impossible de charger les matières',
          message: 'Vérifie ta connexion puis réessaie.',
          onRetry: () => ref.invalidate(subjectsListProvider),
        ),
      ),
    );
  }
}

class _SeriesTag extends StatelessWidget {
  final String label;

  const _SeriesTag({required this.label});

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
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _SubjectRow extends StatelessWidget {
  final Subject subject;
  final VoidCallback onTap;

  const _SubjectRow({required this.subject, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final accent = subject.accentColor;
    return AppCardPremium(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(16, 14, 14, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconTile(icon: subject.icon, color: accent, size: 48, iconSize: 23),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        subject.name,
                        style: AppTextStyles.titleMedium.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    AppTag(icon: null, label: subject.category, color: accent),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subject.description,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: palette.textTertiary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      'Voir les sujets',
                      style: AppTextStyles.labelLarge.copyWith(
                        color: palette.primaryDeep,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: palette.primaryDeep,
                      size: 17,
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
