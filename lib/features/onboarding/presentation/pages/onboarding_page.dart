import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/app/theme/app_theme.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/widgets/app_animations.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_primary_button.dart';
import 'package:bac_nafa/features/onboarding/presentation/widgets/onboarding_indicator.dart';
import 'package:bac_nafa/features/onboarding/providers/onboarding_provider.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  late final PageController _pageController;
  int _currentPage = 0;

  static const _pages = [
    _PageData(
      icon: Icons.psychology_rounded,
      title: 'Prépare ton Bac',
      subtitle:
          'BacNafa est ton hub intelligent de sujets, corrections et explications pour réussir ton examen.',
    ),
    _PageData(
      icon: Icons.menu_book_rounded,
      title: 'Choisis ta filière',
      subtitle:
          'Sélectionne ta série pour accéder aux sujets adaptés à ton parcours.',
    ),
    _PageData(
      icon: Icons.flag_rounded,
      title: 'Définis tes objectifs',
      subtitle: 'Dis-nous ce que tu veux accomplir et nous t\'accompagnerons.',
    ),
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
          : const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _goToPage(_currentPage + 1);
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = ref.watch(onboardingProvider);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightOnDarkStatusBar,
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: AnimatedContainer(
                duration: MediaQuery.of(context).disableAnimations
                    ? Duration.zero
                    : const Duration(milliseconds: 450),
                curve: Curves.easeOutCubic,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _currentPage == 0
                        ? [AppColors.heroDeep, AppColors.heroMiddle]
                        : _currentPage == 1
                        ? [AppColors.heroMiddle, AppColors.heroEnd]
                        : [const Color(0xFF4C1D95), AppColors.heroEnd],
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  SizedBox(
                    height: 56,
                    child: Row(
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: _currentPage > 0
                              ? IconButton(
                                  key: const ValueKey('back'),
                                  icon: const Icon(
                                    Icons.arrow_back_rounded,
                                    color: Colors.white,
                                  ),
                                  onPressed: () => _goToPage(_currentPage - 1),
                                )
                              : const SizedBox.shrink(key: ValueKey('none')),
                        ),
                        const Spacer(),
                        if (_currentPage < _pages.length - 1)
                          Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: SizedBox(
                              width: 88,
                              height: 56,
                              child: TextButton(
                                onPressed: _nextPage,
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.white,
                                ),
                                child: const Text('Passer'),
                              ),
                            ),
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
                        _IntroPage(page: _pages[0]),
                        _SelectionPage(
                          page: _pages[1],
                          title: 'Ton niveau',
                          options: const ['Terminale'],
                          selectedValue: data.selectedClass.isEmpty
                              ? null
                              : data.selectedClass,
                          onSelect: (v) => ref
                              .read(onboardingProvider.notifier)
                              .updateClass(v),
                        ),
                        _SeriesSelectionPage(
                          page: _pages[2],
                          title: 'Ta série',
                          series: const [
                            _SerieItem(
                              'Sciences Mathématiques',
                              Icons.functions_rounded,
                            ),
                            _SerieItem(
                              'Sciences Expérimentales',
                              Icons.biotech_rounded,
                            ),
                            _SerieItem(
                              'Sciences Sociales',
                              Icons.people_rounded,
                            ),
                          ],
                          selectedValue: data.selectedSeries.isEmpty
                              ? null
                              : data.selectedSeries,
                          onSelect: (v) => ref
                              .read(onboardingProvider.notifier)
                              .updateSeries(v),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
                    child: Column(
                      children: [
                        OnboardingIndicator(
                          currentIndex: _currentPage,
                          totalPages: _pages.length,
                          activeColor: Colors.white,
                          inactiveColor: Colors.white.withValues(alpha: 0.3),
                        ),
                        const SizedBox(height: 20),
                        _AnimatedContinueButton(
                          label: _currentPage == _pages.length - 1
                              ? 'Commencer'
                              : 'Continuer',
                          color: AppColors.primary,
                          onPressed: _nextPage,
                        ),
                      ],
                    ),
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

class _PageData {
  final IconData icon;
  final String title;
  final String subtitle;
  const _PageData({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}

class _SerieItem {
  final String name;
  final IconData icon;
  const _SerieItem(this.name, this.icon);
}

class _IntroPage extends StatelessWidget {
  final _PageData page;
  const _IntroPage({required this.page});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 700),
              curve: Curves.elasticOut,
              builder: (context, value, child) {
                return Transform.scale(scale: value, child: child);
              },
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white30, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.14),
                      blurRadius: 34,
                      offset: const Offset(0, 14),
                      spreadRadius: -6,
                    ),
                  ],
                ),
                child: Icon(page.icon, color: Colors.white, size: 64),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              page.title,
              style: AppTextStyles.displayMedium.copyWith(
                color: Colors.white,
                fontSize: 30,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 14),
            Text(
              page.subtitle,
              style: TextStyle(
                fontSize: 16,
                color: Colors.white.withValues(alpha: 0.85),
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _SelectionPage extends StatelessWidget {
  final _PageData page;
  final String title;
  final List<String> options;
  final String? selectedValue;
  final void Function(String) onSelect;

  const _SelectionPage({
    required this.page,
    required this.title,
    required this.options,
    required this.selectedValue,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Column(
        children: [
          _PageHeader(page: page, title: title),
          const SizedBox(height: 24),
          ...options.asMap().entries.map((e) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child:
                  _OnboardingCard(
                    title: e.value,
                    isSelected: selectedValue == e.value,
                    onTap: () => onSelect(e.value),
                  ).withStaggeredEntrance(
                    index: e.key,
                    step: const Duration(milliseconds: 80),
                    slideDistance: 30,
                  ),
            );
          }),
        ],
      ),
    );
  }
}

class _SeriesSelectionPage extends StatelessWidget {
  final _PageData page;
  final String title;
  final List<_SerieItem> series;
  final String? selectedValue;
  final void Function(String) onSelect;

  const _SeriesSelectionPage({
    required this.page,
    required this.title,
    required this.series,
    required this.selectedValue,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Column(
        children: [
          _PageHeader(page: page, title: title),
          const SizedBox(height: 24),
          ...series.asMap().entries.map((e) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child:
                  _OnboardingCard(
                    title: e.value.name,
                    icon: e.value.icon,
                    isSelected: selectedValue == e.value.name,
                    onTap: () => onSelect(e.value.name),
                  ).withStaggeredEntrance(
                    index: e.key,
                    step: const Duration(milliseconds: 80),
                    slideDistance: 30,
                  ),
            );
          }),
        ],
      ),
    );
  }
}

