import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

class DeviceService {
  final _deviceInfo = DeviceInfoPlugin();

  Future<Map<String, String>> getDeviceInfo() async {
    if (Platform.isAndroid) {
      final info = await _deviceInfo.androidInfo;
      return {
        'platform': 'Android',
        'brand': info.brand,
        'model': info.model,
        'osVersion': info.version.release,
        'deviceId': info.id ?? '',
      };
    }

    if (Platform.isIOS) {
      final info = await _deviceInfo.iosInfo;
      return {
        'platform': 'iOS',
        'brand': 'Apple',
        'model': info.utsname.machine ?? '',
        'osVersion': info.systemVersion ?? '',
        'deviceId': info.identifierForVendor ?? '',
      };
    }

    return {};
  }
}
