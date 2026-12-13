import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/design/app_borders.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/design/app_shadows.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_chips.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';
import 'package:bac_nafa/features/subjects/domain/models/subject.dart';
import 'package:bac_nafa/features/subjects/presentation/providers/subjects_providers.dart';

/// Étape 3 du parcours : « Quelle matière ? ».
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
          padding: const EdgeInsets.only(bottom: 32),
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
                  const SizedBox(height: 26),
                  AppSectionHeading(
                    title: 'Toutes les matières',
                    subtitle: '${subjects.length} matières disponibles',
                  ),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: subjects.length,
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 390,
                          mainAxisExtent: 124,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                        ),
                    itemBuilder: (context, index) {
                      final subject = subjects[index];
                      return _SubjectCard(
                        subject: subject,
                        onTap: () {
                          ref
                              .read(selectedSubjectProvider.notifier)
                              .set(subject);
                          context.push(AppRoutes.exams);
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
          child: AppSkeletonGrid(itemCount: 6),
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

/// Carte matière : bandeau identitaire coloré à gauche, icône et
/// catégorie à droite — chaque matière a une vraie personnalité.
class _SubjectCard extends StatelessWidget {
  final Subject subject;
  final VoidCallback onTap;

  const _SubjectCard({required this.subject, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final accent = subject.accentColor;
    return AppCardPremium(
      onTap: onTap,
      padding: EdgeInsets.zero,
      shadows: AppShadows.soft,
      border: AppBorders.none,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Stack(
          children: [
            Positioned(left: 0, top: 0, bottom: 0, child: Container(width: 6, color: accent)),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AppIconTile(
                        icon: subject.icon,
                        color: accent,
                        size: 36,
                        iconSize: 18,
                      ),
                      const Spacer(),
                      AppTag(icon: null, label: subject.category, color: palette.primaryDeep),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    subject.name,
                    style: AppTextStyles.titleMedium.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          subject.description,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: palette.textTertiary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.arrow_forward_rounded, color: accent, size: 17),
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
