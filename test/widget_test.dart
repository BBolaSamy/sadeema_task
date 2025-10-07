// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:sadeema_task/core/theme/app_theme.dart';

void main() {
  testWidgets('App theme test', (WidgetTester tester) async {
    // Test that our theme is properly configured
    final theme = AppTheme.light;
    expect(theme.colorScheme.primary, isNotNull);
    expect(theme.textTheme.bodyLarge, isNotNull);
  });
}
