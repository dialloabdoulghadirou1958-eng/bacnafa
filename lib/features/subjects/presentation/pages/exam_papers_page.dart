import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_chips.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';
import 'package:bac_nafa/features/subjects/domain/models/exam_paper.dart';
import 'package:bac_nafa/features/subjects/presentation/providers/subjects_providers.dart';

/// Étape 4 : les épreuves de la matière choisie, avec recherche
/// et filtre « avec correction ». L'élève voit le contexte en un coup d'œil.
class ExamPapersPage extends ConsumerStatefulWidget {
  const ExamPapersPage({super.key});

  @override
  ConsumerState<ExamPapersPage> createState() => _ExamPapersPageState();
}

class _ExamPapersPageState extends ConsumerState<ExamPapersPage> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchController.addListener(() {
      ref.read(examSearchQueryProvider.notifier).set(_searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final examsAsync = ref.watch(filteredExamsProvider);
    final correctionOnly = ref.watch(examCorrectionFilterProvider);
    final subject = ref.watch(selectedSubjectProvider);
    final series = ref.watch(selectedSeriesProvider);
    final year = ref.watch(selectedYearProvider);

    final contextLabels = <String>[
      if (year != null) 'BAC ${year.year}',
      if (series != null) series.name,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Sujets disponibles')),
      body: Column(
        children: [
          AppResponsiveContent(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
              child: Column(
                children: [
                  AppPageIntro(
                    eyebrow: 'Bibliothèque',
                    title: subject?.name ?? 'Explore les épreuves',
                    description:
                        'Recherche rapidement un sujet et ouvre sa correction quand elle est disponible.',
                    icon: Icons.description_rounded,
                    accent: subject?.accentColor ?? AppColors.primary,
                    trailing: contextLabels.isEmpty
                        ? null
                        : Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              for (var i = 0; i < contextLabels.length; i++)
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: _MiniTag(label: contextLabels[i]),
                                ),
                            ],
                          ),
                  ),
                  const SizedBox(height: 16),
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _searchController,
                    builder: (context, value, _) => TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Rechercher un sujet…',
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: value.text.isEmpty
                            ? null
                            : IconButton(
                                onPressed: _searchController.clear,
                                icon: const Icon(Icons.close_rounded),
                                tooltip: 'Effacer',
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Wrap(
                      spacing: 8,
                      children: [
                        AppFilterPill(
                          icon: Icons.check_circle_outline_rounded,
                          label: 'Avec correction',
                          selected: correctionOnly == true,
                          onTap: () => ref
                              .read(examCorrectionFilterProvider.notifier)
                              .set(correctionOnly == true ? null : true),
                        ),
                        if (correctionOnly == true)
                          AppFilterPill(
                            icon: Icons.close_rounded,
                            label: 'Réinitialiser',
                            selected: false,
                            onTap: () => ref
                                .read(examCorrectionFilterProvider.notifier)
                                .set(null),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: examsAsync.when(
              data: (exams) {
                if (exams.isEmpty) {
                  return const AppEmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'Aucun sujet trouvé',
                    message: 'Essaie un autre terme ou retire le filtre.',
                  );
                }
                return AppResponsiveContent(
                  child: ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 28),
                    itemCount: exams.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final exam = exams[index];
                      return _ExamCard(
                        exam: exam,
                      ).withStaggeredEntrance(index: index);
                    },
                  ),
                );
              },
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: AppSkeletonList(itemCount: 4),
              ),
              error: (error, _) => AppErrorState(
                title: 'Impossible de charger les sujets',
                message: 'Vérifie ta connexion puis réessaie.',
                onRetry: () => ref.invalidate(examPapersProvider),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniTag extends StatelessWidget {
  final String label;

  const _MiniTag({required this.label});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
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

class _ExamCard extends StatelessWidget {
  final ExamPaper exam;

  const _ExamCard({required this.exam});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      onTap: () => context.push('/exam/${exam.id}'),
      padding: const EdgeInsets.all(15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconTile(
            icon: exam.hasCorrection
                ? Icons.task_alt_rounded
                : Icons.article_outlined,
            color: exam.hasCorrection ? palette.success : palette.primary,
            size: 46,
            iconSize: 22,
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        exam.title,
                        style: AppTextStyles.titleMedium.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (exam.hasCorrection)
                      AppStatusPill(
                        label: 'Corrigé',
                        background: palette.successContainer,
                        foreground: palette.onSuccessContainer,
                      ),
                  ],
                ),
                const SizedBox(height: 9),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    AppTag(
                      icon: Icons.calendar_today_rounded,
                      label: exam.yearId.replaceAll('y', ''),
                      color: palette.primaryDeep,
                    ),
                    AppTag(
                      icon: Icons.timer_rounded,
                      label: exam.duration,
                      color: palette.info,
                    ),
                    AppTag(
                      icon: Icons.grade_rounded,
                      label: 'Coef ${exam.coefficient.toStringAsFixed(0)}',
                      color: palette.accent,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      'Ouvrir le sujet',
                      style: AppTextStyles.labelLarge.copyWith(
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
