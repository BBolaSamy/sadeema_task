import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sadeema_task/core/error/failure.dart';
import 'package:sadeema_task/core/services/token_storage_service.dart';
import 'package:sadeema_task/features/auth/data/datasources/auth_remote_ds.dart';
import 'package:sadeema_task/features/auth/data/dto/login_request_dto.dart';
import 'package:sadeema_task/features/auth/data/repositories/auth_repository_impl.dart';

class _MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}
class _MockTokenStorageService extends Mock implements TokenStorageService {}

void main() {
  setUpAll(() {
    registerFallbackValue(LoginRequestDto(
      emailOrPhone: 'test',
      password: 'test',
      type: 'test',
      notiId: 'test',
      mobileId: 'test',
      mobileType: 'test',
    ));
  });
  late _MockAuthRemoteDataSource remoteDataSource;
  late _MockTokenStorageService tokenStorageService;
  late AuthRepositoryImpl repository;

  setUp(() {
    remoteDataSource = _MockAuthRemoteDataSource();
    tokenStorageService = _MockTokenStorageService();
    repository = AuthRepositoryImpl(remoteDataSource, tokenStorageService);
  });

  group('Error Message Extraction', () {
    test('should extract validation errors from 422 response', () async {
      // Arrange
      final dioException = DioException(
        requestOptions: RequestOptions(path: '/api/login'),
        response: Response(
          statusCode: 422,
          data: {
            "status": false,
            "message": "The email or phone field is required.",
            "errors": {
              "email_or_phone": ["The email or phone field is required."],
              "mobile_id": ["The mobile id field is required."]
            },
            "data": null
          },
          requestOptions: RequestOptions(path: '/api/login'),
        ),
      );

      when(() => remoteDataSource.login(any())).thenThrow(dioException);

      // Act
      final result = await repository.login(
        emailOrPhone: '',
        password: '123456',
        type: 'child',
        notiId: 'noti_123',
        mobileId: '',
        mobileType: 'apk',
      );

      // Assert
      expect(result.isLeft, true);
      result.fold(
        (failure) {
          expect(failure, isA<ValidationFailure>());
          expect(failure.message, 'The email or phone field is required., The mobile id field is required.');
          expect(failure.code, 422);
        },
        (user) => fail('Expected failure but got success: $user'),
      );
    });

    test('should extract general message from error response', () async {
      // Arrange
      final dioException = DioException(
        requestOptions: RequestOptions(path: '/api/login'),
        response: Response(
          statusCode: 400,
          data: {
            "status": false,
            "message": "Invalid request format",
            "errors": null,
            "data": null
          },
          requestOptions: RequestOptions(path: '/api/login'),
        ),
      );

      when(() => remoteDataSource.login(any())).thenThrow(dioException);

      // Act
      final result = await repository.login(
        emailOrPhone: '01029535630',
        password: '123456',
        type: 'child',
        notiId: 'noti_123',
        mobileId: 'mobile_123',
        mobileType: 'apk',
      );

      // Assert
      expect(result.isLeft, true);
      result.fold(
        (failure) {
          expect(failure, isA<ServerFailure>());
          expect(failure.message, 'Invalid request format');
          expect(failure.code, 400);
        },
        (user) => fail('Expected failure but got success: $user'),
      );
    });

    test('should return default message when no specific error message', () async {
      // Arrange
      final dioException = DioException(
        requestOptions: RequestOptions(path: '/api/login'),
        response: Response(
          statusCode: 500,
          data: null,
          requestOptions: RequestOptions(path: '/api/login'),
        ),
      );

      when(() => remoteDataSource.login(any())).thenThrow(dioException);

      // Act
      final result = await repository.login(
        emailOrPhone: '01029535630',
        password: '123456',
        type: 'child',
        notiId: 'noti_123',
        mobileId: 'mobile_123',
        mobileType: 'apk',
      );

      // Assert
      expect(result.isLeft, true);
      result.fold(
        (failure) {
          expect(failure, isA<ServerFailure>());
          expect(failure.message, 'Server error. Please try again later.');
          expect(failure.code, 500);
        },
        (user) => fail('Expected failure but got success: $user'),
      );
    });

    test('should handle 401 unauthorized error', () async {
      // Arrange
      final dioException = DioException(
        requestOptions: RequestOptions(path: '/api/login'),
        response: Response(
          statusCode: 401,
          data: {
            "status": false,
            "message": "Invalid credentials",
            "errors": null,
            "data": null
          },
          requestOptions: RequestOptions(path: '/api/login'),
        ),
      );

      when(() => remoteDataSource.login(any())).thenThrow(dioException);

      // Act
      final result = await repository.login(
        emailOrPhone: '01029535630',
        password: 'wrong_password',
        type: 'child',
        notiId: 'noti_123',
        mobileId: 'mobile_123',
        mobileType: 'apk',
      );

      // Assert
      expect(result.isLeft, true);
      result.fold(
        (failure) {
          expect(failure, isA<AuthFailure>());
          expect(failure.message, 'Invalid credentials');
          expect(failure.code, 401);
        },
        (user) => fail('Expected failure but got success: $user'),
      );
    });

    test('should handle network connection error', () async {
      // Arrange
      final dioException = DioException(
        requestOptions: RequestOptions(path: '/api/login'),
        type: DioExceptionType.connectionError,
      );

      when(() => remoteDataSource.login(any())).thenThrow(dioException);

      // Act
      final result = await repository.login(
        emailOrPhone: '01029535630',
        password: '123456',
        type: 'child',
        notiId: 'noti_123',
        mobileId: 'mobile_123',
        mobileType: 'apk',
      );

      // Assert
      expect(result.isLeft, true);
      result.fold(
        (failure) {
          expect(failure, isA<NetworkFailure>());
          expect(failure.message, 'Network error');
        },
        (user) => fail('Expected failure but got success: $user'),
      );
    });
  });
}
