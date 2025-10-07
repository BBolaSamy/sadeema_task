import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/user.dart';

part 'login_response_dto.g.dart';

@JsonSerializable()
class LoginResponseDto {
  final bool status;
  final String? message;
  final Map<String, dynamic>? errors;
  final LoginDataDto? data;

  const LoginResponseDto({
    required this.status,
    this.message,
    this.errors,
    this.data,
  });

  factory LoginResponseDto.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseDtoToJson(this);

  User toEntity() {
    if (data == null) {
      throw Exception('Login data is null');
    }
    return data!.toEntity();
  }
}

@JsonSerializable()
class LoginDataDto {
  final String token;
  @JsonKey(name: 'login_data')
  final LoginUserDataDto loginData;

  const LoginDataDto({
    required this.token,
    required this.loginData,
  });

  factory LoginDataDto.fromJson(Map<String, dynamic> json) =>
      _$LoginDataDtoFromJson(json);

  Map<String, dynamic> toJson() => _$LoginDataDtoToJson(this);

  User toEntity() {
    return User(
      id: loginData.id,
      name: loginData.name,
      token: token,
      email: loginData.email,
      phone: loginData.phone,
      type: loginData.type,
      systemId: loginData.systemId,
      stageId: loginData.stageId,
      classroomId: loginData.classroomId,
      termId: loginData.termId,
      pathId: loginData.pathId,
    );
  }
}

@JsonSerializable()
class LoginUserDataDto {
  final int id;
  final String name;
  final String? email;
  @JsonKey(name: 'is_vip')
  final bool isVip;
  final int references;
  final int points;
  @JsonKey(name: 'attendance_weeks')
  final int attendanceWeeks;
  final String phone;
  @JsonKey(name: 'phone_verified')
  final int phoneVerified;
  @JsonKey(name: 'country_code')
  final String? countryCode;
  @JsonKey(name: 'fake_number')
  final int fakeNumber;
  final String type;
  final String gendar;
  @JsonKey(name: 'mobile_id')
  final String mobileId;
  @JsonKey(name: 'mobile_type')
  final String mobileType;
  final String? img;
  @JsonKey(name: 'social_id')
  final String? socialId;
  final String username;
  final String lock;
  @JsonKey(name: 'lock_message')
  final String? lockMessage;
  @JsonKey(name: 'system_id')
  final int systemId;
  @JsonKey(name: 'stage_id')
  final int stageId;
  @JsonKey(name: 'classroom_id')
  final int classroomId;
  @JsonKey(name: 'term_id')
  final int termId;
  @JsonKey(name: 'path_id')
  final int? pathId;
  @JsonKey(name: 'institution_id')
  final int? institutionId;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  final SystemDto system;
  final StageDto stage;
  final ClassroomDto classroom;
  final TermDto term;

  const LoginUserDataDto({
    required this.id,
    required this.name,
    this.email,
    required this.isVip,
    required this.references,
    required this.points,
    required this.attendanceWeeks,
    required this.phone,
    required this.phoneVerified,
    this.countryCode,
    required this.fakeNumber,
    required this.type,
    required this.gendar,
    required this.mobileId,
    required this.mobileType,
    this.img,
    this.socialId,
    required this.username,
    required this.lock,
    this.lockMessage,
    required this.systemId,
    required this.stageId,
    required this.classroomId,
    required this.termId,
    this.pathId,
    this.institutionId,
    required this.createdAt,
    required this.updatedAt,
    required this.system,
    required this.stage,
    required this.classroom,
    required this.term,
  });

  factory LoginUserDataDto.fromJson(Map<String, dynamic> json) =>
      _$LoginUserDataDtoFromJson(json);

  Map<String, dynamic> toJson() => _$LoginUserDataDtoToJson(this);
}

@JsonSerializable()
class SystemDto {
  final int id;
  final String name;

  const SystemDto({
    required this.id,
    required this.name,
  });

  factory SystemDto.fromJson(Map<String, dynamic> json) =>
      _$SystemDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SystemDtoToJson(this);
}

@JsonSerializable()
class StageDto {
  final int id;
  final String name;

  const StageDto({
    required this.id,
    required this.name,
  });

  factory StageDto.fromJson(Map<String, dynamic> json) =>
      _$StageDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StageDtoToJson(this);
}

@JsonSerializable()
class ClassroomDto {
  final int id;
  final String name;

  const ClassroomDto({
    required this.id,
    required this.name,
  });

  factory ClassroomDto.fromJson(Map<String, dynamic> json) =>
      _$ClassroomDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ClassroomDtoToJson(this);
}

@JsonSerializable()
class TermDto {
  final int id;
  final String name;

  const TermDto({
    required this.id,
    required this.name,
  });

  factory TermDto.fromJson(Map<String, dynamic> json) =>
      _$TermDtoFromJson(json);

  Map<String, dynamic> toJson() => _$TermDtoToJson(this);
}
