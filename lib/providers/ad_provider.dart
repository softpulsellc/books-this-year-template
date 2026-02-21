import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/ad_service.dart';
import 'premium_provider.dart';

/// Provider for checking if ads should be shown
final shouldShowAdsProvider = Provider<bool>((ref) {
  final isPremium = ref.watch(premiumStatusProvider);
  final adsEnabled = AdService.instance.adsEnabled;
  
  // Don't show ads to premium users or if ads are disabled
  return !isPremium && adsEnabled;
});

/// Provider for interstitial ad actions
final interstitialAdProvider = Provider<InterstitialAdController>((ref) {
  return InterstitialAdController(ref);
});

class InterstitialAdController {
  final Ref _ref;
  
  InterstitialAdController(this._ref);
  
  /// Show interstitial ad if conditions are met
  /// Call this after user actions like adding a book
  Future<bool> showAfterAction() async {
    final isPremium = _ref.read(premiumStatusProvider);
    if (isPremium) return false;
    
    return await AdService.instance.showInterstitialAd();
  }
  
  /// Force show interstitial (ignores frequency)
  Future<bool> forceShow() async {
    final isPremium = _ref.read(premiumStatusProvider);
    if (isPremium) return false;
    
    return await AdService.instance.showInterstitialAd(forceShow: true);
  }
  
  /// Preload interstitial ad
  Future<void> preload() async {
    final isPremium = _ref.read(premiumStatusProvider);
    if (isPremium) return;
    
    await AdService.instance.loadInterstitialAd();
  }
}
