import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/core/widgets/app_chips.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_headers.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_states.dart';
import 'package:bac_nafa/features/subjects/domain/models/subject.dart';
import 'package:bac_nafa/features/subjects/presentation/providers/subjects_providers.dart';

/// Liste de matières : présentation compacte, catégories neutres et accès direct.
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
          padding: const EdgeInsets.only(bottom: 24),
          child: AppResponsiveContent(
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppPageIntro(
                    eyebrow: 'Ton espace de travail',
                    title: 'Choisis une matière',
                    description: 'Retrouve les sujets, les corrigés et les sessions d’entraînement.',
                    icon: Icons.menu_book_outlined,
                    trailing: selectedSeries == null
                        ? null
                        : _SeriesTag(label: selectedSeries.name),
                  ),
                  const SizedBox(height: 28),
                  AppSectionHeading(
                    title: 'Toutes les matières',
                    subtitle: '${subjects.length} matières disponibles',
                  ),
                  const SizedBox(height: 8),
                  ...subjects.indexed.map(
                    (record) => _SubjectRow(
                      subject: record.$2,
                      onTap: () {
                        ref.read(selectedSubjectProvider.notifier).set(record.$2);
                        context.push(AppRoutes.exams);
                      },
                    ).withStaggeredEntrance(index: record.$1),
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
        error: (_, _) => AppErrorState(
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: palette.surfaceContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(color: palette.textPrimary),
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
    return Material(
      color: palette.surface,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: palette.surfaceContainer,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(subject.icon, color: palette.textPrimary, size: 23),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject.name,
                      style: AppTextStyles.titleMedium.copyWith(
                        color: palette.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subject.description,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: palette.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 7),
                    AppTag(label: subject.category, color: palette.textPrimary),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Icon(Icons.chevron_right_rounded, color: palette.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}
