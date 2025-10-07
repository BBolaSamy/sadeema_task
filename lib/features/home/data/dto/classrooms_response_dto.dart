import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/hierarchy.dart';

part 'classrooms_response_dto.g.dart';

@JsonSerializable()
class ClassroomsResponseDto {
  final bool status;
  final String? message;
  final dynamic errors;
  final List<ClassroomDto>? data;

  const ClassroomsResponseDto({
    required this.status,
    this.message,
    this.errors,
    this.data,
  });

  factory ClassroomsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ClassroomsResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ClassroomsResponseDtoToJson(this);

  List<Classroom> toEntities() {
    return data?.map((dto) => dto.toEntity()).toList() ?? [];
  }
}

@JsonSerializable()
class ClassroomDto {
  final int id;
  final String name;
  final String? img;
  final dynamic discount; // Can be null or a number
  @JsonKey(name: 'system_id')
  final int systemId;
  @JsonKey(name: 'stage_id')
  final int stageId;
  final List<dynamic> paths; // Can be empty array or contain path objects
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  const ClassroomDto({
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

  factory ClassroomDto.fromJson(Map<String, dynamic> json) =>
      _$ClassroomDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ClassroomDtoToJson(this);

  Classroom toEntity() {
    return Classroom(
      id: id,
      name: name,
      img: img,
      discount: discount,
      systemId: systemId,
      stageId: stageId,
      paths: paths,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
