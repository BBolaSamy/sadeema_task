import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/endpoints.dart';

abstract class LessonsRemoteDataSource {
  Future<Response> getLessons(int subjectId);
}

@LazySingleton(as: LessonsRemoteDataSource)
class LessonsRemoteDataSourceImpl implements LessonsRemoteDataSource {
  final Dio _dio;
  LessonsRemoteDataSourceImpl(this._dio);

  @override
  Future<Response> getLessons(int subjectId) => _dio.post(Endpoints.lessons, data: {'subject_id': subjectId});
}


