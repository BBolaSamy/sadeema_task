// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paths_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PathsResponseDto _$PathsResponseDtoFromJson(Map<String, dynamic> json) =>
    PathsResponseDto(
      status: json['status'] as bool,
      message: json['message'] as String?,
      errors: json['errors'],
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => PathTrackDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PathsResponseDtoToJson(PathsResponseDto instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'errors': instance.errors,
      'data': instance.data,
    };

PathTrackDto _$PathTrackDtoFromJson(Map<String, dynamic> json) =>
    PathTrackDto(id: (json['id'] as num).toInt(), name: json['name'] as String);

Map<String, dynamic> _$PathTrackDtoToJson(PathTrackDto instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};
