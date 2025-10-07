import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sadeema_task/core/widgets/kids_error_view.dart';

void main() {
  group('KidsErrorView', () {
    testWidgets('should render with message and emoji', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsErrorView(
              message: 'Something went wrong',
              emoji: '😅',
            ),
          ),
        ),
      );

      expect(find.text('Something went wrong'), findsOneWidget);
      expect(find.text('😅'), findsOneWidget);
    });

    testWidgets('should render network error view', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsErrorView.network(),
          ),
        ),
      );

      expect(find.text('Oops! No internet connection'), findsOneWidget);
      expect(find.text('📡'), findsOneWidget);
    });

    testWidgets('should render server error view', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsErrorView.server(),
          ),
        ),
      );

      expect(find.text('Something went wrong on our end'), findsOneWidget);
      expect(find.text('🔧'), findsOneWidget);
    });

    testWidgets('should handle retry button', (WidgetTester tester) async {
      bool retried = false;
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: KidsErrorView(
              message: 'Test error',
              onRetry: () => retried = true,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Try Again'));
      await tester.pump();

      expect(retried, isTrue);
    });
  });

  group('KidsEmptyView', () {
    testWidgets('should render no content view', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsEmptyView.noContent(),
          ),
        ),
      );

      expect(find.text('No content yet'), findsOneWidget);
      expect(find.text('Check back later for new content'), findsOneWidget);
      expect(find.text('📭'), findsOneWidget);
    });

    testWidgets('should render no results view', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsEmptyView.noResults(),
          ),
        ),
      );

      expect(find.text('No results found'), findsOneWidget);
      expect(find.text('Try adjusting your search'), findsOneWidget);
      expect(find.text('🔍'), findsOneWidget);
    });

    testWidgets('should handle action button', (WidgetTester tester) async {
      bool actionPressed = false;
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: KidsEmptyView(
              title: 'Test Empty',
              onAction: () => actionPressed = true,
              actionText: 'Add Item',
            ),
          ),
        ),
      );

      await tester.tap(find.text('Add Item'));
      await tester.pump();

      expect(actionPressed, isTrue);
    });
  });

  group('KidsLoadingView', () {
    testWidgets('should render loading view', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsLoadingView(),
          ),
        ),
      );

      expect(find.text('Loading...'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should render with custom message and emoji', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsLoadingView(
              message: 'Please wait...',
              emoji: '⏳',
            ),
          ),
        ),
      );

      expect(find.text('Please wait...'), findsOneWidget);
      expect(find.text('⏳'), findsOneWidget);
    });
  });
}
