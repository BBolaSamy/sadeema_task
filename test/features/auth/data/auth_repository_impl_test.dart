import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sadeema_task/core/error/failure.dart';
import 'package:sadeema_task/core/services/token_storage_service.dart';
import 'package:sadeema_task/features/auth/data/datasources/auth_remote_ds.dart';
import 'package:sadeema_task/features/auth/data/dto/login_request_dto.dart';
import 'package:sadeema_task/features/auth/data/dto/login_response_dto.dart';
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

  group('login', () {
    test('returns User on successful login', () async {
      // Arrange
      final loginResponse = LoginResponseDto(
        status: true,
        message: null,
        errors: null,
        data: LoginDataDto(
          token: 'test_token',
          loginData: LoginUserDataDto(
            id: 1,
            name: 'Test User',
            email: null,
            isVip: false,
            references: 0,
            points: 0,
            attendanceWeeks: 0,
            phone: '01029535630',
            phoneVerified: 1,
            countryCode: null,
            fakeNumber: 0,
            type: 'child',
            gendar: 'male',
            mobileId: 'mobile_123',
            mobileType: 'apk',
            img: null,
            socialId: null,
            username: 'test_user',
            lock: 'no',
            lockMessage: null,
            systemId: 1,
            stageId: 1,
            classroomId: 1,
            termId: 1,
            pathId: null,
            institutionId: null,
            createdAt: '2025-01-01',
            updatedAt: '2025-01-01',
            system: const SystemDto(id: 1, name: 'Test System'),
            stage: const StageDto(id: 1, name: 'Test Stage'),
            classroom: const ClassroomDto(id: 1, name: 'Test Classroom'),
            term: const TermDto(id: 1, name: 'Test Term'),
          ),
        ),
      );

      when(() => remoteDataSource.login(any())).thenAnswer((_) async => loginResponse);
      when(() => tokenStorageService.saveToken(any())).thenAnswer((_) async {});
      when(() => tokenStorageService.saveUserData(any())).thenAnswer((_) async {});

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
      expect(result.isRight, true);
      result.fold(
        (failure) => fail('Expected success but got failure: $failure'),
        (user) {
          expect(user.id, 1);
          expect(user.name, 'Test User');
          expect(user.token, 'test_token');
          expect(user.phone, '01029535630');
          expect(user.type, 'child');
        },
      );
      verify(() => tokenStorageService.saveToken('test_token')).called(1);
    });

    test('returns AuthFailure on 401 error', () async {
      // Arrange
      when(() => remoteDataSource.login(any())).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/api/login'),
          response: Response(
            statusCode: 401,
            requestOptions: RequestOptions(path: '/api/login'),
          ),
        ),
      );

      // Act
      final result = await repository.login(
        emailOrPhone: '01029535630',
        password: 'wrong',
        type: 'child',
        notiId: 'noti_123',
        mobileId: 'mobile_123',
        mobileType: 'apk',
      );

      // Assert
      expect(result.isLeft, true);
      result.fold(
        (failure) => expect(failure, isA<AuthFailure>()),
        (user) => fail('Expected failure but got success: $user'),
      );
    });

    test('returns NetworkFailure on connection error', () async {
      // Arrange
      when(() => remoteDataSource.login(any())).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/api/login'),
          type: DioExceptionType.connectionError,
        ),
      );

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
        (failure) => expect(failure, isA<NetworkFailure>()),
        (user) => fail('Expected failure but got success: $user'),
      );
    });

    test('returns ServerFailure when login status is false', () async {
      // Arrange
      final failedResponse = LoginResponseDto(
        status: false,
        message: 'Invalid credentials',
        errors: null,
        data: null,
      );

      when(() => remoteDataSource.login(any())).thenAnswer((_) async => failedResponse);

      // Act
      final result = await repository.login(
        emailOrPhone: '01029535630',
        password: 'wrong',
        type: 'child',
        notiId: 'noti_123',
        mobileId: 'mobile_123',
        mobileType: 'apk',
      );

      // Assert
      expect(result.isLeft, true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (user) => fail('Expected failure but got success: $user'),
      );
    });
  });
}