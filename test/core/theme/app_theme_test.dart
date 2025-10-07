import 'package:flutter_test/flutter_test.dart';

import 'package:sadeema_task/core/theme/app_theme.dart';

void main() {
  group('AppTheme', () {
    test('light theme has proper color scheme', () {
      final theme = AppTheme.light;
      
      expect(theme.colorScheme.primary, isNotNull);
      expect(theme.colorScheme.secondary, isNotNull);
      expect(theme.colorScheme.surface, isNotNull);
      expect(theme.colorScheme.background, isNotNull);
    });

    test('light theme has proper text theme', () {
      final theme = AppTheme.light;
      
      expect(theme.textTheme.headlineLarge, isNotNull);
      expect(theme.textTheme.headlineMedium, isNotNull);
      expect(theme.textTheme.bodyLarge, isNotNull);
      expect(theme.textTheme.bodyMedium, isNotNull);
    });

    test('light theme uses Material 3', () {
      final theme = AppTheme.light;
      
      expect(theme.useMaterial3, true);
    });
  });
}
