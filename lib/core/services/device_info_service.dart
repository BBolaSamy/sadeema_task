import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:uuid/uuid.dart';

@injectable
class DeviceInfoService {
  final DeviceInfoPlugin _deviceInfoPlugin;
  final Uuid _uuid;

  DeviceInfoService(this._deviceInfoPlugin, this._uuid);

  Future<DeviceInfo> getDeviceInfo() async {
    final packageInfo = await PackageInfo.fromPlatform();
    
    if (Platform.isAndroid) {
      final androidInfo = await _deviceInfoPlugin.androidInfo;
      return DeviceInfo(
        mobileId: androidInfo.id,
        mobileType: 'apk',
        appVersion: packageInfo.version,
        deviceModel: androidInfo.model,
        osVersion: androidInfo.version.release,
      );
    } else if (Platform.isIOS) {
      final iosInfo = await _deviceInfoPlugin.iosInfo;
      return DeviceInfo(
        mobileId: iosInfo.identifierForVendor ?? _uuid.v4(),
        mobileType: 'ios',
        appVersion: packageInfo.version,
        deviceModel: iosInfo.model,
        osVersion: iosInfo.systemVersion,
      );
    } else {
      // Fallback for other platforms
      return DeviceInfo(
        mobileId: _uuid.v4(),
        mobileType: 'unknown',
        appVersion: packageInfo.version,
        deviceModel: 'Unknown',
        osVersion: 'Unknown',
      );
    }
  }
}

class DeviceInfo {
  final String mobileId;
  final String mobileType;
  final String appVersion;
  final String deviceModel;
  final String osVersion;

  DeviceInfo({
    required this.mobileId,
    required this.mobileType,
    required this.appVersion,
    required this.deviceModel,
    required this.osVersion,
  });
}
