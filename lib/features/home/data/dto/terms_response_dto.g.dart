// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terms_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TermsResponseDto _$TermsResponseDtoFromJson(Map<String, dynamic> json) =>
    TermsResponseDto(
      status: json['status'] as bool,
      message: json['message'] as String?,
      errors: json['errors'],
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => TermDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TermsResponseDtoToJson(TermsResponseDto instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'errors': instance.errors,
      'data': instance.data,
    };

TermDto _$TermDtoFromJson(Map<String, dynamic> json) => TermDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  price: (json['price'] as num).toInt(),
  img: json['img'] as String?,
  termNum: (json['term_num'] as num).toInt(),
  systemId: (json['system_id'] as num).toInt(),
  stageId: (json['stage_id'] as num).toInt(),
  classroomId: (json['classroom_id'] as num).toInt(),
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  pathsCount: (json['paths_count'] as num).toInt(),
);

Map<String, dynamic> _$TermDtoToJson(TermDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': instance.price,
  'img': instance.img,
  'term_num': instance.termNum,
  'system_id': instance.systemId,
  'stage_id': instance.stageId,
  'classroom_id': instance.classroomId,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'paths_count': instance.pathsCount,
};
