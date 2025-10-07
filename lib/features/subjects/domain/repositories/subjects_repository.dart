import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../entities/subject.dart';

abstract class SubjectsRepository {
  Future<Either<Failure, List<Subject>>> getSubjects({
    required int childId,
    required int termId,
    required int pathId,
  });
}


