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
import 'package:bac_nafa/features/onboarding/providers/onboarding_provider.dart';

/// Accueil des nouveaux élèves : la promesse, le niveau, la série.
/// Trois écrans courts, un seul objectif par écran.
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
    final reduce = MediaQuery.of(context).disableAnimations;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightOnDarkStatusBar,
      child: Scaffold(
        body: AppBackdrop(
          child: SafeArea(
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
                                icon: const Icon(
                                  Icons.arrow_back_rounded,
                                  color: Colors.white,
                                ),
                                onPressed: () => _goToPage(_currentPage - 1),
                                tooltip: 'Retour',
                              )
                            : const SizedBox.shrink(key: ValueKey('none')),
                      ),
                      const Spacer(),
                      if (_currentPage < _steps.length - 1)
                        TextButton(
                          onPressed: _nextPage,
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white.withValues(
                              alpha: 0.85,
                            ),
                          ),
                          child: const Text('Passer'),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: const BouncingScrollPhysics(),
                    onPageChanged: (i) => setState(() => _currentPage = i),
                    children: [
                      _IntroStep(step: _steps[0]),
                      _ChoiceStep(
                        step: _steps[1],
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
                        options: _series
                            .map(
                              (item) => _Choice(
                                label: item.$1,
                                icon: item.$2,
                              ),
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
                      _StepIndicator(
                        current: _currentPage,
                        total: _steps.length,
                      ),
                      const SizedBox(height: 18),
                      AppPrimaryButton(
                        text: _currentPage == _steps.length - 1
                            ? 'Commencer'
                            : 'Continuer',
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.primaryDeep,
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
    );
  }
}

class _StepData {
  final String eyebrow;
  final String title;
  final String subtitle;

  const _StepData({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
  });
}

class _Choice {
  final String label;
  final IconData icon;

  const _Choice({required this.label, required this.icon});
}

/// Étape d'introduction : promesse en trois lignes.
class _IntroStep extends StatelessWidget {
  final _StepData step;

  const _IntroStep({required this.step});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.24),
                width: 1.5,
              ),
            ),
            child: const Icon(
              Icons.emoji_events_rounded,
              color: Colors.white,
              size: 44,
            ),
          ),
          const SizedBox(height: 30),
          Text(
            step.eyebrow.toUpperCase(),
            style: AppTextStyles.eyebrow.copyWith(
              color: AppColors.primaryStrong,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            step.title,
            style: AppTextStyles.displayMedium.copyWith(
              color: Colors.white,
              fontSize: 27,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            step.subtitle,
            style: AppTextStyles.bodyLarge.copyWith(
              color: Colors.white.withValues(alpha: 0.82),
              fontSize: 15,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: const [
              _Pledge(icon: Icons.menu_book_rounded, label: 'Sujets réels'),
              _Pledge(icon: Icons.task_alt_rounded, label: 'Corrections'),
              _Pledge(icon: Icons.trending_up_rounded, label: 'Progression'),
            ],
          ),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: AppColors.primaryStrong),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTextStyles.labelMedium.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Étape de sélection : cartes à choix unique.
class _ChoiceStep extends StatelessWidget {
  final _StepData step;
  final List<_Choice> options;
  final String selected;
  final ValueChanged<String> onSelect;

  const _ChoiceStep({
    required this.step,
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          Text(
            step.eyebrow.toUpperCase(),
            style: AppTextStyles.eyebrow.copyWith(
              color: AppColors.primaryStrong,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            step.title,
            style: AppTextStyles.displaySmall.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            step.subtitle,
            style: AppTextStyles.bodyMedium.copyWith(
              color: Colors.white.withValues(alpha: 0.75),
            ),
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

  const _ChoiceCard({
    required this.choice,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppPressable(
      onTap: onTap,
      pressedScale: 0.97,
      child: AnimatedContainer(
        duration: MediaQuery.of(context).disableAnimations
            ? Duration.zero
            : AppMotion.fast,
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.white
              : Colors.white.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: isSelected
                ? Colors.white
                : Colors.white.withValues(alpha: 0.22),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryContainer
                    : Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                choice.icon,
                size: 22,
                color: isSelected ? AppColors.primaryDeep : Colors.white,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                choice.label,
                style: AppTextStyles.titleMedium.copyWith(
                  color: isSelected ? AppColors.heroDeep : Colors.white,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
            ),
            AnimatedSwitcher(
              duration: MediaQuery.of(context).disableAnimations
                  ? Duration.zero
                  : AppMotion.fast,
              transitionBuilder: (child, animation) => ScaleTransition(
                scale: animation,
                child: FadeTransition(opacity: animation, child: child),
              ),
              child: isSelected
                  ? Container(
                      key: const ValueKey('check'),
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 17,
                      ),
                    )
                  : const SizedBox.shrink(key: ValueKey('empty')),
            ),
          ],
        ),
      ),
    );
  }
}

/// Indicateur de progression par segments.
class _StepIndicator extends StatelessWidget {
  final int current;
  final int total;

  const _StepIndicator({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (index) {
        final active = index <= current;
        return AnimatedContainer(
          duration: MediaQuery.of(context).disableAnimations
              ? Duration.zero
              : AppMotion.base,
          curve: Curves.easeOutCubic,
          width: active ? 30 : 10,
          height: 6,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: active
                ? Colors.white
                : Colors.white.withValues(alpha: 0.28),
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }
}
