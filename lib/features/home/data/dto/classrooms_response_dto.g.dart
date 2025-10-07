// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'classrooms_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClassroomsResponseDto _$ClassroomsResponseDtoFromJson(
  Map<String, dynamic> json,
) => ClassroomsResponseDto(
  status: json['status'] as bool,
  message: json['message'] as String?,
  errors: json['errors'],
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => ClassroomDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ClassroomsResponseDtoToJson(
  ClassroomsResponseDto instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'errors': instance.errors,
  'data': instance.data,
};

ClassroomDto _$ClassroomDtoFromJson(Map<String, dynamic> json) => ClassroomDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  img: json['img'] as String?,
  discount: json['discount'],
  systemId: (json['system_id'] as num).toInt(),
  stageId: (json['stage_id'] as num).toInt(),
  paths: json['paths'] as List<dynamic>,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$ClassroomDtoToJson(ClassroomDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
      'discount': instance.discount,
      'system_id': instance.systemId,
      'stage_id': instance.stageId,
      'paths': instance.paths,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
