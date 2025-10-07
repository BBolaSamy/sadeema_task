import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int id;
  final String name;
  final String token;
  final String? email;
  final String phone;
  final String type;
  final int systemId;
  final int stageId;
  final int classroomId;
  final int termId;
  final int? pathId;

  const User({
    required this.id,
    required this.name,
    required this.token,
    this.email,
    required this.phone,
    required this.type,
    required this.systemId,
    required this.stageId,
    required this.classroomId,
    required this.termId,
    this.pathId,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        token,
        email,
        phone,
        type,
        systemId,
        stageId,
        classroomId,
        termId,
        pathId,
      ];
}


