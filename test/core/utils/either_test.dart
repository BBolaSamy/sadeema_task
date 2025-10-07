import 'package:flutter_test/flutter_test.dart';

import 'package:sadeema_task/core/utils/either.dart';

void main() {
  group('Either', () {
    test('Left should be left', () {
      const either = Left<String, int>('error');
      expect(either.isLeft, true);
      expect(either.isRight, false);
    });

    test('Right should be right', () {
      const either = Right<String, int>(42);
      expect(either.isLeft, false);
      expect(either.isRight, true);
    });

    test('fold should call left function for Left', () {
      const either = Left<String, int>('error');
      final result = either.fold(
        (left) => 'Left: $left',
        (right) => 'Right: $right',
      );
      expect(result, 'Left: error');
    });

    test('fold should call right function for Right', () {
      const either = Right<String, int>(42);
      final result = either.fold(
        (left) => 'Left: $left',
        (right) => 'Right: $right',
      );
      expect(result, 'Right: 42');
    });
  });
}
