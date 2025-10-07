import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/endpoints.dart';
import '../dto/login_request_dto.dart';
import '../dto/login_response_dto.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseDto> login(LoginRequestDto body);
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;
  AuthRemoteDataSourceImpl(this._dio);

  @override
  Future<LoginResponseDto> login(LoginRequestDto body) async {
    final response = await _dio.post(Endpoints.login, data: body.toJson());
    return LoginResponseDto.fromJson(response.data);
  }
}


