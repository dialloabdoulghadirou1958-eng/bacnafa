import 'package:material_ui/material_ui.dart';
import '../design/app_motion.dart';
import '../../app/theme/app_colors.dart';
import '../design/app_radius.dart';
import '../../app/theme/app_text_styles.dart';
import 'app_button.dart';

/// États de chargement, d'erreur et de contenu vide en style monochrome.
class AppSkeletonLine extends StatefulWidget {
  final double width;
  final double height;
  final double radius;

  const AppSkeletonLine({
    super.key,
    this.width = double.infinity,
    this.height = 14,
    this.radius = 7,
  });

  @override
  State<AppSkeletonLine> createState() => _AppSkeletonLineState();
}

class _AppSkeletonLineState extends State<AppSkeletonLine>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: AppMotion.slow);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started) {
      _started = true;
      if (!MediaQuery.of(context).disableAnimations) {
        _controller.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = 0.5 + 0.5 * Curves.easeInOut.transform(_controller.value);
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: Color.lerp(
              palette.surfaceContainer,
              palette.surfaceContainerHigh,
              t,
            ),
            borderRadius: BorderRadius.circular(widget.radius),
          ),
        );
      },
    );
  }
}

class AppSkeletonCard extends StatelessWidget {
  const AppSkeletonCard({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: palette.borderSubtle),
      ),
      child: Row(
        children: [
          const AppSkeletonLine(width: 46, height: 46, radius: 14),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppSkeletonLine(width: double.infinity, height: 15),
                const SizedBox(height: 8),
                const AppSkeletonLine(width: 120, height: 11, radius: 5),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AppSkeletonList extends StatelessWidget {
  final int itemCount;

  const AppSkeletonList({super.key, this.itemCount = 4});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        itemCount,
        (index) => const Padding(
          padding: EdgeInsets.only(bottom: 12),
          child: AppSkeletonCard(),
        ),
      ),
    );
  }
}

class AppSkeletonGrid extends StatelessWidget {
  final int itemCount;

  const AppSkeletonGrid({super.key, this.itemCount = 4});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 640 ? 2 : 1;
        final rows = (itemCount / columns).ceil();
        return Column(
          children: List.generate(rows, (row) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: List.generate(columns, (column) {
                  final index = row * columns + column;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: column < columns - 1 ? 12 : 0,
                      ),
                      child: index < itemCount
                          ? const AppSkeletonCard()
                          : const SizedBox.shrink(),
                    ),
                  );
                }),
              ),
            );
          }),
        );
      },
    );
  }
}

class AppLaunchLoader extends StatelessWidget {
  const AppLaunchLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      strokeWidth: 2.2,
      strokeCap: StrokeCap.round,
      color: context.colors.textPrimary,
    );
  }
}

class AppErrorState extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onRetry;

  const AppErrorState({
    super.key,
    this.title = 'Impossible de charger',
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: palette.surfaceContainer,
                borderRadius: BorderRadius.circular(AppRadius.card),
              ),
              child: Icon(
                Icons.cloud_off_rounded,
                color: palette.textPrimary,
                size: 28,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: AppTextStyles.headlineSmall.copyWith(
                color: palette.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              message,
              style: AppTextStyles.bodyMedium.copyWith(
                color: palette.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 18),
              AppPrimaryButton(
                text: 'Réessayer',
                icon: Icons.refresh_rounded,
                variant: AppButtonVariant.filled,
                onPressed: onRetry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class AppEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const AppEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: palette.surfaceContainer,
                borderRadius: BorderRadius.circular(AppRadius.card),
              ),
              child: Icon(icon, color: palette.textPrimary, size: 28),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: AppTextStyles.headlineSmall.copyWith(
                color: palette.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              message,
              style: AppTextStyles.bodyMedium.copyWith(
                color: palette.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
