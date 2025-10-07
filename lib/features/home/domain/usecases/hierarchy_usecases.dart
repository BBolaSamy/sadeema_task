import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../entities/hierarchy.dart';
import '../repositories/hierarchy_repository.dart';

@injectable
class GetSystems {
  final HierarchyRepository repo;
  GetSystems(this.repo);
  Future<Either<Failure, List<System>>> call() => repo.getSystems();
}

@injectable
class GetStages {
  final HierarchyRepository repo;
  GetStages(this.repo);
  Future<Either<Failure, List<Stage>>> call(int systemId) => repo.getStages(systemId);
}

@injectable
class GetClassrooms {
  final HierarchyRepository repo;
  GetClassrooms(this.repo);
  Future<Either<Failure, List<Classroom>>> call(int stageId) => repo.getClassrooms(stageId);
}

@injectable
class GetTerms {
  final HierarchyRepository repo;
  GetTerms(this.repo);
  Future<Either<Failure, List<Term>>> call(int classroomId) => repo.getTerms(classroomId);
}

@injectable
class GetPaths {
  final HierarchyRepository repo;
  GetPaths(this.repo);
  Future<Either<Failure, List<PathTrack>>> call(int classroomId) => repo.getPaths(classroomId);
}


