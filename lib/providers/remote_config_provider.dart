import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/remote_config_service.dart';

/// Provider for remote configuration
final remoteConfigProvider = Provider<RemoteConfig>((ref) {
  return RemoteConfigService.instance.config;
});

/// Provider for refreshing remote config
final remoteConfigRefreshProvider = FutureProvider<bool>((ref) async {
  return await RemoteConfigService.instance.refresh();
});

/// Helper provider to get platform-specific RevenueCat API key
final revenueCatApiKeyProvider = Provider<String>((ref) {
  if (kIsWeb) return '';
  final config = ref.watch(remoteConfigProvider);
  return Platform.isIOS 
      ? config.revenueCatApiKeyIOS 
      : config.revenueCatApiKeyAndroid;
});

/// Helper provider to get platform-specific AdMob banner ID
final admobBannerIdProvider = Provider<String>((ref) {
  if (kIsWeb) return '';
  final config = ref.watch(remoteConfigProvider);
  return Platform.isIOS 
      ? config.admobBannerIdIOS 
      : config.admobBannerIdAndroid;
});

/// Helper provider to get platform-specific AdMob interstitial ID
final admobInterstitialIdProvider = Provider<String>((ref) {
  if (kIsWeb) return '';
  final config = ref.watch(remoteConfigProvider);
  return Platform.isIOS 
      ? config.admobInterstitialIdIOS 
      : config.admobInterstitialIdAndroid;
});

/// Provider to check if ads should be shown
final shouldShowAdsProvider = Provider<bool>((ref) {
  final config = ref.watch(remoteConfigProvider);
  return config.adsEnabled;
});

/// Provider for free book limit
final freeBookLimitProvider = Provider<int>((ref) {
  final config = ref.watch(remoteConfigProvider);
  return config.freeBookLimit;
});

/// Provider for maintenance mode check
final maintenanceModeProvider = Provider<bool>((ref) {
  final config = ref.watch(remoteConfigProvider);
  return config.maintenanceMode;
});
