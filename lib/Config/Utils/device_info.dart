import 'dart:io';
import 'dart:math';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:battery_plus/battery_plus.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart'
    show SharedPreferences;

class DeviceInfo {
  static final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();
  static final Battery _battery = Battery();
  static const _uuidKey = 'device_uuid';

  // Tên thiết bị
  static Future<String?> getDeviceName() async {
    if (Platform.isAndroid) {
      final info = await _deviceInfoPlugin.androidInfo;
      return info.model;
    } else if (Platform.isIOS) {
      final info = await _deviceInfoPlugin.iosInfo;
      return info.name;
    }
    return null;
  }

  // ID thiết bị
  static Future<String?> getDeviceId() async {
    if (Platform.isAndroid) {
      final info = await _deviceInfoPlugin.androidInfo;
      return info.id;
    } else if (Platform.isIOS) {
      final info = await _deviceInfoPlugin.iosInfo;
      return info.identifierForVendor;
    }
    return null;
  }

  // Loại máy
  static Future<String?> getDeviceType() async {
    if (Platform.isAndroid) {
      final info = await _deviceInfoPlugin.androidInfo;
      return info.device;
    } else if (Platform.isIOS) {
      final info = await _deviceInfoPlugin.iosInfo;
      return info.utsname.machine;
    }
    return null;
  }

  // Nhà sản xuất
  static Future<String?> getManufacturer() async {
    if (Platform.isAndroid) {
      final info = await _deviceInfoPlugin.androidInfo;
      return info.manufacturer;
    } else if (Platform.isIOS) {
      return 'Apple';
    }
    return null;
  }

  // Phần trăm pin
  static Future<int> getBatteryLevel() async {
    return await _battery.batteryLevel;
  }

  // Phiên bản hệ điều hành
  static Future<String?> getOSVersion() async {
    if (Platform.isAndroid) {
      final info = await _deviceInfoPlugin.androidInfo;
      return 'Android ${info.version.release}';
    } else if (Platform.isIOS) {
      final info = await _deviceInfoPlugin.iosInfo;
      return 'iOS ${info.systemVersion}';
    }
    return null;
  }

  // Trạng thái kết nối WiFi
  static Future<bool> isWifiConnected() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult == ConnectivityResult.wifi;
  }

  // Trạng thái kết nối Bluetooth
  // static Future<bool> isBluetoothEnabled() async {
  //   try {
  //     return await FlutterBluetoothSerial.instance.isEnabled ?? false;
  //   } catch (e) {
  //     return false;
  //   }
  // }

  /// Hàm lấy hoặc tạo UUID duy nhất cho thiết bị (15 ký tự)
  static Future<String> getOrCreateUUID() async {
    final prefs = await SharedPreferences.getInstance();
    String? existingId = prefs.getString(_uuidKey);
    if (existingId != null) {
      return existingId;
    }
    final newId = generateRandomId(length: 15);
    await prefs.setString(_uuidKey, newId);
    return newId;
  }

  /// Hàm tạo chuỗi random (nội bộ)
  static String generateRandomId({int length = 15}) {
    const chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    final rand = Random.secure();
    return List.generate(
      length,
      (_) => chars[rand.nextInt(chars.length)],
    ).join();
  }
}
