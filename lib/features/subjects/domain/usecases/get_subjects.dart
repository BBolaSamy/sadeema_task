import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../entities/subject.dart';
import '../repositories/subjects_repository.dart';

@injectable
class GetSubjects {
  final SubjectsRepository repo;
  GetSubjects(this.repo);

  Future<Either<Failure, List<Subject>>> call({
    required int childId,
    required int termId,
    required int pathId,
  }) => repo.getSubjects(childId: childId, termId: termId, pathId: pathId);
}


