// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponseDto _$LoginResponseDtoFromJson(Map<String, dynamic> json) =>
    LoginResponseDto(
      status: json['status'] as bool,
      message: json['message'] as String?,
      errors: json['errors'] as Map<String, dynamic>?,
      data: json['data'] == null
          ? null
          : LoginDataDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginResponseDtoToJson(LoginResponseDto instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'errors': instance.errors,
      'data': instance.data,
    };

LoginDataDto _$LoginDataDtoFromJson(Map<String, dynamic> json) => LoginDataDto(
  token: json['token'] as String,
  loginData: LoginUserDataDto.fromJson(
    json['login_data'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$LoginDataDtoToJson(LoginDataDto instance) =>
    <String, dynamic>{
      'token': instance.token,
      'login_data': instance.loginData,
    };

LoginUserDataDto _$LoginUserDataDtoFromJson(Map<String, dynamic> json) =>
    LoginUserDataDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      email: json['email'] as String?,
      isVip: json['is_vip'] as bool,
      references: (json['references'] as num).toInt(),
      points: (json['points'] as num).toInt(),
      attendanceWeeks: (json['attendance_weeks'] as num).toInt(),
      phone: json['phone'] as String,
      phoneVerified: (json['phone_verified'] as num).toInt(),
      countryCode: json['country_code'] as String?,
      fakeNumber: (json['fake_number'] as num).toInt(),
      type: json['type'] as String,
      gendar: json['gendar'] as String,
      mobileId: json['mobile_id'] as String,
      mobileType: json['mobile_type'] as String,
      img: json['img'] as String?,
      socialId: json['social_id'] as String?,
      username: json['username'] as String,
      lock: json['lock'] as String,
      lockMessage: json['lock_message'] as String?,
      systemId: (json['system_id'] as num).toInt(),
      stageId: (json['stage_id'] as num).toInt(),
      classroomId: (json['classroom_id'] as num).toInt(),
      termId: (json['term_id'] as num).toInt(),
      pathId: (json['path_id'] as num?)?.toInt(),
      institutionId: (json['institution_id'] as num?)?.toInt(),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      system: SystemDto.fromJson(json['system'] as Map<String, dynamic>),
      stage: StageDto.fromJson(json['stage'] as Map<String, dynamic>),
      classroom: ClassroomDto.fromJson(
        json['classroom'] as Map<String, dynamic>,
      ),
      term: TermDto.fromJson(json['term'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginUserDataDtoToJson(LoginUserDataDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'is_vip': instance.isVip,
      'references': instance.references,
      'points': instance.points,
      'attendance_weeks': instance.attendanceWeeks,
      'phone': instance.phone,
      'phone_verified': instance.phoneVerified,
      'country_code': instance.countryCode,
      'fake_number': instance.fakeNumber,
      'type': instance.type,
      'gendar': instance.gendar,
      'mobile_id': instance.mobileId,
      'mobile_type': instance.mobileType,
      'img': instance.img,
      'social_id': instance.socialId,
      'username': instance.username,
      'lock': instance.lock,
      'lock_message': instance.lockMessage,
      'system_id': instance.systemId,
      'stage_id': instance.stageId,
      'classroom_id': instance.classroomId,
      'term_id': instance.termId,
      'path_id': instance.pathId,
      'institution_id': instance.institutionId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'system': instance.system,
      'stage': instance.stage,
      'classroom': instance.classroom,
      'term': instance.term,
    };

SystemDto _$SystemDtoFromJson(Map<String, dynamic> json) =>
    SystemDto(id: (json['id'] as num).toInt(), name: json['name'] as String);

Map<String, dynamic> _$SystemDtoToJson(SystemDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

StageDto _$StageDtoFromJson(Map<String, dynamic> json) =>
    StageDto(id: (json['id'] as num).toInt(), name: json['name'] as String);

Map<String, dynamic> _$StageDtoToJson(StageDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

ClassroomDto _$ClassroomDtoFromJson(Map<String, dynamic> json) =>
    ClassroomDto(id: (json['id'] as num).toInt(), name: json['name'] as String);

Map<String, dynamic> _$ClassroomDtoToJson(ClassroomDto instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

TermDto _$TermDtoFromJson(Map<String, dynamic> json) =>
    TermDto(id: (json['id'] as num).toInt(), name: json['name'] as String);

Map<String, dynamic> _$TermDtoToJson(TermDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};
