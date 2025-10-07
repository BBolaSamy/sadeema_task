import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/endpoints.dart';

abstract class SubjectsRemoteDataSource {
  Future<Response> getSubjects({required int childId, required int termId, required int pathId});
}

@LazySingleton(as: SubjectsRemoteDataSource)
class SubjectsRemoteDataSourceImpl implements SubjectsRemoteDataSource {
  final Dio _dio;
  SubjectsRemoteDataSourceImpl(this._dio);

  @override
  Future<Response> getSubjects({required int childId, required int termId, required int pathId}) {
    return _dio.post(Endpoints.subjects, data: {
      'child_id': childId,
      'term_id': termId,
      'path_id': pathId,
    });
  }
}


