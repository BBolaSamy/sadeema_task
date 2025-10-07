import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/user.dart';
import '../../../../core/services/token_storage_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final TokenStorageService _tokenStorage;

  AuthBloc(this._tokenStorage) : super(const AuthInitial()) {
    on<AuthStarted>(_onAuthStarted);
    on<AuthLoginSuccess>(_onAuthLoginSuccess);
    on<AuthLogout>(_onAuthLogout);
  }

  Future<void> _onAuthStarted(AuthStarted event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    
    try {
      // Check if user is already logged in
      if (_tokenStorage.isLoggedIn()) {
        final userData = _tokenStorage.getUserData();
        if (userData != null) {
          // Create User entity from saved data
          final user = User(
            id: userData['id'] as int,
            name: userData['name'] as String,
            token: _tokenStorage.getToken()!,
            email: userData['email'] as String?,
            phone: userData['phone'] as String,
            type: userData['type'] as String,
            systemId: userData['system_id'] as int,
            stageId: userData['stage_id'] as int,
            classroomId: userData['classroom_id'] as int,
            termId: userData['term_id'] as int,
            pathId: userData['path_id'] as int?,
          );
          emit(AuthAuthenticated(user));
        } else {
          // Token exists but no user data, clear auth data
          await _tokenStorage.clearAuthData();
          emit(const AuthUnauthenticated());
        }
      } else {
        emit(const AuthUnauthenticated());
      }
    } catch (e) {
      // If there's an error, clear auth data and show login
      await _tokenStorage.clearAuthData();
      emit(const AuthUnauthenticated());
    }
  }

  void _onAuthLoginSuccess(AuthLoginSuccess event, Emitter<AuthState> emit) {
    emit(AuthAuthenticated(event.user));
  }

  Future<void> _onAuthLogout(AuthLogout event, Emitter<AuthState> emit) async {
    await _tokenStorage.clearAuthData();
    emit(const AuthUnauthenticated());
  }
}
