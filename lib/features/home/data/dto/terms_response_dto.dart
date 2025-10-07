import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/hierarchy.dart';

part 'terms_response_dto.g.dart';

@JsonSerializable()
class TermsResponseDto {
  final bool status;
  final String? message;
  final dynamic errors;
  final List<TermDto>? data;

  const TermsResponseDto({
    required this.status,
    this.message,
    this.errors,
    this.data,
  });

  factory TermsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$TermsResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$TermsResponseDtoToJson(this);

  List<Term> toEntities() {
    return data?.map((dto) => dto.toEntity()).toList() ?? [];
  }
}

@JsonSerializable()
class TermDto {
  final int id;
  final String name;
  final int price;
  final String? img;
  @JsonKey(name: 'term_num')
  final int termNum;
  @JsonKey(name: 'system_id')
  final int systemId;
  @JsonKey(name: 'stage_id')
  final int stageId;
  @JsonKey(name: 'classroom_id')
  final int classroomId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'paths_count')
  final int pathsCount;

  const TermDto({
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

  factory TermDto.fromJson(Map<String, dynamic> json) =>
      _$TermDtoFromJson(json);

  Map<String, dynamic> toJson() => _$TermDtoToJson(this);

  Term toEntity() {
    return Term(
      id: id,
      name: name,
      price: price,
      img: img,
      termNum: termNum,
      systemId: systemId,
      stageId: stageId,
      classroomId: classroomId,
      createdAt: createdAt,
      updatedAt: updatedAt,
      pathsCount: pathsCount,
    );
  }
}
