import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../../domain/entities/hierarchy.dart';
import '../../domain/repositories/hierarchy_repository.dart';
import '../datasources/hierarchy_remote_ds.dart';

@LazySingleton(as: HierarchyRepository)
class HierarchyRepositoryImpl implements HierarchyRepository {
  final HierarchyRemoteDataSource _remote;
  HierarchyRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, List<System>>> getSystems() async {
    try {
      final response = await _remote.getSystems();
      
      // Check if the API response was successful
      if (!response.status) {
        final errorMessage = response.message ?? 'Failed to load systems';
        return Left(ServerFailure(errorMessage));
      }
      
      // Convert DTOs to entities
      final systems = response.toEntities();
      return Right(systems);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError || e.type == DioExceptionType.connectionTimeout) {
        return const Left(NetworkFailure('Network error'));
      }
      return Left(ServerFailure('Server error', code: e.response?.statusCode));
    } catch (e) {
      return Left(UnknownFailure('Unknown error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Stage>>> getStages(int systemId) async {
    try {
      final res = await _remote.getStages(systemId);
      final list = (res.data as List).map((e) => Stage(
        id: e['id'] as int, 
        name: e['name'] as String,
        endYear: e['end_year'] as String?,
        systemId: systemId,
      )).toList();
      return Right(list);
    } on DioException {
      return const Left(NetworkFailure('Network error'));
    } catch (_) {
      return const Left(UnknownFailure('Unknown error'));
    }
  }

  @override
  Future<Either<Failure, List<Classroom>>> getClassrooms(int stageId) async {
    try {
      final response = await _remote.getClassrooms(stageId);
      
      // Check if the API response was successful
      if (!response.status) {
        final errorMessage = response.message ?? 'Failed to load classrooms';
        return Left(ServerFailure(errorMessage));
      }
      
      // Convert DTOs to entities
      final classrooms = response.toEntities();
      return Right(classrooms);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError || e.type == DioExceptionType.connectionTimeout) {
        return const Left(NetworkFailure('Network error'));
      }
      return Left(ServerFailure('Server error', code: e.response?.statusCode));
    } catch (e) {
      return Left(UnknownFailure('Unknown error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<PathTrack>>> getPaths(int classroomId) async {
    try {
      final response = await _remote.getPaths(classroomId);
      
      // Check if the API response was successful
      if (!response.status) {
        final errorMessage = response.message ?? 'Failed to load paths';
        return Left(ServerFailure(errorMessage));
      }
      
      // Convert DTOs to entities
      final paths = response.toEntities();
      return Right(paths);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError || e.type == DioExceptionType.connectionTimeout) {
        return const Left(NetworkFailure('Network error'));
      }
      return Left(ServerFailure('Server error', code: e.response?.statusCode));
    } catch (e) {
      return Left(UnknownFailure('Unknown error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Term>>> getTerms(int classroomId) async {
    try {
      final response = await _remote.getTerms(classroomId);
      
      // Check if the API response was successful
      if (!response.status) {
        final errorMessage = response.message ?? 'Failed to load terms';
        return Left(ServerFailure(errorMessage));
      }
      
      // Convert DTOs to entities
      final terms = response.toEntities();
      return Right(terms);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError || e.type == DioExceptionType.connectionTimeout) {
        return const Left(NetworkFailure('Network error'));
      }
      return Left(ServerFailure('Server error', code: e.response?.statusCode));
    } catch (e) {
      return Left(UnknownFailure('Unknown error: ${e.toString()}'));
    }
  }
}


