// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'systems_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SystemsResponseDto _$SystemsResponseDtoFromJson(Map<String, dynamic> json) =>
    SystemsResponseDto(
      status: json['status'] as bool,
      message: json['message'] as String?,
      errors: json['errors'],
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SystemDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SystemsResponseDtoToJson(SystemsResponseDto instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'errors': instance.errors,
      'data': instance.data,
    };

SystemDto _$SystemDtoFromJson(Map<String, dynamic> json) => SystemDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  img: json['img'] as String?,
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
  stages: (json['stages'] as List<dynamic>?)
      ?.map((e) => StageDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SystemDtoToJson(SystemDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'img': instance.img,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'stages': instance.stages,
};

StageDto _$StageDtoFromJson(Map<String, dynamic> json) => StageDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  img: json['img'] as String?,
  endYear: json['end_year'] as String?,
  systemId: (json['system_id'] as num).toInt(),
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
);

Map<String, dynamic> _$StageDtoToJson(StageDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'img': instance.img,
  'end_year': instance.endYear,
  'system_id': instance.systemId,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};
