import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sadeema_task/core/theme/atoms/skeleton.dart';

void main() {
  group('SkeletonBox', () {
    testWidgets('renders with default properties', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SkeletonBox(),
          ),
        ),
      );

      expect(find.byType(Container), findsOneWidget);
    });

    testWidgets('renders with custom width and height', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SkeletonBox(width: 100, height: 50),
          ),
        ),
      );

      final container = tester.widget<Container>(find.byType(Container));
      final boxConstraints = container.constraints as BoxConstraints;
      
      expect(boxConstraints.maxWidth, 100);
      expect(boxConstraints.maxHeight, 50);
    });

    testWidgets('renders with custom border radius', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkeletonBox(borderRadius: BorderRadius.circular(16)),
          ),
        ),
      );

      final container = tester.widget<Container>(find.byType(Container));
      final decoration = container.decoration as BoxDecoration;
      
      expect(decoration.borderRadius, BorderRadius.circular(16));
    });
  });
}
