import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sadeema_task/core/services/token_storage_service.dart';
import 'package:sadeema_task/features/auth/domain/entities/user.dart';
import 'package:sadeema_task/features/auth/presentation/bloc/auth_bloc.dart';

class _MockTokenStorageService extends Mock implements TokenStorageService {}

void main() {
  late _MockTokenStorageService tokenStorageService;
  late AuthBloc authBloc;

  setUp(() {
    tokenStorageService = _MockTokenStorageService();
    authBloc = AuthBloc(tokenStorageService);
  });

  group('AuthBloc', () {
    test('initial state is AuthInitial', () {
      expect(authBloc.state, const AuthInitial());
    });

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthAuthenticated] when user is already logged in',
      build: () {
        when(() => tokenStorageService.isLoggedIn()).thenReturn(true);
        when(() => tokenStorageService.getToken()).thenReturn('test_token');
        when(() => tokenStorageService.getUserData()).thenReturn({
          'id': 1,
          'name': 'Test User',
          'email': 'test@example.com',
          'phone': '01029535630',
          'type': 'child',
          'system_id': 1,
          'stage_id': 1,
          'classroom_id': 1,
          'term_id': 1,
          'path_id': null,
        });
        return authBloc;
      },
      act: (bloc) => bloc.add(const AuthStarted()),
      expect: () => [
        const AuthLoading(),
        isA<AuthAuthenticated>().having(
          (state) => state.user.id,
          'user.id',
          1,
        ),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthUnauthenticated] when user is not logged in',
      build: () {
        when(() => tokenStorageService.isLoggedIn()).thenReturn(false);
        return authBloc;
      },
      act: (bloc) => bloc.add(const AuthStarted()),
      expect: () => [
        const AuthLoading(),
        const AuthUnauthenticated(),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthUnauthenticated] when token exists but no user data',
      build: () {
        when(() => tokenStorageService.isLoggedIn()).thenReturn(true);
        when(() => tokenStorageService.getUserData()).thenReturn(null);
        when(() => tokenStorageService.clearAuthData()).thenAnswer((_) async {});
        return authBloc;
      },
      act: (bloc) => bloc.add(const AuthStarted()),
      expect: () => [
        const AuthLoading(),
        const AuthUnauthenticated(),
      ],
      verify: (_) {
        verify(() => tokenStorageService.clearAuthData()).called(1);
      },
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthUnauthenticated] when error occurs during auth check',
      build: () {
        when(() => tokenStorageService.isLoggedIn()).thenThrow(Exception('Storage error'));
        when(() => tokenStorageService.clearAuthData()).thenAnswer((_) async {});
        return authBloc;
      },
      act: (bloc) => bloc.add(const AuthStarted()),
      expect: () => [
        const AuthLoading(),
        const AuthUnauthenticated(),
      ],
      verify: (_) {
        verify(() => tokenStorageService.clearAuthData()).called(1);
      },
    );

    blocTest<AuthBloc, AuthState>(
      'emits AuthAuthenticated when login success event is added',
      build: () => authBloc,
      seed: () => const AuthUnauthenticated(),
      act: (bloc) => bloc.add(AuthLoginSuccess(const User(
        id: 1,
        name: 'Test User',
        token: 'test_token',
        phone: '01029535630',
        type: 'child',
        systemId: 1,
        stageId: 1,
        classroomId: 1,
        termId: 1,
      ))),
      expect: () => [
        isA<AuthAuthenticated>().having(
          (state) => state.user.name,
          'user.name',
          'Test User',
        ),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'emits AuthUnauthenticated and clears auth data when logout event is added',
      build: () {
        when(() => tokenStorageService.clearAuthData()).thenAnswer((_) async {});
        return authBloc;
      },
      seed: () => AuthAuthenticated(const User(
        id: 1,
        name: 'Test User',
        token: 'test_token',
        phone: '01029535630',
        type: 'child',
        systemId: 1,
        stageId: 1,
        classroomId: 1,
        termId: 1,
      )),
      act: (bloc) => bloc.add(const AuthLogout()),
      expect: () => [
        const AuthUnauthenticated(),
      ],
      verify: (_) {
        verify(() => tokenStorageService.clearAuthData()).called(1);
      },
    );
  });
}
