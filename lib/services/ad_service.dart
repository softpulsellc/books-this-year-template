import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'remote_config_service.dart';

/// Service for managing AdMob advertisements.
/// Handles banner and interstitial ads with premium user exclusion.
class AdService {
  static AdService? _instance;
  static AdService get instance => _instance ??= AdService._();
  
  AdService._();
  
  bool _isInitialized = false;
  BannerAd? _bannerAd;
  InterstitialAd? _interstitialAd;
  bool _isBannerAdLoaded = false;
  bool _isInterstitialAdLoaded = false;
  
  int _interstitialActionCount = 0;
  
  /// Test Ad Unit IDs (use these for development)
  static const String _testBannerIdAndroid = 'ca-app-pub-3940256099942544/6300978111';
  static const String _testBannerIdIOS = 'ca-app-pub-3940256099942544/2934735716';
  static const String _testInterstitialIdAndroid = 'ca-app-pub-3940256099942544/1033173712';
  static const String _testInterstitialIdIOS = 'ca-app-pub-3940256099942544/4411468910';
  
  /// Initialize the Mobile Ads SDK
  Future<void> initialize() async {
    if (_isInitialized || kIsWeb) return;
    
    try {
      await MobileAds.instance.initialize();
      _isInitialized = true;
    } catch (e) {
      print('Failed to initialize MobileAds: $e');
    }
  }
  
  /// Get the banner ad unit ID (from remote config or test ID)
  String get _bannerAdUnitId {
    if (kIsWeb) return '';
    final config = RemoteConfigService.instance.config;
    final configId = Platform.isIOS 
        ? config.admobBannerIdIOS 
        : config.admobBannerIdAndroid;
    
    // Use test ID if config ID is empty or placeholder
    if (configId.isEmpty || configId.startsWith('ca-app-pub-XXXX')) {
      return Platform.isIOS ? _testBannerIdIOS : _testBannerIdAndroid;
    }
    return configId;
  }
  
  /// Get the interstitial ad unit ID (from remote config or test ID)
  String get _interstitialAdUnitId {
    if (kIsWeb) return '';
    final config = RemoteConfigService.instance.config;
    final configId = Platform.isIOS 
        ? config.admobInterstitialIdIOS 
        : config.admobInterstitialIdAndroid;
    
    // Use test ID if config ID is empty or placeholder
    if (configId.isEmpty || configId.startsWith('ca-app-pub-XXXX')) {
      return Platform.isIOS ? _testInterstitialIdIOS : _testInterstitialIdAndroid;
    }
    return configId;
  }
  
  /// Check if ads are enabled from remote config
  bool get adsEnabled => RemoteConfigService.instance.config.adsEnabled;
  
  /// Get interstitial frequency from remote config
  int get interstitialFrequency => RemoteConfigService.instance.config.interstitialFrequency;
  
  /// Load a banner ad
  Future<void> loadBannerAd({
    AdSize size = AdSize.banner,
    Function()? onLoaded,
    Function(String)? onFailed,
  }) async {
    if (!_isInitialized) await initialize();
    
    _bannerAd?.dispose();
    _isBannerAdLoaded = false;
    
    _bannerAd = BannerAd(
      adUnitId: _bannerAdUnitId,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          _isBannerAdLoaded = true;
          onLoaded?.call();
        },
        onAdFailedToLoad: (ad, error) {
          _isBannerAdLoaded = false;
          ad.dispose();
          _bannerAd = null;
          onFailed?.call(error.message);
        },
      ),
    );
    
    await _bannerAd!.load();
  }
  
  /// Get the loaded banner ad
  BannerAd? get bannerAd => _isBannerAdLoaded ? _bannerAd : null;
  
  /// Check if banner ad is loaded
  bool get isBannerAdLoaded => _isBannerAdLoaded;
  
  /// Load an interstitial ad
  Future<void> loadInterstitialAd({
    Function()? onLoaded,
    Function(String)? onFailed,
  }) async {
    if (!_isInitialized) await initialize();
    
    await InterstitialAd.load(
      adUnitId: _interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isInterstitialAdLoaded = true;
          
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              _interstitialAd = null;
              _isInterstitialAdLoaded = false;
              // Preload next interstitial
              loadInterstitialAd();
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();
              _interstitialAd = null;
              _isInterstitialAdLoaded = false;
            },
          );
          
          onLoaded?.call();
        },
        onAdFailedToLoad: (error) {
          _isInterstitialAdLoaded = false;
          onFailed?.call(error.message);
        },
      ),
    );
  }
  
  /// Show interstitial ad if loaded and conditions are met
  /// Returns true if ad was shown
  Future<bool> showInterstitialAd({bool forceShow = false}) async {
    if (!adsEnabled) return false;
    
    _interstitialActionCount++;
    
    // Only show every N actions (from remote config)
    if (!forceShow && _interstitialActionCount % interstitialFrequency != 0) {
      return false;
    }
    
    if (_isInterstitialAdLoaded && _interstitialAd != null) {
      await _interstitialAd!.show();
      return true;
    }
    
    return false;
  }
  
  /// Check if interstitial ad is loaded
  bool get isInterstitialAdLoaded => _isInterstitialAdLoaded;
  
  /// Reset action counter (e.g., on app restart)
  void resetActionCounter() {
    _interstitialActionCount = 0;
  }
  
  /// Dispose all ads
  void dispose() {
    _bannerAd?.dispose();
    _bannerAd = null;
    _isBannerAdLoaded = false;
    
    _interstitialAd?.dispose();
    _interstitialAd = null;
    _isInterstitialAdLoaded = false;
  }
}
