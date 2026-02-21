import 'dart:convert';
import 'package:flutter/foundation.dart' as foundation;
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remote configuration service that fetches config from PHP backend.
/// Falls back to cached or default values when offline.
class RemoteConfigService {
  static const String _cacheKey = 'remote_config_cache';
  static const String _lastFetchKey = 'remote_config_last_fetch';
  
  // Backend URL
  static const String _configEndpoint = 'https://booksthisyear.com/api/config.php';
  
  // Cache duration: 1 hour
  static const Duration _cacheDuration = Duration(hours: 1);
  
  static RemoteConfigService? _instance;
  static RemoteConfigService get instance => _instance ??= RemoteConfigService._();
  
  RemoteConfigService._();
  
  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));
  
  RemoteConfig? _cachedConfig;
  
  /// Default configuration values (used as fallback)
  static final RemoteConfig _defaultConfig = RemoteConfig(
    // RevenueCat - Same API key for both platforms
    revenueCatApiKeyAndroid: 'appl_AhaubTRTevjLnYbbIwBuqRdWqlV',
    revenueCatApiKeyIOS: 'appl_AhaubTRTevjLnYbbIwBuqRdWqlV',
    
    // AdMob
    admobAppIdAndroid: 'ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX',
    admobAppIdIOS: 'ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX',
    admobBannerIdAndroid: 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX',
    admobBannerIdIOS: 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX',
    admobInterstitialIdAndroid: 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX',
    admobInterstitialIdIOS: 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX',
    
    // App Settings
    minimumAppVersion: '1.0.0',
    latestAppVersion: '1.0.0',
    forceUpdateUrl: '',
    maintenanceMode: false,
    maintenanceMessage: '',
    
    // Feature Flags
    adsEnabled: true,
    premiumEnabled: true,
    backupEnabled: true,
    
    // Limits
    freeBookLimit: 50,
    interstitialFrequency: 3, // Show interstitial every N actions
    
    // URLs
    privacyPolicyUrl: 'https://booksthisyear.com/privacy',
    termsOfServiceUrl: 'https://booksthisyear.com/terms',
    supportEmail: 'support@booksthisyear.com',
    
    // Backend
    backendBaseUrl: 'https://booksthisyear.com/api',
  );
  
  /// Get current configuration
  RemoteConfig get config => _cachedConfig ?? _defaultConfig;
  
  /// Initialize and fetch remote config
  Future<void> initialize() async {
    // First, load from cache
    await _loadFromCache();
    
    // Then try to fetch fresh config
    await fetchConfig();
  }
  
  /// Fetch configuration from remote server
  Future<bool> fetchConfig() async {
    try {
      final response = await _dio.get(_configEndpoint);
      
      if (response.statusCode == 200) {
        final data = response.data;
        final Map<String, dynamic> json = data is String ? jsonDecode(data) : data;
        
        _cachedConfig = RemoteConfig.fromJson(json);
        await _saveToCache(json);
        return true;
      }
    } catch (e) {
      // Network error - use cached or default config
      if (foundation.kIsWeb) {
        print('RemoteConfig fetch error on web: $e. This is likely due to CORS or network issues. Using fallback configuration.');
      } else {
        print('RemoteConfig fetch error: $e');
      }
    }
    
    return false;
  }
  
  /// Load configuration from local cache
  Future<void> _loadFromCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cachedJson = prefs.getString(_cacheKey);
      
      if (cachedJson != null && cachedJson.isNotEmpty) {
        final json = jsonDecode(cachedJson) as Map<String, dynamic>;
        _cachedConfig = RemoteConfig.fromJson(json);
      }
    } catch (e) {
      print('RemoteConfig cache load error: $e');
    }
  }
  
  /// Save configuration to local cache
  Future<void> _saveToCache(Map<String, dynamic> json) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_cacheKey, jsonEncode(json));
      await prefs.setInt(_lastFetchKey, DateTime.now().millisecondsSinceEpoch);
    } catch (e) {
      print('RemoteConfig cache save error: $e');
    }
  }
  
  /// Check if cache is stale and needs refresh
  Future<bool> isCacheStale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastFetch = prefs.getInt(_lastFetchKey);
      
      if (lastFetch == null) return true;
      
      final lastFetchTime = DateTime.fromMillisecondsSinceEpoch(lastFetch);
      return DateTime.now().difference(lastFetchTime) > _cacheDuration;
    } catch (e) {
      return true;
    }
  }
  
  /// Force refresh configuration
  Future<bool> refresh() async {
    return await fetchConfig();
  }
  
  /// Clear cached configuration
  Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cacheKey);
    await prefs.remove(_lastFetchKey);
    _cachedConfig = null;
  }
}

/// Remote configuration model
class RemoteConfig {
  // RevenueCat
  final String revenueCatApiKeyAndroid;
  final String revenueCatApiKeyIOS;
  
