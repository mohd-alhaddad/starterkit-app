import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

class DeviceService {
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  Future<String> getUniqueDeviceId() async {
    var deviceIdentifier = 'unknown_platform';

    try {
      if (Platform.isAndroid) {
        final androidInfo = await _deviceInfo.androidInfo;

        deviceIdentifier = 'android_${androidInfo.id ?? 'null'}';
      } else if (Platform.isIOS) {
        final iosInfo = await _deviceInfo.iosInfo;

        deviceIdentifier = 'ios_${iosInfo.identifierForVendor ?? 'null'}';
      }
    } catch (e) {
      return 'API_REJECT_ERROR';
    }

    return deviceIdentifier;
  }
}

// مثال الاستخدام:
// final deviceService = DeviceService();
// String myDeviceId = await deviceService.getUniqueDeviceId();
// // سترسل للخادم: "android_9774d56d682e549c" أو "ios_E621E1F8-C36C-495A-93FC-0C247A3E6E0F"
