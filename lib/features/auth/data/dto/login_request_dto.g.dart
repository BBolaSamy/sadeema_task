// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginRequestDto _$LoginRequestDtoFromJson(Map<String, dynamic> json) =>
    LoginRequestDto(
      emailOrPhone: json['email_or_phone'] as String,
      password: json['password'] as String,
      type: json['type'] as String,
      notiId: json['noti_id'] as String,
      mobileId: json['mobile_id'] as String,
      mobileType: json['mobile_type'] as String,
    );

Map<String, dynamic> _$LoginRequestDtoToJson(LoginRequestDto instance) =>
    <String, dynamic>{
      'email_or_phone': instance.emailOrPhone,
      'password': instance.password,
      'type': instance.type,
      'noti_id': instance.notiId,
      'mobile_id': instance.mobileId,
      'mobile_type': instance.mobileType,
    };
