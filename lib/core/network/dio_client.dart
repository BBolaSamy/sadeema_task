import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:retry/retry.dart';

import '../constants/endpoints.dart';
import '../services/token_storage_service.dart';

@lazySingleton
class DioClient {
  final Dio _dio;
  final TokenStorageService _tokenStorage;

  DioClient(this._dio, this._tokenStorage) {
    _dio
      ..options.baseUrl = Endpoints.baseUrl
      ..options.connectTimeout = const Duration(seconds: 20)
      ..options.receiveTimeout = const Duration(seconds: 20)
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            final token = _tokenStorage.getToken();
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
            return handler.next(options);
          },
        ),
      )
      ..interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: false,
          compact: true,
          maxWidth: 80,
        ),
      )
      ..interceptors.add(_SafeRetryInterceptor(_dio));
  }

  Dio get dio => _dio;
}

class _SafeRetryInterceptor extends Interceptor {
  final Dio _dio;
  _SafeRetryInterceptor(this._dio);
  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    // Only retry safe read-like POSTs (idempotent reads here) if network issue
    final isNetwork = err.type == DioExceptionType.connectionError || err.type == DioExceptionType.connectionTimeout || err.type == DioExceptionType.receiveTimeout;
    final endpoint = err.requestOptions.path;
    final isSafe = [
      Endpoints.systems,
      Endpoints.stages,
      Endpoints.classrooms,
      Endpoints.terms,
      Endpoints.paths,
      Endpoints.subjects,
      Endpoints.lessons,
      Endpoints.lessonQuestions,
    ].contains(endpoint);
    if (isNetwork && isSafe) {
      try {
        final r = RetryOptions(maxAttempts: 3);
        final response = await r.retry<Response<dynamic>>(
          () => _dio.fetch(err.requestOptions),
          retryIf: (e) => e is DioException,
        );
        return handler.resolve(response);
      } catch (_) {}
    }
    return handler.next(err);
  }
}


