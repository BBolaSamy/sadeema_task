import 'package:flutter_test/flutter_test.dart';

import 'package:sadeema_task/features/auth/data/dto/login_request_dto.dart';

void main() {
  group('LoginRequestDto', () {
    test('creates instance with all required fields', () {
      final dto = LoginRequestDto(
        emailOrPhone: '01029535630',
        password: '123456',
        type: 'child',
        notiId: 'noti_123',
        mobileId: 'mobile_123',
        mobileType: 'apk',
      );

      expect(dto.emailOrPhone, '01029535630');
      expect(dto.password, '123456');
      expect(dto.type, 'child');
      expect(dto.notiId, 'noti_123');
      expect(dto.mobileId, 'mobile_123');
      expect(dto.mobileType, 'apk');
    });

    test('toJson returns correct JSON structure', () {
      final dto = LoginRequestDto(
        emailOrPhone: '01029535630',
        password: '123456',
        type: 'child',
        notiId: 'noti_123',
        mobileId: 'mobile_123',
        mobileType: 'apk',
      );

      final json = dto.toJson();

      expect(json['email_or_phone'], '01029535630');
      expect(json['password'], '123456');
      expect(json['type'], 'child');
      expect(json['noti_id'], 'noti_123');
      expect(json['mobile_id'], 'mobile_123');
      expect(json['mobile_type'], 'apk');
    });

    test('fromJson creates instance from JSON', () {
      final json = {
        'email_or_phone': '01029535630',
        'password': '123456',
        'type': 'child',
        'noti_id': 'noti_123',
        'mobile_id': 'mobile_123',
        'mobile_type': 'apk',
      };

      final dto = LoginRequestDto.fromJson(json);

      expect(dto.emailOrPhone, '01029535630');
      expect(dto.password, '123456');
      expect(dto.type, 'child');
      expect(dto.notiId, 'noti_123');
      expect(dto.mobileId, 'mobile_123');
      expect(dto.mobileType, 'apk');
    });
  });
}
