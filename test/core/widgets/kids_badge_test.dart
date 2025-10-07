import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sadeema_task/core/widgets/kids_badge.dart';

void main() {
  group('KidsBadge', () {
    testWidgets('should render with text', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsBadge(text: 'Test Badge'),
          ),
        ),
      );

      expect(find.text('Test Badge'), findsOneWidget);
    });

    testWidgets('should render easy difficulty badge', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsBadge.easy(),
          ),
        ),
      );

      expect(find.text('Easy'), findsOneWidget);
      expect(find.byIcon(Icons.star_rounded), findsOneWidget);
    });

    testWidgets('should render medium difficulty badge', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsBadge.medium(),
          ),
        ),
      );

      expect(find.text('Medium'), findsOneWidget);
      expect(find.byIcon(Icons.flash_on_rounded), findsOneWidget);
    });

    testWidgets('should render hard difficulty badge', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsBadge.hard(),
          ),
        ),
      );

      expect(find.text('Hard'), findsOneWidget);
      expect(find.byIcon(Icons.local_fire_department_rounded), findsOneWidget);
    });

    testWidgets('should render progress badge', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: KidsBadge.progress(progress: 0.75),
          ),
        ),
      );

      expect(find.text('75%'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
    });

    testWidgets('should render level badge', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: KidsBadge.level(level: 5),
          ),
        ),
      );

      expect(find.text('Level 5'), findsOneWidget);
      expect(find.byIcon(Icons.emoji_events_rounded), findsOneWidget);
    });
  });

  group('KidsMetadataChip', () {
    testWidgets('should render with label and value', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsMetadataChip(
              label: 'Category',
              value: 'Science',
            ),
          ),
        ),
      );

      expect(find.text('Category: Science'), findsOneWidget);
    });

    testWidgets('should handle tap events', (WidgetTester tester) async {
      bool tapped = false;
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: KidsMetadataChip(
              label: 'Tappable',
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Tappable'));
      await tester.pump();

      expect(tapped, isTrue);
    });
  });

  group('KidsProgressBadge', () {
    testWidgets('should render progress indicator', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const Scaffold(
            body: KidsProgressBadge(
              progress: 0.6,
              label: 'Loading',
            ),
          ),
        ),
      );

      expect(find.text('Loading'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}
