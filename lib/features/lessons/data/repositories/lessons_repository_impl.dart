import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../../domain/entities/lesson.dart';
import '../../domain/repositories/lessons_repository.dart';
import '../datasources/lessons_remote_ds.dart';

@LazySingleton(as: LessonsRepository)
class LessonsRepositoryImpl implements LessonsRepository {
  final LessonsRemoteDataSource _remote;
  LessonsRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, List<Lesson>>> getLessons(int subjectId) async {
    try {
      final res = await _remote.getLessons(subjectId);
      final list = (res.data as List)
          .map((e) => Lesson(
                id: e['id'] as int,
                title: (e['title'] ?? e['name'] ?? '').toString(),
                description: e['description'] as String?,
                progress: (e['progress'] is num) ? (e['progress'] as num).toDouble() : null,
              ))
          .toList();
      return Right(list);
    } on DioException {
      return const Left(NetworkFailure('Network error'));
    } catch (_) {
      return const Left(UnknownFailure('Unknown error'));
    }
  }
}


