import 'package:equatable/equatable.dart';

class System extends Equatable {
  final int id;
  final String name;
  final List<Stage> stages;
  const System({required this.id, required this.name, required this.stages});
  @override
  List<Object?> get props => [id, name, stages];
}

class Stage extends Equatable {
  final int id;
  final String name;
  final String? endYear;
  final int systemId;
  const Stage({required this.id, required this.name, this.endYear, required this.systemId});
  @override
  List<Object?> get props => [id, name, endYear, systemId];
}

class Classroom extends Equatable {
  final int id;
  final String name;
  final String? img;
  final dynamic discount; // Can be null or a number
  final int systemId;
  final int stageId;
  final List<dynamic> paths; // Can be empty array or contain path objects
  final String? createdAt;
  final String? updatedAt;

  const Classroom({
    required this.id,
    required this.name,
    this.img,
    this.discount,
    required this.systemId,
    required this.stageId,
    required this.paths,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        img,
        discount,
        systemId,
        stageId,
        paths,
        createdAt,
        updatedAt,
      ];
}

class Term extends Equatable {
  final int id;
  final String name;
  final int price;
  final String? img;
  final int termNum;
  final int systemId;
  final int stageId;
  final int classroomId;
  final String? createdAt;
  final String? updatedAt;
  final int pathsCount;

  const Term({
    required this.id,
    required this.name,
    required this.price,
    this.img,
    required this.termNum,
    required this.systemId,
    required this.stageId,
    required this.classroomId,
    this.createdAt,
    this.updatedAt,
    required this.pathsCount,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        price,
        img,
        termNum,
        systemId,
        stageId,
        classroomId,
        createdAt,
        updatedAt,
        pathsCount,
      ];
}

class PathTrack extends Equatable {
  final int id;
  final String name;
  const PathTrack({required this.id, required this.name});
  @override
  List<Object?> get props => [id, name];
}


