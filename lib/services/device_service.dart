import 'package:flutter/foundation.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'dart:io' show Platform;

/// Service for managing unique device identification.
/// This ID is used for:
/// - RevenueCat user identification
/// - Backend user tracking
/// - Push notification targeting
/// - Cloud backup association
class DeviceService {
  static const String _deviceIdKey = 'device_unique_id';
  static const String _deviceInfoKey = 'device_info';
  
  static DeviceService? _instance;
  static DeviceService get instance => _instance ??= DeviceService._();
  
  DeviceService._();
  
  String? _cachedDeviceId;
  Map<String, dynamic>? _cachedDeviceInfo;
  
  /// Get the unique device ID.
  /// Creates one if it doesn't exist.
  Future<String> getDeviceId() async {
    if (_cachedDeviceId != null) {
      return _cachedDeviceId!;
    }
    
    final prefs = await SharedPreferences.getInstance();
    String? deviceId = prefs.getString(_deviceIdKey);
    
    if (deviceId == null || deviceId.isEmpty) {
      // Generate new unique ID
      deviceId = await _generateDeviceId();
      await prefs.setString(_deviceIdKey, deviceId);
    }
    
    _cachedDeviceId = deviceId;
    return deviceId;
  }
  
  /// Generate a unique device ID based on platform-specific identifiers.
  Future<String> _generateDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();
    String platformId = '';
    
    try {
      if (kIsWeb) {
        final webInfo = await deviceInfo.webBrowserInfo;
        // Use userAgent and other browser properties as a base for web ID
        platformId = '${webInfo.userAgent}${webInfo.vendor}${webInfo.platform}';
      } else {
        if (Platform.isAndroid) {
          final androidInfo = await deviceInfo.androidInfo;
          platformId = androidInfo.id;
        } else if (Platform.isIOS) {
          final iosInfo = await deviceInfo.iosInfo;
          platformId = iosInfo.identifierForVendor ?? '';
        } else if (Platform.isWindows) {
          final windowsInfo = await deviceInfo.windowsInfo;
          platformId = windowsInfo.deviceId;
        } else if (Platform.isMacOS) {
          final macInfo = await deviceInfo.macOsInfo;
          platformId = macInfo.systemGUID ?? '';
        } else if (Platform.isLinux) {
          final linuxInfo = await deviceInfo.linuxInfo;
          platformId = linuxInfo.machineId ?? '';
        }
      }
    } catch (e) {
      platformId = '';
    }
    
    if (platformId.isEmpty || platformId.length < 8) {
      platformId = const Uuid().v4();
    }
    
    final prefix = _getPlatformPrefix();
    return '${prefix}_$platformId';
  }
  
  String _getPlatformPrefix() {
    if (kIsWeb) return 'WEB';
    if (Platform.isAndroid) return 'AND';
    if (Platform.isIOS) return 'IOS';
    if (Platform.isWindows) return 'WIN';
    if (Platform.isMacOS) return 'MAC';
    if (Platform.isLinux) return 'LNX';
    return 'UNK';
  }
  
  /// Get detailed device information for analytics/debugging.
  Future<Map<String, dynamic>> getDeviceInfo() async {
    if (_cachedDeviceInfo != null) {
      return _cachedDeviceInfo!;
    }
    
    final deviceInfo = DeviceInfoPlugin();
    Map<String, dynamic> info = {};
    
    try {
      if (kIsWeb) {
        final webInfo = await deviceInfo.webBrowserInfo;
        info = {
          'platform': 'web',
          'browser': webInfo.browserName.name,
          'appCodeName': webInfo.appCodeName,
          'appName': webInfo.appName,
          'appVersion': webInfo.appVersion,
          'language': webInfo.language,
          'platform': webInfo.platform,
          'userAgent': webInfo.userAgent,
        };
      } else if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        info = {
          'platform': 'android',
          'brand': androidInfo.brand,
          'model': androidInfo.model,
          'androidVersion': androidInfo.version.release,
          'sdkInt': androidInfo.version.sdkInt,
          'manufacturer': androidInfo.manufacturer,
          'isPhysicalDevice': androidInfo.isPhysicalDevice,
        };
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        info = {
          'platform': 'ios',
          'name': iosInfo.name,
          'model': iosInfo.model,
          'systemVersion': iosInfo.systemVersion,
          'isPhysicalDevice': iosInfo.isPhysicalDevice,
        };
      } else if (Platform.isWindows) {
        final windowsInfo = await deviceInfo.windowsInfo;
        info = {
          'platform': 'windows',
          'computerName': windowsInfo.computerName,
          'productName': windowsInfo.productName,
          'buildNumber': windowsInfo.buildNumber,
        };
      } else if (Platform.isMacOS) {
        final macInfo = await deviceInfo.macOsInfo;
        info = {
          'platform': 'macos',
          'computerName': macInfo.computerName,
          'model': macInfo.model,
          'osRelease': macInfo.osRelease,
        };
      }
    } catch (e) {
      info = {
        'platform': 'unknown',
        'error': e.toString(),
      };
    }
    
    _cachedDeviceInfo = info;
    return info;
  }
  
  /// Get a short device description for display.
  Future<String> getDeviceDescription() async {
    final info = await getDeviceInfo();
    final platform = info['platform'] ?? 'unknown';
    
    if (kIsWeb) {
      return 'Web Browser (${info['browser']})';
    } else if (platform == 'android') {
      return '${info['brand']} ${info['model']}';
    } else if (platform == 'ios') {
      return '${info['name']} (${info['model']})';
    } else if (platform == 'windows') {
      return info['computerName'] ?? 'Windows Device';
    } else if (platform == 'macos') {
      return info['computerName'] ?? 'Mac Device';
    }
    
    return 'Unknown Device';
  }
  
  /// Clear cached data (useful for testing).
  void clearCache() {
    _cachedDeviceId = null;
    _cachedDeviceInfo = null;
  }
  
  /// Reset device ID (creates a new one on next call).
  /// Use with caution - this will create a new user identity.
  Future<void> resetDeviceId() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_deviceIdKey);
    _cachedDeviceId = null;
  }
}
