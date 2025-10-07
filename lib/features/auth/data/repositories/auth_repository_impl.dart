import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/services/token_storage_service.dart';
import '../../../../core/utils/either.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_ds.dart';
import '../dto/login_request_dto.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final TokenStorageService _tokenStorage;

  AuthRepositoryImpl(this._remote, this._tokenStorage);

  @override
  Future<Either<Failure, User>> login({
    required String emailOrPhone,
    required String password,
    required String type,
    required String notiId,
    required String mobileId,
    required String mobileType,
  }) async {
    try {
      final body = LoginRequestDto(
        emailOrPhone: emailOrPhone,
        password: password,
        type: type,
        notiId: notiId,
        mobileId: mobileId,
        mobileType: mobileType,
      );
      
      final response = await _remote.login(body);

      // Check if login was successful
      if (!response.status) {
        final errorMessage = response.message ?? 'Login failed';
        return Left(ServerFailure(errorMessage));
      }

      // Check if we have data
      if (response.data == null) {
        return Left(ServerFailure('No user data received'));
      }

      // Save token and user data
      await _tokenStorage.saveToken(response.data!.token);
      await _tokenStorage.saveUserData(response.data!.loginData.toJson());

      // Convert to User entity
      final user = response.data!.toEntity();
      return Right(user);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError || e.type == DioExceptionType.connectionTimeout) {
        return Left(NetworkFailure('Network error'));
      }
      
      final statusCode = e.response?.statusCode;
      final errorMessage = _extractErrorMessage(e);
      
      if (statusCode == 401) {
        return Left(AuthFailure(errorMessage, code: statusCode));
      } else if (statusCode == 422) {
        return Left(ValidationFailure(errorMessage, code: statusCode));
      }
      
      return Left(ServerFailure(errorMessage, code: statusCode));
    } catch (e) {
      return Left(UnknownFailure('Unknown error: ${e.toString()}'));
    }
  }

  /// Extracts user-friendly error message from DioException
  String _extractErrorMessage(DioException e) {
    try {
      final responseData = e.response?.data;
      if (responseData is Map<String, dynamic>) {
        // Check for validation errors first
        if (responseData.containsKey('errors') && responseData['errors'] is Map<String, dynamic>) {
          final errors = responseData['errors'] as Map<String, dynamic>;
          final errorMessages = <String>[];
          
          // Extract all validation error messages
          errors.forEach((field, messages) {
            if (messages is List) {
              for (final message in messages) {
                if (message is String) {
                  errorMessages.add(message);
                }
              }
            } else if (messages is String) {
              errorMessages.add(messages);
            }
          });
          
          if (errorMessages.isNotEmpty) {
            return errorMessages.join(', ');
          }
        }
        
        // Check for general message
        if (responseData.containsKey('message') && responseData['message'] is String) {
          return responseData['message'] as String;
        }
      }
    } catch (_) {
      // If parsing fails, fall back to default message
    }
    
    // Default error messages based on status code
    final statusCode = e.response?.statusCode;
    switch (statusCode) {
      case 400:
        return 'Bad request. Please check your input.';
      case 401:
        return 'Invalid credentials. Please check your email/phone and password.';
      case 422:
        return 'Validation error. Please check your input fields.';
      case 500:
        return 'Server error. Please try again later.';
      default:
        return 'An error occurred. Please try again.';
    }
  }
}


