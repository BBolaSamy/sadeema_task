import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../entities/lesson.dart';

abstract class LessonsRepository {
  Future<Either<Failure, List<Lesson>>> getLessons(int subjectId);
}


