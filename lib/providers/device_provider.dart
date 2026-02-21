import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/device_service.dart';

/// Provider for device ID - async because it may need to generate on first call
final deviceIdProvider = FutureProvider<String>((ref) async {
  return await DeviceService.instance.getDeviceId();
});

/// Provider for device info
final deviceInfoProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  return await DeviceService.instance.getDeviceInfo();
});

/// Provider for device description (short readable string)
final deviceDescriptionProvider = FutureProvider<String>((ref) async {
  return await DeviceService.instance.getDeviceDescription();
});
