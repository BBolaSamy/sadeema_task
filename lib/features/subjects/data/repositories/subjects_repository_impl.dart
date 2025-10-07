import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../../domain/entities/subject.dart';
import '../../domain/repositories/subjects_repository.dart';
import '../datasources/subjects_remote_ds.dart';

@LazySingleton(as: SubjectsRepository)
class SubjectsRepositoryImpl implements SubjectsRepository {
  final SubjectsRemoteDataSource _remote;
  SubjectsRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, List<Subject>>> getSubjects({required int childId, required int termId, required int pathId}) async {
    try {
      final res = await _remote.getSubjects(childId: childId, termId: termId, pathId: pathId);
      final list = (res.data as List).map((e) {
        final map = e as Map<String, dynamic>;
        final id = map['id'] as int;
        final name = map['name'] as String? ?? '';
        final description = map['description'] as String?;
        final image = map['image'] as String? ?? map['image_url'] as String?;
        final progress = (map['progress'] is num) ? (map['progress'] as num).toDouble() : null;
        final difficulty = map['difficulty']?.toString();
        final custom = Map<String, dynamic>.from(map);
        custom.removeWhere((key, value) => ['id', 'name', 'description', 'image', 'image_url', 'progress', 'difficulty'].contains(key));
        return Subject(
          id: id,
          name: name,
          description: description,
          imageUrl: image,
          progress: progress,
          difficulty: difficulty,
          customFields: custom,
        );
      }).toList();
      return Right(list);
    } on DioException {
      return const Left(NetworkFailure('Network error'));
    } catch (_) {
      return const Left(UnknownFailure('Unknown error'));
    }
  }
}


