import 'package:flutter/material.dart';
import '../theme/kids_theme.dart';

/// A playful badge widget for displaying levels, progress, difficulty, etc.
class KidsBadge extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final IconData? icon;
  final double? size;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;

  const KidsBadge({
    super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.icon,
    this.size,
    this.padding,
    this.borderRadius,
  });

  /// Easy difficulty badge
  const KidsBadge.easy({
    super.key,
    this.size,
    this.padding,
    this.borderRadius,
  }) : text = 'Easy',
       backgroundColor = KidsTheme.success,
       textColor = Colors.white,
       icon = Icons.star_rounded;

  /// Medium difficulty badge
  const KidsBadge.medium({
    super.key,
    this.size,
    this.padding,
    this.borderRadius,
  }) : text = 'Medium',
       backgroundColor = KidsTheme.secondary,
       textColor = Colors.black,
       icon = Icons.flash_on_rounded;

  /// Hard difficulty badge
  const KidsBadge.hard({
    super.key,
    this.size,
    this.padding,
    this.borderRadius,
  }) : text = 'Hard',
       backgroundColor = KidsTheme.danger,
       textColor = Colors.white,
       icon = Icons.local_fire_department_rounded;

  /// Progress badge
  KidsBadge.progress({
    super.key,
    required double progress,
    this.size,
    this.padding,
    this.borderRadius,
  }) : text = '${(progress * 100).round()}%',
       backgroundColor = KidsTheme.primary,
       textColor = Colors.white,
       icon = Icons.check_circle_rounded;

  /// Level badge
  KidsBadge.level({
    super.key,
    required int level,
    this.size,
    this.padding,
    this.borderRadius,
  }) : text = 'Level $level',
       backgroundColor = KidsTheme.tertiary,
       textColor = Colors.white,
       icon = Icons.emoji_events_rounded;

  @override
  Widget build(BuildContext context) {
    final effectiveSize = size ?? 1.0;
    final effectivePadding = padding ?? EdgeInsets.symmetric(
      horizontal: KidsTheme.space8 * effectiveSize,
      vertical: KidsTheme.space4 * effectiveSize,
    );
    final effectiveBorderRadius = borderRadius ?? 
        BorderRadius.circular(KidsTheme.radius16 * effectiveSize);

    return Container(
      padding: effectivePadding,
      decoration: BoxDecoration(
        color: backgroundColor ?? KidsTheme.primary,
        borderRadius: effectiveBorderRadius,
        boxShadow: [
          BoxShadow(
            color: (backgroundColor ?? KidsTheme.primary).withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 16 * effectiveSize,
              color: textColor ?? Colors.white,
            ),
            SizedBox(width: KidsTheme.space4 * effectiveSize),
          ],
          Text(
            text,
            style: KidsTextStyles.labelMedium.copyWith(
              color: textColor ?? Colors.white,
              fontSize: (KidsTextStyles.labelMedium.fontSize ?? 12) * effectiveSize,
            ),
          ),
        ],
      ),
    );
  }
}

/// A specialized badge for displaying metadata chips
class KidsMetadataChip extends StatelessWidget {
  final String label;
  final String? value;
  final IconData? icon;
  final Color? color;
  final VoidCallback? onTap;

  const KidsMetadataChip({
    super.key,
    required this.label,
    this.value,
    this.icon,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final chipColor = color ?? Theme.of(context).colorScheme.surfaceContainerHighest;
    final textColor = Theme.of(context).colorScheme.onSurfaceVariant;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(KidsTheme.radius16),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: KidsTheme.space8,
            vertical: KidsTheme.space4,
          ),
          decoration: BoxDecoration(
            color: chipColor,
            borderRadius: BorderRadius.circular(KidsTheme.radius16),
            border: Border.all(
              color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 14,
                  color: textColor,
                ),
                const SizedBox(width: KidsTheme.space4),
              ],
              Text(
                value != null ? '$label: $value' : label,
                style: KidsTextStyles.labelSmall.copyWith(
                  color: textColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A progress indicator badge
class KidsProgressBadge extends StatelessWidget {
  final double progress;
  final String? label;
  final Color? color;
  final bool showPercentage;

  const KidsProgressBadge({
    super.key,
    required this.progress,
    this.label,
    this.color,
    this.showPercentage = true,
  });

  @override
  Widget build(BuildContext context) {
    final progressColor = color ?? KidsTheme.primary;
    final clampedProgress = progress.clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: KidsTheme.space8,
        vertical: KidsTheme.space4,
      ),
      decoration: BoxDecoration(
        color: progressColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(KidsTheme.radius16),
        border: Border.all(
          color: progressColor.withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              value: clampedProgress,
              strokeWidth: 2,
              backgroundColor: progressColor.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
            ),
          ),
          const SizedBox(width: KidsTheme.space4),
          Text(
            label ?? (showPercentage ? '${(clampedProgress * 100).round()}%' : ''),
            style: KidsTextStyles.labelSmall.copyWith(
              color: progressColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
