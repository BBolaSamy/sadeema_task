import 'package:flutter/material.dart';
import '../theme/kids_theme.dart';

/// A playful card widget with rounded corners, soft shadow, and optional gradient header
class KidsCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;
  final Gradient? headerGradient;
  final Widget? header;
  final VoidCallback? onTap;
  final bool showShadow;
  final double? width;
  final double? height;

  const KidsCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.headerGradient,
    this.header,
    this.onTap,
    this.showShadow = true,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: width,
      height: height,
      margin: margin ?? const EdgeInsets.all(KidsTheme.space8),
      decoration: BoxDecoration(
        color: backgroundColor ?? KidsTheme.surface,
        borderRadius: BorderRadius.circular(KidsTheme.radius24),
        boxShadow: showShadow ? KidsTheme.cardShadow : null,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null || headerGradient != null) ...[
            Container(
              decoration: BoxDecoration(
                gradient: headerGradient,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(KidsTheme.radius24),
                  topRight: Radius.circular(KidsTheme.radius24),
                ),
              ),
              child: header,
            ),
          ],
          Padding(
            padding: padding ?? const EdgeInsets.all(KidsTheme.space16),
            child: child,
          ),
        ],
      ),
    );

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(KidsTheme.radius24),
          child: card,
        ),
      );
    }

    return card;
  }
}

/// A specialized card for displaying educational content
class KidsContentCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? accentColor;
  final bool isSelected;

  const KidsContentCard({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.accentColor,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return KidsCard(
      onTap: onTap,
      backgroundColor: isSelected 
          ? (accentColor ?? KidsTheme.primary).withValues(alpha: 0.1)
          : null,
      child: Row(
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: KidsTheme.space12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: KidsTextStyles.titleMedium.copyWith(
                    color: isSelected 
                        ? (accentColor ?? KidsTheme.primary)
                        : null,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: KidsTheme.space4),
                  Text(
                    subtitle!,
                    style: KidsTextStyles.bodySmall.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: KidsTheme.space12),
            trailing!,
          ],
        ],
      ),
    );
  }
}
