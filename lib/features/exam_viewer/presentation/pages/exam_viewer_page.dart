import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/core/design/app_motion.dart';
import 'package:bac_nafa/core/services/exam_actions.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';
import 'package:bac_nafa/features/exam_viewer/presentation/widgets/exam_widgets.dart';
import 'package:bac_nafa/features/exam_viewer/providers/exam_providers.dart';

/// Lecteur d'épreuve : lecture confortable, exercice par exercice.
/// Le sujet est ajouté à l'historique à l'ouverture, l'étoile met en favori.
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
          const SizedBox(width: 6),
        ],
      ),
      body: examAsync.when(
        data: (exam) {
          if (exam == null) {
            return const AppEmptyState(
              icon: Icons.search_off_rounded,
              title: 'Sujet non trouvé',
              message: 'Ce sujet n’est plus disponible dans la bibliothèque.',
            );
          }

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 112),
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
                      icon: Icons.menu_book_rounded,
                    ).withStaggeredEntrance(index: 0),
                    const SizedBox(height: 16),
                    ExamHeaderCard(exam: exam).withStaggeredEntrance(index: 1),
                    const SizedBox(height: 24),
                    AppSectionHeading(
                      title: 'Énoncé du sujet',
                      subtitle:
                          '${exam.sections.length} partie${exam.sections.length > 1 ? 's' : ''} à parcourir',
                    ).withStaggeredEntrance(index: 2),
                    const SizedBox(height: 12),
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
        error: (err, _) => AppErrorState(
          title: 'Impossible de charger le sujet',
          message: 'Vérifie ta connexion puis réessaie.',
          onRetry: () => ref.invalidate(examContentProvider(widget.examId)),
        ),
      ),
    );
  }
}

class _FavoriteButton extends StatefulWidget {
  final bool isFavorite;
  final Future<void> Function() onPressed;

  const _FavoriteButton({
    required this.isFavorite,
    required this.onPressed,
  });

  @override
  State<_FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<_FavoriteButton> {
  bool _burst = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    // Mémorise l'état pour ne déclencher la particule qu'au bord activant.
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
                color: palette.star,
                size: 72,
              ),
            ),
          ),
        ),
        IconButton(
          onPressed: () {
            if (!widget.isFavorite) HapticFeedback.mediumImpact();
            widget.onPressed();
          },
          icon: AnimatedSwitcher(
            duration: MediaQuery.of(context).disableAnimations
                ? Duration.zero
                : AppMotion.base,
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
              color: widget.isFavorite ? palette.star : palette.textSecondary,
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
