import 'package:material_ui/material_ui.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/design/app_borders.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/design/app_shadows.dart';
import 'package:bac_nafa/core/widgets/app_card_premium.dart';
import 'package:bac_nafa/core/widgets/app_chips.dart';
import 'package:bac_nafa/features/exam_viewer/models/exam_content.dart';

/// Carte d'en-tête du sujet : identité de l'épreuve lisible d'un seul
/// regard, sans grand décor — le contenu est le héros.
class ExamHeaderCard extends StatelessWidget {
  final ExamContent exam;

  const ExamHeaderCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AppCardPremium(
      padding: EdgeInsets.zero,
      shadows: AppShadows.soft,
      border: AppBorders.none,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Bandeau identitaire.
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              color: palette.primary,
              child: Row(
                children: [
                  Icon(
                    Icons.auto_stories_rounded,
                    size: 18,
                    color: palette.onPrimary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.subjectName.toUpperCase(),
                      style: AppTextStyles.labelSmall.copyWith(
                        color: palette.onPrimary,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      'Coef. ${exam.coefficient.toStringAsFixed(0)}',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: palette.onPrimary,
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
                        color: palette.accent,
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

/// Une partie de l'épreuve : bandeau numéroté + énoncé + exercices.
class ExamSectionCard extends StatelessWidget {
  final ExamSection section;

  const ExamSectionCard({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: palette.primaryContainer,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: palette.primary.withValues(alpha: 0.14)),
          ),
          child: Row(
            children: [
              Container(
                width: 6,
                height: 22,
                decoration: BoxDecoration(
                  color: palette.primary,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  section.title,
                  style: AppTextStyles.titleMedium.copyWith(
                    color: palette.onPrimaryContainer,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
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

class ExerciseCard extends StatelessWidget {
  final ExamExercise exercise;

  const ExerciseCard({super.key, required this.exercise});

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
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: palette.primary,
                  borderRadius: BorderRadius.circular(11),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${exercise.number}',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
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
              AppTag(
                icon: null,
                label: '${exercise.points} pts',
                color: palette.accent,
              ),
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
