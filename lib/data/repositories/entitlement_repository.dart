import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:dio/dio.dart';
import '../../services/device_service.dart';
import '../../services/remote_config_service.dart';

class EntitlementRepository {
  static const String premiumEntitlementId = 'Book This Year Pro';
  static const String weeklyProductId = 'weeklypack';
  static const String monthlyProductId = 'monthlypack';
  static const String yearlyProductId = 'yearlypack';  // RevenueCat identifier

  String? _currentUserId;

  /// Get the current RevenueCat user ID (device ID)
  String? get currentUserId => _currentUserId;

  // Initialize RevenueCat with device ID
  Future<void> initialize(String apiKey) async {
    await Purchases.setLogLevel(LogLevel.debug);
    
    // Get device ID for user identification
    final deviceId = await DeviceService.instance.getDeviceId();
    _currentUserId = deviceId;
    
    // Configure with device ID as app user ID
    final config = PurchasesConfiguration(apiKey)..appUserID = deviceId;
    await Purchases.configure(config);
    
    // Ensure we're logged in with the device ID
    await _ensureLoggedIn(deviceId);
  }

  // Ensure user is logged in with correct ID
  Future<void> _ensureLoggedIn(String deviceId) async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      // If current user is anonymous or different, log in with device ID
      if (customerInfo.originalAppUserId != deviceId) {
        await Purchases.logIn(deviceId);
      }
    } catch (e) {
      // If error, try to log in anyway
      try {
        await Purchases.logIn(deviceId);
      } catch (_) {
        // Ignore login errors, will work with anonymous ID
      }
    }
  }

  // Check if user has premium (checks both RevenueCat and backend)
  Future<bool> hasPremium() async {
    // First check RevenueCat
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      if (customerInfo.entitlements.all[premiumEntitlementId]?.isActive ?? false) {
        return true;
      }
    } catch (e) {
      // RevenueCat check failed, continue to backend check
    }
    
    // Then check backend (for admin-granted premium)
    try {
      final backendPremium = await _checkBackendPremium();
      if (backendPremium) {
        return true;
      }
    } catch (e) {
      // Backend check failed
    }
    
    return false;
  }
  
  // Check premium status from backend
  Future<bool> _checkBackendPremium() async {
    try {
      final deviceId = await DeviceService.instance.getDeviceId();
      final baseUrl = RemoteConfigService.instance.config.backendBaseUrl;
      
      final dio = Dio(BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ));
      
      final response = await dio.get(
        '$baseUrl/check-premium.php',
        queryParameters: {'device_id': deviceId},
      );
      
      if (response.statusCode == 200) {
        final data = response.data;
        return data['is_premium'] == true;
      }
    } catch (e) {
      print('Backend premium check failed: $e');
    }
    return false;
  }

  // Get customer info
  Future<CustomerInfo?> getCustomerInfo() async {
    try {
      return await Purchases.getCustomerInfo();
    } catch (e) {
      return null;
    }
  }

  // Get available offerings
  Future<Offerings?> getOfferings() async {
    try {
      return await Purchases.getOfferings();
    } catch (e) {
      return null;
    }
  }

  // Purchase package
  Future<PurchaseResult> purchase(Package package) async {
    try {
      final purchaserInfo = await Purchases.purchasePackage(package);
      final hasPremium = purchaserInfo.entitlements.all[premiumEntitlementId]?.isActive ?? false;
      return PurchaseResult.success(hasPremium);
    } catch (e) {
      if (e.toString().contains('cancelled') || e.toString().contains('cancel')) {
        return PurchaseResult.cancelled();
      }
      return PurchaseResult.error(e.toString());
    }
  }

  // Restore purchases
  Future<RestoreResult> restorePurchases() async {
    try {
      final customerInfo = await Purchases.restorePurchases();
      final hasPremium = customerInfo.entitlements.all[premiumEntitlementId]?.isActive ?? false;
      return RestoreResult(success: true, hasPremium: hasPremium);
    } catch (e) {
      return RestoreResult(success: false, hasPremium: false, error: e.toString());
    }
  }
}

// Result classes
class PurchaseResult {
  final bool success;
  final bool hasPremium;
  final bool cancelled;
  final String? error;

  PurchaseResult._({
    required this.success,
    required this.hasPremium,
    this.cancelled = false,
    this.error,
  });

  factory PurchaseResult.success(bool hasPremium) {
    return PurchaseResult._(success: true, hasPremium: hasPremium);
  }

  factory PurchaseResult.cancelled() {
    return PurchaseResult._(success: false, hasPremium: false, cancelled: true);
  }

  factory PurchaseResult.error(String error) {
    return PurchaseResult._(success: false, hasPremium: false, error: error);
  }
}

class RestoreResult {
  final bool success;
  final bool hasPremium;
  final String? error;

  RestoreResult({
    required this.success,
    required this.hasPremium,
    this.error,
  });
}
