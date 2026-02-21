import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../services/ad_service.dart';
import '../../providers/premium_provider.dart';

/// A widget that displays a banner ad.
/// Automatically hides for premium users.
class AdBannerWidget extends ConsumerStatefulWidget {
  final AdSize adSize;
  final EdgeInsetsGeometry? margin;
  
  const AdBannerWidget({
    super.key,
    this.adSize = AdSize.banner,
    this.margin,
  });

  @override
  ConsumerState<AdBannerWidget> createState() => _AdBannerWidgetState();
}

class _AdBannerWidgetState extends ConsumerState<AdBannerWidget> {
  BannerAd? _bannerAd;
  bool _isLoaded = false;
  
  @override
  void initState() {
    super.initState();
    _loadAd();
  }
  
  Future<void> _loadAd() async {
    // Don't load if ads are disabled
    if (!AdService.instance.adsEnabled) return;
    
    _bannerAd = BannerAd(
      adUnitId: _getAdUnitId(),
      size: widget.adSize,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (mounted) {
            setState(() => _isLoaded = true);
          }
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          if (mounted) {
            setState(() {
              _bannerAd = null;
              _isLoaded = false;
            });
          }
        },
      ),
    );
    
    await _bannerAd!.load();
  }
  
  String _getAdUnitId() {
    // AdService handles test vs production IDs
    return AdService.instance.bannerAd?.adUnitId ?? 
           (Theme.of(context).platform == TargetPlatform.iOS
               ? 'ca-app-pub-3940256099942544/2934735716'  // iOS test
               : 'ca-app-pub-3940256099942544/6300978111'); // Android test
  }
  
  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPremium = ref.watch(premiumStatusProvider);
    
    // Don't show ads for premium users
    if (isPremium) return const SizedBox.shrink();
    
    // Don't show if ads are disabled
    if (!AdService.instance.adsEnabled) return const SizedBox.shrink();
    
    // Don't show if not loaded
    if (!_isLoaded || _bannerAd == null) return const SizedBox.shrink();
    
    return Container(
      margin: widget.margin,
      width: widget.adSize.width.toDouble(),
      height: widget.adSize.height.toDouble(),
      alignment: Alignment.center,
      child: AdWidget(ad: _bannerAd!),
    );
  }
}

/// A sliver version of the banner ad widget for use in CustomScrollView
class SliverAdBannerWidget extends ConsumerStatefulWidget {
  final AdSize adSize;
  final EdgeInsetsGeometry? padding;
  
  const SliverAdBannerWidget({
    super.key,
    this.adSize = AdSize.banner,
    this.padding,
  });

  @override
  ConsumerState<SliverAdBannerWidget> createState() => _SliverAdBannerWidgetState();
}

class _SliverAdBannerWidgetState extends ConsumerState<SliverAdBannerWidget> {
  BannerAd? _bannerAd;
  bool _isLoaded = false;
  
  @override
  void initState() {
    super.initState();
    _loadAd();
  }
  
  Future<void> _loadAd() async {
    if (!AdService.instance.adsEnabled) return;
    
    _bannerAd = BannerAd(
      adUnitId: _getAdUnitId(),
      size: widget.adSize,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (mounted) {
            setState(() => _isLoaded = true);
          }
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          if (mounted) {
            setState(() {
              _bannerAd = null;
              _isLoaded = false;
            });
          }
        },
      ),
    );
    
    await _bannerAd!.load();
  }
  
  String _getAdUnitId() {
    return Theme.of(context).platform == TargetPlatform.iOS
        ? 'ca-app-pub-3940256099942544/2934735716'
        : 'ca-app-pub-3940256099942544/6300978111';
  }
  
  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPremium = ref.watch(premiumStatusProvider);
    
    if (isPremium || !AdService.instance.adsEnabled || !_isLoaded || _bannerAd == null) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }
    
    return SliverToBoxAdapter(
      child: Container(
        padding: widget.padding,
        width: widget.adSize.width.toDouble(),
        height: widget.adSize.height.toDouble(),
        alignment: Alignment.center,
        child: AdWidget(ad: _bannerAd!),
      ),
    );
  }
}
