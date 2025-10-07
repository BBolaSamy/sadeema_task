import 'package:flutter/material.dart';
import '../theme/kids_theme.dart';

/// A shimmer loading effect for skeleton screens
class KidsShimmer extends StatefulWidget {
  final Widget child;
  final Color? baseColor;
  final Color? highlightColor;
  final Duration duration;

  const KidsShimmer({
    super.key,
    required this.child,
    this.baseColor,
    this.highlightColor,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  State<KidsShimmer> createState() => _KidsShimmerState();
}

class _KidsShimmerState extends State<KidsShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    _animation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final baseColor = widget.baseColor ?? 
        Theme.of(context).colorScheme.surfaceContainerHighest;
    final highlightColor = widget.highlightColor ?? 
        Theme.of(context).colorScheme.surface;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                baseColor,
                highlightColor,
                baseColor,
              ],
              stops: [
                _animation.value - 0.3,
                _animation.value,
                _animation.value + 0.3,
              ].map((stop) => stop.clamp(0.0, 1.0)).toList(),
            ).createShader(bounds);
          },
          child: widget.child,
        );
      },
    );
  }
}

/// Pre-built shimmer widgets for common use cases
class KidsShimmerBox extends StatelessWidget {
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  const KidsShimmerBox({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return KidsShimmer(
      child: Container(
        width: width,
        height: height ?? 20,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: borderRadius ?? BorderRadius.circular(KidsTheme.radius12),
        ),
      ),
    );
  }
}

class KidsShimmerCard extends StatelessWidget {
  final double? height;

  const KidsShimmerCard({
    super.key,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return KidsShimmer(
      child: Container(
        height: height ?? 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(KidsTheme.radius24),
        ),
        child: Padding(
          padding: const EdgeInsets.all(KidsTheme.space16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const KidsShimmerBox(width: 60, height: 16),
              const SizedBox(height: KidsTheme.space8),
              const KidsShimmerBox(width: double.infinity, height: 20),
              const SizedBox(height: KidsTheme.space8),
              const KidsShimmerBox(width: 100, height: 14),
            ],
          ),
        ),
      ),
    );
  }
}

class KidsShimmerGrid extends StatelessWidget {
  final int itemCount;
  final int crossAxisCount;
  final double? itemHeight;

  const KidsShimmerGrid({
    super.key,
    this.itemCount = 6,
    this.crossAxisCount = 2,
    this.itemHeight,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: 1.2,
        crossAxisSpacing: KidsTheme.space12,
        mainAxisSpacing: KidsTheme.space12,
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) => KidsShimmerCard(height: itemHeight),
    );
  }
}

class KidsShimmerList extends StatelessWidget {
  final int itemCount;
  final double? itemHeight;

  const KidsShimmerList({
    super.key,
    this.itemCount = 5,
    this.itemHeight,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: itemCount,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: KidsTheme.space16,
          vertical: KidsTheme.space8,
        ),
        child: KidsShimmer(
          child: Container(
            height: itemHeight ?? 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(KidsTheme.radius16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(KidsTheme.space16),
              child: Row(
                children: [
                  const KidsShimmerBox(width: 48, height: 48),
                  const SizedBox(width: KidsTheme.space12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const KidsShimmerBox(width: double.infinity, height: 16),
                        const SizedBox(height: KidsTheme.space8),
                        const KidsShimmerBox(width: 120, height: 12),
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
