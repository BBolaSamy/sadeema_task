import 'package:flutter_test/flutter_test.dart';

import 'package:sadeema_task/features/auth/data/dto/login_request_dto.dart';

void main() {
  group('LoginRequestDto JSON Structure', () {
    test('toJson produces correct API format', () {
      // Arrange
      final dto = LoginRequestDto(
        emailOrPhone: '01029535630',
        password: '123456',
        type: 'child',
        notiId: 'notification_token_123',
        mobileId: 'device_unique_id',
        mobileType: 'apk',
      );

      // Act
      final json = dto.toJson();

      // Assert
      expect(json, {
        'email_or_phone': '01029535630',
        'password': '123456',
        'type': 'child',
        'noti_id': 'notification_token_123',
        'mobile_id': 'device_unique_id',
        'mobile_type': 'apk',
      });
    });

    test('toJson with iOS mobile type', () {
      // Arrange
      final dto = LoginRequestDto(
        emailOrPhone: '01029535630',
        password: '123456',
        type: 'child',
        notiId: 'fcm_token_ios_123',
        mobileId: 'ios_device_id_456',
        mobileType: 'ios',
      );

      // Act
      final json = dto.toJson();

      // Assert
      expect(json, {
        'email_or_phone': '01029535630',
        'password': '123456',
        'type': 'child',
        'noti_id': 'fcm_token_ios_123',
        'mobile_id': 'ios_device_id_456',
        'mobile_type': 'ios',
      });
    });

    test('fromJson creates correct DTO from API response', () {
      // Arrange
      final json = {
        'email_or_phone': '01029535630',
        'password': '123456',
        'type': 'child',
        'noti_id': 'notification_token_123',
        'mobile_id': 'device_unique_id',
        'mobile_type': 'apk',
      };

      // Act
      final dto = LoginRequestDto.fromJson(json);

      // Assert
      expect(dto.emailOrPhone, '01029535630');
      expect(dto.password, '123456');
      expect(dto.type, 'child');
      expect(dto.notiId, 'notification_token_123');
      expect(dto.mobileId, 'device_unique_id');
      expect(dto.mobileType, 'apk');
    });
  });
}
