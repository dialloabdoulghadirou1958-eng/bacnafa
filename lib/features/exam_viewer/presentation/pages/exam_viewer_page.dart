import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/design/app_motion.dart';
import 'package:bac_nafa/core/services/exam_actions.dart';
import 'package:bac_nafa/core/widgets/app_animations.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_skeleton.dart';
import 'package:bac_nafa/features/exam_viewer/models/exam_content.dart';
import 'package:bac_nafa/features/exam_viewer/presentation/widgets/exam_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bac_nafa/features/exam_viewer/providers/exam_providers.dart';

class ExamViewerPage extends ConsumerStatefulWidget {
  final String examId;
  const ExamViewerPage({super.key, required this.examId});

  @override
  ConsumerState<ExamViewerPage> createState() => _ExamViewerPageState();
}

class _ExamViewerPageState extends ConsumerState<ExamViewerPage> {
  @override
  void initState() {
    super.initState();
    _addToHistory();
  }

  void _addToHistory() {
    Future.microtask(() async {
      final examAsync = await ref.read(
        examContentProvider(widget.examId).future,
      );
      if (examAsync != null && mounted) {
        await ref.read(addToHistoryActionProvider.notifier)(
          examAsync.id,
          examAsync.title,
          examAsync.subjectName,
          examAsync.year,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final examAsync = ref.watch(examContentProvider(widget.examId));
    final isFavorite = ref.watch(isFavoriteProvider(widget.examId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sujet'),
        scrolledUnderElevation: 1,
        actions: [
          _FavoriteButton(
            isFavorite: isFavorite,
            onPressed: () async {
              final exam = examAsync.value;
              if (exam != null) {
                await ref
                    .read(toggleFavoriteActionProvider.notifier)
                    .call(widget.examId, exam.title);
              }
            },
          ),
        ],
      ),
      body: examAsync.when(
        data: (exam) {
          if (exam == null) {
            final palette = context.colors;
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: palette.surfaceContainer,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Icon(
                      Icons.search_off_rounded,
                      color: palette.textTertiary,
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Sujet non trouvé',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: palette.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Ce sujet n’est plus disponible dans la bibliothèque.',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: palette.textTertiary,
                    ),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 32),
            child: AppResponsiveContent(
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppPageIntro(
                      eyebrow: 'Lecture de l’épreuve',
                      title: exam.subjectName,
                      description:
                          'Prends le temps de lire chaque partie et avance exercice par exercice.',
                      icon: Icons.auto_stories_rounded,
                      accent: AppColors.secondary,
                      trailing: _ExamContext(exam: exam),
                    ).withStaggeredEntrance(index: 0),
                    const SizedBox(height: 20),
                    ExamHeaderCard(exam: exam).withStaggeredEntrance(index: 1),
                    const SizedBox(height: 26),
                    AppSectionHeading(
                      title: 'Énoncé du sujet',
                      subtitle:
                          '${exam.sections.length} partie${exam.sections.length > 1 ? 's' : ''} à parcourir',
                    ).withStaggeredEntrance(index: 2),
                    const SizedBox(height: 14),
                    ...exam.sections.indexed.map(
                      (record) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: ExamSectionCard(
                          section: record.$2,
                        ).withStaggeredEntrance(index: record.$1 + 3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        loading: () => const Padding(
          padding: EdgeInsets.all(16),
          child: AppSkeletonList(itemCount: 4),
        ),
        error: (err, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, color: AppColors.error, size: 48),
              const SizedBox(height: 12),
              Text(
                '$err',
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FavoriteButton extends StatefulWidget {
  final bool isFavorite;
  final Future<void> Function() onPressed;

  const _FavoriteButton({required this.isFavorite, required this.onPressed});

  @override
  State<_FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<_FavoriteButton> {
  bool _pressed = false;
  bool _burst = false;

  @override
  Widget build(BuildContext context) {
    // Remember the last state so the burst only fires on the activate edge.
    final becameFavorite = widget.isFavorite != _burst && widget.isFavorite;
    if (widget.isFavorite != _burst) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _burst = widget.isFavorite);
      });
    }

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: Center(
              child: AppParticleBurst(
                trigger: becameFavorite,
                color: AppColors.warning,
                size: 72,
              ),
            ),
          ),
        ),
        IconButton(
          onPressed: () {
            if (!widget.isFavorite) {
              HapticFeedback.mediumImpact();
            }
            setState(() => _pressed = true);
            widget.onPressed().whenComplete(() {
              if (mounted) setState(() => _pressed = false);
            });
          },
          icon: AnimatedScale(
            scale: _pressed ? 1.0 : 1,
            duration: AppMotion.short4,
            curve: AppMotion.emphasizedDecelerate,
            child: AnimatedSwitcher(
              duration: AppMotion.medium2,
              switchInCurve: AppMotion.bouncy,
              transitionBuilder: (child, animation) => ScaleTransition(
                scale: animation,
                child: FadeTransition(opacity: animation, child: child),
              ),
              child: Icon(
                widget.isFavorite
                    ? Icons.star_rounded
                    : Icons.star_outline_rounded,
                key: ValueKey(widget.isFavorite),
                color: widget.isFavorite
                    ? AppColors.warning
                    : AppColors.textSecondary,
              ),
            ),
          ),
          tooltip: widget.isFavorite
              ? 'Retirer des favoris'
              : 'Ajouter aux favoris',
        ),
      ],
    );
  }
}

class _ExamContext extends StatelessWidget {
  final ExamContent exam;

  const _ExamContext({required this.exam});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [exam.year, exam.session]
          .map(
            (label) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Text(
                label,
                style: AppTextStyles.labelSmall.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
