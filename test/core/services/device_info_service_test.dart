import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uuid/uuid.dart';

import 'package:sadeema_task/core/services/device_info_service.dart';

class _MockDeviceInfoPlugin extends Mock implements DeviceInfoPlugin {}
class _MockAndroidDeviceInfo extends Mock implements AndroidDeviceInfo {}
class _MockIosDeviceInfo extends Mock implements IosDeviceInfo {}

void main() {
  late _MockDeviceInfoPlugin mockDeviceInfoPlugin;
  late DeviceInfoService deviceInfoService;

  setUp(() {
    mockDeviceInfoPlugin = _MockDeviceInfoPlugin();
    deviceInfoService = DeviceInfoService(mockDeviceInfoPlugin, const Uuid());
  });

  group('DeviceInfoService', () {
    test('returns Android device info for Android platform', () async {
      // Arrange
      final mockAndroidInfo = _MockAndroidDeviceInfo();
      when(() => mockAndroidInfo.id).thenReturn('android_device_id_123');
      when(() => mockAndroidInfo.model).thenReturn('Pixel 6');
      when(() => mockAndroidInfo.version.release).thenReturn('13');
      when(() => mockDeviceInfoPlugin.androidInfo).thenAnswer((_) async => mockAndroidInfo);

      // Act
      final result = await deviceInfoService.getDeviceInfo();

      // Assert
      expect(result.mobileId, 'android_device_id_123');
      expect(result.mobileType, 'apk');
      expect(result.deviceModel, 'Pixel 6');
      expect(result.osVersion, '13');
    });

    test('returns iOS device info for iOS platform', () async {
      // Arrange
      final mockIosInfo = _MockIosDeviceInfo();
      when(() => mockIosInfo.identifierForVendor).thenReturn('ios_device_id_456');
      when(() => mockIosInfo.model).thenReturn('iPhone 14');
      when(() => mockIosInfo.systemVersion).thenReturn('16.0');
      when(() => mockDeviceInfoPlugin.iosInfo).thenAnswer((_) async => mockIosInfo);

      // Act
      final result = await deviceInfoService.getDeviceInfo();

      // Assert
      expect(result.mobileId, 'ios_device_id_456');
      expect(result.mobileType, 'ios');
      expect(result.deviceModel, 'iPhone 14');
      expect(result.osVersion, '16.0');
    });

    test('handles iOS device without identifierForVendor', () async {
      // Arrange
      final mockIosInfo = _MockIosDeviceInfo();
      when(() => mockIosInfo.identifierForVendor).thenReturn(null);
      when(() => mockIosInfo.model).thenReturn('iPhone 14');
      when(() => mockIosInfo.systemVersion).thenReturn('16.0');
      when(() => mockDeviceInfoPlugin.iosInfo).thenAnswer((_) async => mockIosInfo);

      // Act
      final result = await deviceInfoService.getDeviceInfo();

      // Assert
      expect(result.mobileId, isNotEmpty); // Should generate UUID
      expect(result.mobileType, 'ios');
      expect(result.deviceModel, 'iPhone 14');
      expect(result.osVersion, '16.0');
    });
  });
}
