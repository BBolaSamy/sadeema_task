import 'package:flutter/material.dart';
import '../theme/kids_theme.dart';

/// A friendly error view with emoji and retry functionality
class KidsErrorView extends StatelessWidget {
  final String message;
  final String? emoji;
  final VoidCallback? onRetry;
  final String? retryText;
  final IconData? icon;

  const KidsErrorView({
    super.key,
    required this.message,
    this.emoji,
    this.onRetry,
    this.retryText,
    this.icon,
  });

  /// Network error view
  const KidsErrorView.network({
    super.key,
    this.message = 'Oops! No internet connection',
    this.onRetry,
    this.retryText,
  }) : emoji = '📡',
       icon = Icons.wifi_off_rounded;

  /// Server error view
  const KidsErrorView.server({
    super.key,
    this.message = 'Something went wrong on our end',
    this.onRetry,
    this.retryText,
  }) : emoji = '🔧',
       icon = Icons.error_outline_rounded;

  /// Not found error view
  const KidsErrorView.notFound({
    super.key,
    this.message = 'Nothing found here',
    this.onRetry,
    this.retryText,
  }) : emoji = '🔍',
       icon = Icons.search_off_rounded;

  /// Generic error view
  const KidsErrorView.generic({
    super.key,
    this.message = 'Something went wrong',
    this.onRetry,
    this.retryText,
  }) : emoji = '😅',
       icon = Icons.sentiment_neutral_rounded;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(KidsTheme.space24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Emoji or Icon
            if (emoji != null)
              Text(
                emoji!,
                style: const TextStyle(fontSize: 64),
              )
            else if (icon != null)
              Icon(
                icon,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),
            
            const SizedBox(height: KidsTheme.space16),
            
            // Error message
            Text(
              message,
              style: KidsTextStyles.titleMedium.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: KidsTheme.space24),
            
            // Retry button
            if (onRetry != null)
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: Text(retryText ?? 'Try Again'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: KidsTheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: KidsTheme.space24,
                    vertical: KidsTheme.space12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(KidsTheme.radius24),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// A friendly empty state view
class KidsEmptyView extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? emoji;
  final IconData? icon;
  final Widget? action;
  final String? actionText;
  final VoidCallback? onAction;

  const KidsEmptyView({
    super.key,
    required this.title,
    this.subtitle,
    this.emoji,
    this.icon,
    this.action,
    this.actionText,
    this.onAction,
  });

  /// No content empty view
  const KidsEmptyView.noContent({
    super.key,
    this.title = 'No content yet',
    this.subtitle = 'Check back later for new content',
    this.action,
    this.actionText,
    this.onAction,
  }) : emoji = '📭',
       icon = Icons.inbox_outlined;

  /// No search results empty view
  const KidsEmptyView.noResults({
    super.key,
    this.title = 'No results found',
    this.subtitle = 'Try adjusting your search',
    this.action,
    this.actionText,
    this.onAction,
  }) : emoji = '🔍',
       icon = Icons.search_off_rounded;

  /// No favorites empty view
  const KidsEmptyView.noFavorites({
    super.key,
    this.title = 'No favorites yet',
    this.subtitle = 'Start adding items to your favorites',
    this.action,
    this.actionText,
    this.onAction,
  }) : emoji = '⭐',
       icon = Icons.favorite_border_rounded;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(KidsTheme.space24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Emoji or Icon
            if (emoji != null)
              Text(
                emoji!,
                style: const TextStyle(fontSize: 64),
              )
            else if (icon != null)
              Icon(
                icon,
                size: 64,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            
            const SizedBox(height: KidsTheme.space16),
            
            // Title
            Text(
              title,
              style: KidsTextStyles.titleLarge.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            
            if (subtitle != null) ...[
              const SizedBox(height: KidsTheme.space8),
              Text(
                subtitle!,
                style: KidsTextStyles.bodyMedium.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.7),
                ),
                textAlign: TextAlign.center,
              ),
            ],
            
            const SizedBox(height: KidsTheme.space24),
            
            // Action button
            if (action != null)
              action!
            else if (onAction != null && actionText != null)
              ElevatedButton.icon(
                onPressed: onAction,
                icon: const Icon(Icons.add_rounded),
                label: Text(actionText!),
                style: ElevatedButton.styleFrom(
                  backgroundColor: KidsTheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: KidsTheme.space24,
                    vertical: KidsTheme.space12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(KidsTheme.radius24),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// A loading state with friendly message
class KidsLoadingView extends StatelessWidget {
  final String message;
  final String? emoji;
  final Widget? progressIndicator;

  const KidsLoadingView({
    super.key,
    this.message = 'Loading...',
    this.emoji,
    this.progressIndicator,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(KidsTheme.space24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Emoji
            if (emoji != null)
              Text(
                emoji!,
                style: const TextStyle(fontSize: 48),
              ),
            
            const SizedBox(height: KidsTheme.space16),
            
            // Progress indicator
            progressIndicator ?? 
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(KidsTheme.primary),
                ),
            
            const SizedBox(height: KidsTheme.space16),
            
            // Loading message
            Text(
              message,
              style: KidsTextStyles.bodyMedium.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
