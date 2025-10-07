import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/hierarchy.dart';

part 'paths_response_dto.g.dart';

@JsonSerializable()
class PathsResponseDto {
  final bool status;
  final String? message;
  final dynamic errors;
  final List<PathTrackDto>? data;

  const PathsResponseDto({
    required this.status,
    this.message,
    this.errors,
    this.data,
  });

  factory PathsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$PathsResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PathsResponseDtoToJson(this);

  List<PathTrack> toEntities() {
    return data?.map((dto) => dto.toEntity()).toList() ?? [];
  }
}

@JsonSerializable()
class PathTrackDto {
  final int id;
  final String name;

  const PathTrackDto({
    required this.id,
    required this.name,
  });

  factory PathTrackDto.fromJson(Map<String, dynamic> json) =>
      _$PathTrackDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PathTrackDtoToJson(this);

  PathTrack toEntity() {
    return PathTrack(
      id: id,
      name: name,
    );
  }
}
