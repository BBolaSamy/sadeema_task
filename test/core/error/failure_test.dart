import 'package:flutter_test/flutter_test.dart';

import 'package:sadeema_task/core/error/failure.dart';

void main() {
  group('Failure', () {
    test('NetworkFailure should have correct properties', () {
      const failure = NetworkFailure('Network error', code: 500);
      expect(failure.message, 'Network error');
      expect(failure.code, 500);
    });

    test('ServerFailure should have correct properties', () {
      const failure = ServerFailure('Server error', code: 404);
      expect(failure.message, 'Server error');
      expect(failure.code, 404);
    });

    test('AuthFailure should have correct properties', () {
      const failure = AuthFailure('Auth error', code: 401);
      expect(failure.message, 'Auth error');
      expect(failure.code, 401);
    });

    test('ValidationFailure should have correct properties', () {
      const failure = ValidationFailure('Validation error');
      expect(failure.message, 'Validation error');
      expect(failure.code, null);
    });

    test('UnknownFailure should have correct properties', () {
      const failure = UnknownFailure('Unknown error', code: 999);
      expect(failure.message, 'Unknown error');
      expect(failure.code, 999);
    });

    test('Failures should be equal when properties match', () {
      const failure1 = NetworkFailure('Network error', code: 500);
      const failure2 = NetworkFailure('Network error', code: 500);
      expect(failure1, equals(failure2));
    });

    test('Failures should not be equal when properties differ', () {
      const failure1 = NetworkFailure('Network error', code: 500);
      const failure2 = NetworkFailure('Different error', code: 500);
      expect(failure1, isNot(equals(failure2)));
    });
  });
}