class _PageHeader extends StatelessWidget {
  final _PageData page;
  final String title;
  const _PageHeader({required this.page, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white30, width: 1.5),
          ),
          child: Icon(page.icon, color: Colors.white, size: 36),
        ),
        const SizedBox(height: 20),
        Text(
          title,
          style: AppTextStyles.displayMedium.copyWith(
            color: Colors.white,
            fontSize: 26,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          page.subtitle,
          style: TextStyle(
            fontSize: 14,
            color: Colors.white.withValues(alpha: 0.75),
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _OnboardingCard extends StatelessWidget {
  final String title;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;
  const _OnboardingCard({
    required this.title,
    this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppPressable(
      onTap: onTap,
      pressedScale: 0.96,
      child: AnimatedContainer(
        duration: MediaQuery.of(context).disableAnimations
            ? Duration.zero
            : const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.white
              : Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(AppRadius.large),
          border: Border.all(
            color: isSelected
                ? Colors.white
                : Colors.white.withValues(alpha: 0.25),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.16),
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                    spreadRadius: -8,
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryContainer
                      : Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.medium),
                ),
                child: Icon(
                  icon,
                  color: isSelected ? AppColors.primary : Colors.white70,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
            ],
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? AppColors.heroDeep : Colors.white,
                ),
              ),
            ),
            AnimatedSwitcher(
              duration: MediaQuery.of(context).disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 180),
              switchInCurve: Curves.easeOutCubic,
              transitionBuilder: (child, animation) => ScaleTransition(
                scale: animation,
                child: FadeTransition(opacity: animation, child: child),
              ),
              child: isSelected
                  ? Container(
                      key: const ValueKey('check'),
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 18,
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

class _AnimatedContinueButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onPressed;
  const _AnimatedContinueButton({
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AppPrimaryButton(
      text: label,
      onPressed: onPressed,
      backgroundColor: Colors.white,
      foregroundColor: color,
      icon: label == 'Commencer'
          ? Icons.check_rounded
          : Icons.arrow_forward_rounded,
    );
  }
}
