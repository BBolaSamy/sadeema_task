import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../entities/hierarchy.dart';

abstract class HierarchyRepository {
  Future<Either<Failure, List<System>>> getSystems();
  Future<Either<Failure, List<Stage>>> getStages(int systemId);
  Future<Either<Failure, List<Classroom>>> getClassrooms(int stageId);
  Future<Either<Failure, List<Term>>> getTerms(int classroomId);
  Future<Either<Failure, List<PathTrack>>> getPaths(int classroomId);
}


