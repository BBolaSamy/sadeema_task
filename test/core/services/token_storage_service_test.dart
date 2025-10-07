import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sadeema_task/core/services/token_storage_service.dart';

class MockSharedPreferences extends Mock implements SharedPreferences {}

void main() {
  late MockSharedPreferences mockPrefs;
  late TokenStorageService tokenStorageService;

  setUp(() {
    mockPrefs = MockSharedPreferences();
    tokenStorageService = TokenStorageService(mockPrefs);
  });

  group('TokenStorageService', () {
    test('should save token successfully', () async {
      // Arrange
      const token = 'test_token_123';
      when(() => mockPrefs.setString(any(), any())).thenAnswer((_) async => true);

      // Act
      await tokenStorageService.saveToken(token);

      // Assert
      verify(() => mockPrefs.setString('auth_token', token)).called(1);
    });

    test('should retrieve saved token', () {
      // Arrange
      const token = 'test_token_123';
      when(() => mockPrefs.getString('auth_token')).thenReturn(token);

      // Act
      final result = tokenStorageService.getToken();

      // Assert
      expect(result, token);
      verify(() => mockPrefs.getString('auth_token')).called(1);
    });

    test('should return null when no token is saved', () {
      // Arrange
      when(() => mockPrefs.getString('auth_token')).thenReturn(null);

      // Act
      final result = tokenStorageService.getToken();

      // Assert
      expect(result, null);
    });

    test('should clear auth data successfully', () async {
      // Arrange
      when(() => mockPrefs.remove(any())).thenAnswer((_) async => true);

      // Act
      await tokenStorageService.clearAuthData();

      // Assert
      verify(() => mockPrefs.remove('auth_token')).called(1);
      verify(() => mockPrefs.remove('user_data')).called(1);
    });

    test('should return true when user is logged in', () {
      // Arrange
      const token = 'test_token_123';
      when(() => mockPrefs.getString('auth_token')).thenReturn(token);

      // Act
      final result = tokenStorageService.isLoggedIn();

      // Assert
      expect(result, true);
    });

    test('should return false when user is not logged in', () {
      // Arrange
      when(() => mockPrefs.getString('auth_token')).thenReturn(null);

      // Act
      final result = tokenStorageService.isLoggedIn();

      // Assert
      expect(result, false);
    });
  });
}