  // AdMob
  final String admobAppIdAndroid;
  final String admobAppIdIOS;
  final String admobBannerIdAndroid;
  final String admobBannerIdIOS;
  final String admobInterstitialIdAndroid;
  final String admobInterstitialIdIOS;
  
  // App Settings
  final String minimumAppVersion;
  final String latestAppVersion;
  final String forceUpdateUrl;
  final bool maintenanceMode;
  final String maintenanceMessage;
  
  // Feature Flags
  final bool adsEnabled;
  final bool premiumEnabled;
  final bool backupEnabled;
  
  // Limits
  final int freeBookLimit;
  final int interstitialFrequency;
  
  // URLs
  final String privacyPolicyUrl;
  final String termsOfServiceUrl;
  final String supportEmail;
  
  // Backend
  final String backendBaseUrl;
  
  const RemoteConfig({
    required this.revenueCatApiKeyAndroid,
    required this.revenueCatApiKeyIOS,
    required this.admobAppIdAndroid,
    required this.admobAppIdIOS,
    required this.admobBannerIdAndroid,
    required this.admobBannerIdIOS,
    required this.admobInterstitialIdAndroid,
    required this.admobInterstitialIdIOS,
    required this.minimumAppVersion,
    required this.latestAppVersion,
    required this.forceUpdateUrl,
    required this.maintenanceMode,
    required this.maintenanceMessage,
    required this.adsEnabled,
    required this.premiumEnabled,
    required this.backupEnabled,
    required this.freeBookLimit,
    required this.interstitialFrequency,
    required this.privacyPolicyUrl,
    required this.termsOfServiceUrl,
    required this.supportEmail,
    required this.backendBaseUrl,
  });
  
  factory RemoteConfig.fromJson(Map<String, dynamic> json) {
    return RemoteConfig(
      revenueCatApiKeyAndroid: json['revenuecat_api_key_android'] ?? 'YOUR_REVENUECAT_ANDROID_KEY',
      revenueCatApiKeyIOS: json['revenuecat_api_key_ios'] ?? 'YOUR_REVENUECAT_IOS_KEY',
      admobAppIdAndroid: json['admob_app_id_android'] ?? '',
      admobAppIdIOS: json['admob_app_id_ios'] ?? '',
      admobBannerIdAndroid: json['admob_banner_id_android'] ?? '',
      admobBannerIdIOS: json['admob_banner_id_ios'] ?? '',
      admobInterstitialIdAndroid: json['admob_interstitial_id_android'] ?? '',
      admobInterstitialIdIOS: json['admob_interstitial_id_ios'] ?? '',
      minimumAppVersion: json['minimum_app_version'] ?? '1.0.0',
      latestAppVersion: json['latest_app_version'] ?? '1.0.0',
      forceUpdateUrl: json['force_update_url'] ?? '',
      maintenanceMode: json['maintenance_mode'] ?? false,
      maintenanceMessage: json['maintenance_message'] ?? '',
      adsEnabled: json['ads_enabled'] ?? true,
      premiumEnabled: json['premium_enabled'] ?? true,
      backupEnabled: json['backup_enabled'] ?? true,
      freeBookLimit: json['free_book_limit'] ?? 50,
      interstitialFrequency: json['interstitial_frequency'] ?? 3,
      privacyPolicyUrl: json['privacy_policy_url'] ?? '',
      termsOfServiceUrl: json['terms_of_service_url'] ?? '',
      supportEmail: json['support_email'] ?? '',
      backendBaseUrl: json['backend_base_url'] ?? '',
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'revenuecat_api_key_android': revenueCatApiKeyAndroid,
      'revenuecat_api_key_ios': revenueCatApiKeyIOS,
      'admob_app_id_android': admobAppIdAndroid,
      'admob_app_id_ios': admobAppIdIOS,
      'admob_banner_id_android': admobBannerIdAndroid,
      'admob_banner_id_ios': admobBannerIdIOS,
      'admob_interstitial_id_android': admobInterstitialIdAndroid,
      'admob_interstitial_id_ios': admobInterstitialIdIOS,
      'minimum_app_version': minimumAppVersion,
      'latest_app_version': latestAppVersion,
      'force_update_url': forceUpdateUrl,
      'maintenance_mode': maintenanceMode,
      'maintenance_message': maintenanceMessage,
      'ads_enabled': adsEnabled,
      'premium_enabled': premiumEnabled,
      'backup_enabled': backupEnabled,
      'free_book_limit': freeBookLimit,
      'interstitial_frequency': interstitialFrequency,
      'privacy_policy_url': privacyPolicyUrl,
      'terms_of_service_url': termsOfServiceUrl,
      'support_email': supportEmail,
      'backend_base_url': backendBaseUrl,
    };
  }
}
