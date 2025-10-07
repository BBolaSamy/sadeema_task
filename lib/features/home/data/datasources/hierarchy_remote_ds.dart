import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/endpoints.dart';
import '../dto/systems_response_dto.dart';
import '../dto/classrooms_response_dto.dart';
import '../dto/terms_response_dto.dart';
import '../dto/paths_response_dto.dart';

abstract class HierarchyRemoteDataSource {
  Future<SystemsResponseDto> getSystems();
  Future<Response> getStages(int systemId);
  Future<ClassroomsResponseDto> getClassrooms(int stageId);
  Future<TermsResponseDto> getTerms(int classroomId);
  Future<PathsResponseDto> getPaths(int classroomId);
}

@LazySingleton(as: HierarchyRemoteDataSource)
class HierarchyRemoteDataSourceImpl implements HierarchyRemoteDataSource {
  final Dio _dio;
  HierarchyRemoteDataSourceImpl(this._dio);

  @override
  Future<SystemsResponseDto> getSystems() async {
    final response = await _dio.post(Endpoints.systems);
    return SystemsResponseDto.fromJson(response.data);
  }

  @override
  Future<Response> getStages(int systemId) => _dio.post(Endpoints.stages, data: {'system_id': systemId});

  @override
  Future<ClassroomsResponseDto> getClassrooms(int stageId) async {
    final response = await _dio.post(Endpoints.classrooms, data: {'stage_id': stageId});
    return ClassroomsResponseDto.fromJson(response.data);
  }

  @override
  Future<TermsResponseDto> getTerms(int classroomId) async {
    final response = await _dio.post(Endpoints.terms, data: {'classroom_id': classroomId});
    return TermsResponseDto.fromJson(response.data);
  }

  @override
  Future<PathsResponseDto> getPaths(int classroomId) async {
    final response = await _dio.post(Endpoints.paths, data: {'classroom_id': classroomId});
    return PathsResponseDto.fromJson(response.data);
  }
}


