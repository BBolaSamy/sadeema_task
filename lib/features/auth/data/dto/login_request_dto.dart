import 'package:json_annotation/json_annotation.dart';

part 'login_request_dto.g.dart';

@JsonSerializable()
class LoginRequestDto {
  @JsonKey(name: 'email_or_phone')
  final String emailOrPhone;
  final String password;
  final String type;
  @JsonKey(name: 'noti_id')
  final String notiId;
  @JsonKey(name: 'mobile_id')
  final String mobileId;
  @JsonKey(name: 'mobile_type')
  final String mobileType;

  LoginRequestDto({
    required this.emailOrPhone,
    required this.password,
    required this.type,
    required this.notiId,
    required this.mobileId,
    required this.mobileType,
  });

  factory LoginRequestDto.fromJson(Map<String, dynamic> json) => _$LoginRequestDtoFromJson(json);
  Map<String, dynamic> toJson() => _$LoginRequestDtoToJson(this);
}


