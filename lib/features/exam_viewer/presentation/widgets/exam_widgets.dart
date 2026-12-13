import 'package:material_ui/material_ui.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/design/app_borders.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_chips.dart';
import 'package:bac_nafa/features/exam_viewer/models/exam_content.dart';

/// En-tête du sujet « papier » : bandeau encre pleine largeur dans une
/// fiche bordée, titre serif, métadonnées en pastilles bordées.
class ExamHeaderCard extends StatelessWidget {
  final ExamContent exam;

  const ExamHeaderCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final inkLine = dark ? palette.borderMedium : AppColors.ink;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: inkLine, width: 1.5),
        boxShadow: const [
          BoxShadow(color: Color(0xFFE85D1A), blurRadius: 0, offset: Offset(4, 4)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              color: AppColors.ink,
              child: Row(
                children: [
                  Icon(
                    Icons.auto_stories_rounded,
                    size: 18,
                    color: palette.primaryStrong,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.subjectName.toUpperCase(),
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.background,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.xs + 2),
                      border: Border.all(
                        color: AppColors.background.withValues(alpha: 0.55),
                        width: 1.2,
                      ),
                    ),
                    child: Text(
                      'Coef. ${exam.coefficient.toStringAsFixed(0)}',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.background,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(exam.title, style: AppTextStyles.headlineSmall),
                  const SizedBox(height: 6),
                  Text(
                    'Année ${exam.year} • Session ${exam.session}',
                    style: AppTextStyles.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      AppTag(
                        icon: Icons.category_rounded,
                        label: exam.series,
                        color: palette.primaryDeep,
                      ),
                      AppTag(
                        icon: Icons.timer_rounded,
                        label: exam.duration,
                        color: palette.info,
                      ),
                      AppTag(
                        icon: Icons.grade_rounded,
                        label: '${exam.coefficient.toStringAsFixed(0)} pts au Bac',
                        color: palette.accentDeep,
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

/// Une partie de l'épreuve : numéro serif géant + titre, énoncé, exercices.
class ExamSectionCard extends StatelessWidget {
  final ExamSection section;

  const ExamSectionCard({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final inkLine = dark ? palette.borderMedium : AppColors.ink;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${section.order}',
              style: AppTextStyles.displaySmall.copyWith(
                color: palette.primary,
                fontSize: 30,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      section.title,
                      style: AppTextStyles.titleLarge.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Divider(height: 2, thickness: 2, color: inkLine),
                  ],
                ),
              ),
            ),
          ],
        ),
        if (section.content.isNotEmpty) ...[
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Text(
              section.content,
              style: AppTextStyles.bodyMedium.copyWith(height: 1.65),
            ),
          ),
        ],
        const SizedBox(height: 12),
        ...section.exercises.map(
          (ex) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ExerciseCard(exercise: ex),
          ),
        ),
      ],
    );
  }
}

/// Exercice : fiche bordée, numéro en carré orange, points en pastille.
class ExerciseCard extends StatelessWidget {
  final ExamExercise exercise;

  const ExerciseCard({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final inkLine = dark ? palette.borderMedium : AppColors.ink;
    return AppCardPremium(
      padding: const EdgeInsets.all(16),
      border: AppBorders.subtle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: palette.primary,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: inkLine, width: 1.4),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${exercise.number}',
                  style: TextStyle(
                    fontFamily: AppTextStyles.headingFamily,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    color: palette.onPrimary,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Exercice ${exercise.number}',
                  style: AppTextStyles.titleSmall.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              AppTag(icon: null, label: '${exercise.points} pts', color: palette.accentDeep),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            exercise.statement,
            style: AppTextStyles.bodyMedium.copyWith(height: 1.65),
          ),
          if (exercise.attachments.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: exercise.attachments
                  .map(
                    (att) => AppTag(
                      icon: Icons.image_rounded,
                      label: att,
                      color: palette.info,
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
