import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../entities/lesson.dart';
import '../repositories/lessons_repository.dart';

@injectable
class GetLessons {
  final LessonsRepository repo;
  GetLessons(this.repo);
  Future<Either<Failure, List<Lesson>>> call(int subjectId) => repo.getLessons(subjectId);
}


