import 'package:material_ui/material_ui.dart';
import '../design/app_radius.dart';

/// Shimmer highlight that sweeps across its child.
///
/// The child (grey placeholder boxes) is cached via [AnimatedBuilder.child]
/// and the whole effect is isolated in a [RepaintBoundary] so the sweep does
/// not repaint the rest of the tree.
class AppShimmer extends StatefulWidget {
  final Widget child;

  const AppShimmer({super.key, required this.child});

  @override
  State<AppShimmer> createState() => _AppShimmerState();
}

class _AppShimmerState extends State<AppShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      return widget.child;
    }
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        child: widget.child,
        builder: (context, child) {
          return ShaderMask(
            blendMode: BlendMode.srcATop,
            shaderCallback: (bounds) {
              final dx =
                  -bounds.width + (2 * bounds.width + 160) * _controller.value;
              return LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.topRight,
                colors: [
                  Colors.white.withValues(alpha: 0),
                  Colors.white.withValues(alpha: 0.55),
                  Colors.white.withValues(alpha: 0),
                ],
                stops: const [0.35, 0.5, 0.65],
                transform: _GradientSlide(dx),
              ).createShader(bounds);
            },
            child: child,
          );
        },
      ),
    );
  }
}

class _GradientSlide extends GradientTransform {
  final double dx;
  const _GradientSlide(this.dx);

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(dx, 0, 0);
  }
}

/// Rounded grey placeholder block.
class AppSkeletonBox extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius borderRadius;

  const AppSkeletonBox({
    super.key,
    this.width = double.infinity,
    required this.height,
    this.borderRadius = const BorderRadius.all(
      Radius.circular(AppRadius.small),
    ),
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: borderRadius,
      ),
    );
  }
}

/// Full-width skeleton card mimicking a list row (avatar + two lines).
class AppSkeletonCard extends StatelessWidget {
  const AppSkeletonCard({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        children: [
          const AppSkeletonBox(
            width: 46,
            height: 46,
            borderRadius: BorderRadius.all(Radius.circular(AppRadius.medium)),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSkeletonBox(height: 14, width: 180),
                const SizedBox(height: 10),
                AppSkeletonBox(height: 10, width: 120),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Loading state placeholder for a page of rows.
class AppSkeletonList extends StatelessWidget {
  final int itemCount;
  final EdgeInsets padding;

  const AppSkeletonList({
    super.key,
    this.itemCount = 5,
    this.padding = const EdgeInsets.symmetric(vertical: 12),
  });

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Padding(
        padding: padding,
        child: Column(
          children: List.generate(
            itemCount,
            (index) => const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: AppSkeletonCard(),
            ),
          ),
        ),
      ),
    );
  }
}

/// Loading state placeholder for a 2-column grid of cards.
class AppSkeletonGrid extends StatelessWidget {
  final int itemCount;

  const AppSkeletonGrid({super.key, this.itemCount = 6});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppShimmer(
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: itemCount,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 400,
          mainAxisExtent: 96,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: const Row(
              children: [
                AppSkeletonBox(
                  width: 50,
                  height: 50,
                  borderRadius: BorderRadius.all(
                    Radius.circular(AppRadius.medium),
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppSkeletonBox(height: 14),
                      SizedBox(height: 10),
                      AppSkeletonBox(height: 10, width: 90),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
