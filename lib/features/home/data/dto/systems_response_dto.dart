import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/hierarchy.dart';

part 'systems_response_dto.g.dart';

@JsonSerializable()
class SystemsResponseDto {
  final bool status;
  final String? message;
  final dynamic errors;
  final List<SystemDto>? data;

  const SystemsResponseDto({
    required this.status,
    this.message,
    this.errors,
    this.data,
  });

  factory SystemsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SystemsResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SystemsResponseDtoToJson(this);

  List<System> toEntities() {
    if (data == null) return [];
    return data!.map((systemDto) => systemDto.toEntity()).toList();
  }
}

@JsonSerializable()
class SystemDto {
  final int id;
  final String name;
  final String? img;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  final List<StageDto>? stages;

  const SystemDto({
    required this.id,
    required this.name,
    this.img,
    required this.createdAt,
    required this.updatedAt,
    this.stages,
  });

  factory SystemDto.fromJson(Map<String, dynamic> json) =>
      _$SystemDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SystemDtoToJson(this);

  System toEntity() {
    return System(
      id: id,
      name: name,
      stages: stages?.map((stage) => stage.toEntity()).toList() ?? [],
    );
  }
}

@JsonSerializable()
class StageDto {
  final int id;
  final String name;
  final String? img;
  @JsonKey(name: 'end_year')
  final String? endYear;
  @JsonKey(name: 'system_id')
  final int systemId;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;

  const StageDto({
    required this.id,
    required this.name,
    this.img,
    this.endYear,
    required this.systemId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory StageDto.fromJson(Map<String, dynamic> json) =>
      _$StageDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StageDtoToJson(this);

  Stage toEntity() {
    return Stage(
      id: id,
      name: name,
      endYear: endYear,
      systemId: systemId,
    );
  }
}
