import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/app/theme/app_theme.dart';
import 'package:bac_nafa/core/design/app_motion.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/widgets/app_backdrop.dart';
import 'package:bac_nafa/core/widgets/app_button.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/features/onboarding/providers/onboarding_provider.dart';

/// Accueil des nouveaux élèves « Papier académique » : trois pages
/// numérotées en serif géant (01 / 02 / 03) sur fond crème.
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  late final PageController _pageController;
  int _currentPage = 0;

  static const _steps = <_StepData>[
    _StepData(
      eyebrow: 'Bienvenue',
      title: 'Prépare ton Bac avec méthode',
      subtitle:
          'Sujets, corrections et explications : tout ce qu’il faut pour réussir, au même endroit.',
    ),
    _StepData(
      eyebrow: 'Étape 1 sur 2',
      title: 'Ton niveau',
      subtitle: 'Pour calibrer les contenus sur ta classe.',
    ),
    _StepData(
      eyebrow: 'Étape 2 sur 2',
      title: 'Ta série',
      subtitle: 'Chaque série ouvre des sujets adaptés à ton parcours.',
    ),
  ];

  static const _classes = <String>['Terminale'];

  static const _series = <(String, IconData)>[
    ('Sciences Mathématiques', Icons.functions_rounded),
    ('Sciences Expérimentales', Icons.biotech_rounded),
    ('Sciences Sociales', Icons.people_rounded),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: MediaQuery.of(context).disableAnimations
          ? Duration.zero
          : const Duration(milliseconds: 340),
      curve: Curves.easeOutCubic,
    );
  }

  void _nextPage() {
    if (_currentPage < _steps.length - 1) {
      _goToPage(_currentPage + 1);
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = ref.watch(onboardingProvider);
    final palette = context.colors;
    final reduce = MediaQuery.of(context).disableAnimations;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightStatusBar,
      child: Scaffold(
        body: AppBackdrop(
          child: SafeArea(
            child: AppResponsiveContent(
              maxWidth: 560,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 6, 16, 0),
                    child: Row(
                      children: [
                        AnimatedSwitcher(
                          duration: reduce ? Duration.zero : AppMotion.fast,
                          child: _currentPage > 0
                              ? IconButton(
                                  key: const ValueKey('back'),
                                  icon: Icon(
                                    Icons.arrow_back_rounded,
                                    color: palette.textPrimary,
                                  ),
                                  onPressed: () => _goToPage(_currentPage - 1),
                                  tooltip: 'Retour',
                                )
                              : const SizedBox.shrink(key: ValueKey('none')),
                        ),
                        const Spacer(),
                        Text(
                          'BACNAFA',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: palette.textTertiary,
                            letterSpacing: 2,
                          ),
                        ),
                        const Spacer(),
                        if (_currentPage < _steps.length - 1)
                          TextButton(
                            onPressed: _nextPage,
                            child: const Text('Passer'),
                          )
                        else
                          const SizedBox(width: 48),
                      ],
                    ),
                  ),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      physics: const BouncingScrollPhysics(),
                      onPageChanged: (i) => setState(() => _currentPage = i),
                      children: [
                        _IntroStep(step: _steps[0], number: '01'),
                        _ChoiceStep(
                          step: _steps[1],
                          number: '02',
                          options: _classes
                              .map(
                                (value) => _Choice(
                                  label: value,
                                  icon: Icons.school_rounded,
                                ),
                              )
                              .toList(),
                          selected: data.selectedClass,
                          onSelect: (value) => ref
                              .read(onboardingProvider.notifier)
                              .updateClass(value),
                        ),
                        _ChoiceStep(
                          step: _steps[2],
                          number: '03',
                          options: _series
                              .map(
                                (item) => _Choice(label: item.$1, icon: item.$2),
                              )
                              .toList(),
                          selected: data.selectedSeries,
                          onSelect: (value) => ref
                              .read(onboardingProvider.notifier)
                              .updateSeries(value),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 26),
                    child: Column(
                      children: [
                        _StepIndicator(current: _currentPage, total: _steps.length),
                        const SizedBox(height: 18),
                        AppPrimaryButton(
                          text: _currentPage == _steps.length - 1
                              ? 'Commencer'
                              : 'Continuer',
                          icon: _currentPage == _steps.length - 1
                              ? Icons.check_rounded
                              : Icons.arrow_forward_rounded,
                          onPressed: _nextPage,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StepData {
  final String eyebrow;
  final String title;
  final String subtitle;

  const _StepData({required this.eyebrow, required this.title, required this.subtitle});
}

class _Choice {
  final String label;
  final IconData icon;

  const _Choice({required this.label, required this.icon});
}

/// Numéro d'étape en serif géant, en retrait à droite.
class _GiantNumber extends StatelessWidget {
  final String number;

  const _GiantNumber({required this.number});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Text(
      number,
      style: AppTextStyles.displayLarge.copyWith(
        fontSize: 96,
        color: palette.primary.withValues(alpha: 0.16),
        height: 1,
      ),
    );
  }
}

class _IntroStep extends StatelessWidget {
  final _StepData step;
  final String number;

  const _IntroStep({required this.step, required this.number});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final inkLine = dark ? palette.borderMedium : AppColors.ink;
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(alignment: Alignment.centerRight, child: _GiantNumber(number: number)),
          Text(step.eyebrow.toUpperCase(), style: AppTextStyles.eyebrow),
          const SizedBox(height: 8),
          Text(step.title, style: AppTextStyles.displayMedium),
          const SizedBox(height: 12),
          Text(
            step.subtitle,
            style: AppTextStyles.bodyLarge.copyWith(color: palette.textSecondary),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _Pledge(icon: Icons.menu_book_rounded, label: 'Sujets réels'),
              _Pledge(icon: Icons.task_alt_rounded, label: 'Corrections'),
              _Pledge(icon: Icons.trending_up_rounded, label: 'Progression'),
            ],
          ),
          const SizedBox(height: 28),
          Divider(height: 2, thickness: 2, color: inkLine),
        ],
      ),
    );
  }
}

class _Pledge extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Pledge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(
          color: dark ? palette.borderMedium : AppColors.ink,
          width: 1.4,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: palette.primaryDeep),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTextStyles.labelMedium.copyWith(
              color: palette.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChoiceStep extends StatelessWidget {
  final _StepData step;
  final String number;
  final List<_Choice> options;
  final String selected;
  final ValueChanged<String> onSelect;

  const _ChoiceStep({
    required this.step,
    required this.number,
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(alignment: Alignment.centerRight, child: _GiantNumber(number: number)),
          Text(step.eyebrow.toUpperCase(), style: AppTextStyles.eyebrow),
          const SizedBox(height: 6),
          Text(step.title, style: AppTextStyles.displaySmall),
          const SizedBox(height: 6),
          Text(
            step.subtitle,
            style: AppTextStyles.bodyMedium.copyWith(color: palette.textSecondary),
          ),
          const SizedBox(height: 26),
          ...options.asMap().entries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _ChoiceCard(
                    choice: entry.value,
                    isSelected: selected == entry.value.label,
                    onTap: () => onSelect(entry.value.label),
                  ).withStaggeredEntrance(
                    index: entry.key,
                    step: const Duration(milliseconds: 70),
                    slideDistance: 26,
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class _ChoiceCard extends StatelessWidget {
  final _Choice choice;
  final bool isSelected;
  final VoidCallback onTap;

  const _ChoiceCard({required this.choice, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final inkLine = dark ? palette.borderMedium : AppColors.ink;
    final fill = isSelected
        ? (dark ? palette.surfaceContainerHigh : AppColors.ink)
        : palette.surface;
    final fg = isSelected
        ? (dark ? palette.textPrimary : AppColors.background)
        : palette.textPrimary;

    return AppPressable(
      onTap: onTap,
      pressedScale: 0.98,
      child: AnimatedContainer(
        duration: MediaQuery.of(context).disableAnimations
            ? Duration.zero
            : AppMotion.fast,
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: inkLine, width: isSelected ? 2 : 1.5),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: palette.primary,
                    blurRadius: 0,
                    offset: const Offset(3, 3),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Icon(choice.icon, size: 24, color: isSelected ? palette.primaryStrong : palette.primaryDeep),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                choice.label,
                style: AppTextStyles.titleMedium.copyWith(
                  color: fg,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
            ),
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: isSelected ? palette.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected ? palette.primary : palette.borderMedium,
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? Icon(Icons.check_rounded, color: palette.onPrimary, size: 17)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  final int current;
  final int total;

  const _StepIndicator({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (index) {
        final active = index <= current;
        return AnimatedContainer(
          duration: MediaQuery.of(context).disableAnimations
              ? Duration.zero
              : AppMotion.base,
          curve: Curves.easeOutCubic,
          width: active ? 34 : 12,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: active ? palette.primary : palette.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: palette.textPrimary.withValues(alpha: 0.5), width: 1),
          ),
        );
      }),
    );
  }
}
