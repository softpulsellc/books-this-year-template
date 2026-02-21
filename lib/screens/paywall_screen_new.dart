import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../design_system/app_theme.dart';
import '../generated/l10n/app_localizations.dart';
import '../providers/premium_provider.dart';
import '../providers/settings_provider.dart';

class PaywallScreenNew extends ConsumerStatefulWidget {
  final bool showCloseButton;
  
  const PaywallScreenNew({
    super.key,
    this.showCloseButton = true,
  });

  @override
  ConsumerState<PaywallScreenNew> createState() => _PaywallScreenNewState();
}

class _PaywallScreenNewState extends ConsumerState<PaywallScreenNew> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final offeringsAsync = ref.watch(offeringsProvider);

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
      body: SafeArea(
        child: offeringsAsync.when(
          data: (offerings) => _buildContent(context, l10n, isDark, offerings),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, __) => _buildError(context, l10n, isDark),
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    AppLocalizations l10n,
    bool isDark,
    Offerings? offerings,
  ) {
    List<Package> availablePackages = [];
    
    if (offerings?.current != null) {
      availablePackages = offerings!.current!.availablePackages;
      // Sort packages: Weekly, Monthly, Yearly
      availablePackages.sort((a, b) {
        final aType = a.packageType;
        final bType = b.packageType;
        if (aType == PackageType.weekly) return -1;
        if (bType == PackageType.weekly) return 1;
        if (aType == PackageType.monthly) return -1;
        if (bType == PackageType.monthly) return 1;
        return 0;
      });
    }

    return Stack(
      children: [
        // Background gradient
        Positioned(
          top: -100,
          right: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                  Theme.of(context).colorScheme.primary.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
        
        // Content
        SingleChildScrollView(
          padding: const EdgeInsets.all(AppTheme.space24),
          child: Column(
            children: [
              // Close button
              if (widget.showCloseButton)
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.close_rounded,
                      color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                    ),
                  ),
                ),
              
              const SizedBox(height: AppTheme.space16),
              
              // Premium badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.space16,
                  vertical: AppTheme.space8,
                ),
                decoration: BoxDecoration(
                  gradient: AppTheme.heroGradient,
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.workspace_premium_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    const SizedBox(width: AppTheme.space8),
                    Text(
                      'PREMIUM',
                      style: AppTheme.labelMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn().scale(
                begin: const Offset(0.8, 0.8),
                curve: Curves.easeOutBack,
              ),
              
              const SizedBox(height: AppTheme.space24),
              
              // Title
              Text(
                l10n.getPremium,
                style: AppTheme.displaySmall.copyWith(
                  color: isDark ? AppTheme.white : AppTheme.warmGray900,
                  fontWeight: FontWeight.w800,
                ),
                textAlign: TextAlign.center,
              ).animate(delay: 100.ms).fadeIn().slideY(begin: 0.2, end: 0),
              
              const SizedBox(height: AppTheme.space8),
              
              Text(
                l10n.unlockPremium,
                style: AppTheme.bodyLarge.copyWith(
                  color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                ),
                textAlign: TextAlign.center,
              ).animate(delay: 200.ms).fadeIn(),
              
              const SizedBox(height: AppTheme.space32),
              
              // Features list
              _buildPremiumFeatures(l10n, isDark),
              
              const SizedBox(height: AppTheme.space32),
              
              // Package options
              if (availablePackages.isNotEmpty)
                _buildPackageOptions(context, l10n, isDark, availablePackages)
              else
                _buildFallbackPackageOptions(context, l10n, isDark),
              
              const SizedBox(height: AppTheme.space16),
              
              // Restore purchases
              TextButton(
                onPressed: () => _restorePurchases(context, l10n),
                child: Text(
                  l10n.restorePurchases,
                  style: AppTheme.labelMedium.copyWith(
                    color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                  ),
                ),
              ).animate(delay: 600.ms).fadeIn(),
              
              const SizedBox(height: AppTheme.space8),
              
              // Terms & Privacy Links
              Consumer(
                builder: (context, ref, _) {
                  final settings = ref.watch(settingsProvider).valueOrNull;
                  final tosUrl = settings?.termsOfServiceUrl ?? 'https://booksthisyear.com/terms';
                  final privUrl = settings?.privacyPolicyUrl ?? 'https://booksthisyear.com/privacy';
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => _openUrl(tosUrl),
                        child: Text(
                          l10n.terms,
                          style: AppTheme.bodySmall.copyWith(
                            color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                      Text(
                        ' • ',
                        style: AppTheme.bodySmall.copyWith(
                          color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _openUrl(privUrl),
                        child: Text(
                          l10n.privacy,
                          style: AppTheme.bodySmall.copyWith(
                            color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ).animate(delay: 700.ms).fadeIn(),
              
              const SizedBox(height: AppTheme.space24),
            ],
          ),
        ),
        
        // Loading overlay
        if (_isLoading)
          Container(
            color: Colors.black54,
            child: const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          ),
      ],
    );
  }

  Package? _selectedPackage;

  Widget _buildPackageOptions(
    BuildContext context,
    AppLocalizations l10n,
    bool isDark,
    List<Package> packages,
  ) {
    // Select yearly by default if available
    _selectedPackage ??= packages.firstWhere(
      (p) => p.packageType == PackageType.annual,
      orElse: () => packages.first,
    );

    return Column(
      children: [
        ...packages.map((package) {
          final isSelected = _selectedPackage == package;
          final isYearly = package.packageType == PackageType.annual;
          
          return GestureDetector(
            onTap: () => setState(() => _selectedPackage = package),
            child: Container(
              margin: const EdgeInsets.only(bottom: AppTheme.space12),
              padding: const EdgeInsets.all(AppTheme.space16),
              decoration: BoxDecoration(
                color: isSelected 
                    ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.1)
                    : (isDark ? AppTheme.darkSurface : AppTheme.white),
                borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                border: Border.all(
                  color: isSelected 
                      ? Theme.of(context).colorScheme.primary 
                      : (isDark ? AppTheme.warmGray800 : AppTheme.warmGray200),
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  // Selection indicator
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected 
                            ? Theme.of(context).colorScheme.primary 
                            : AppTheme.warmGray400,
                        width: 2,
                      ),
                    ),
                    child: isSelected ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ) : null,
                  ),
                  const SizedBox(width: AppTheme.space16),
                  
                  // Package Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _getPackageTitle(package, l10n),
                          style: AppTheme.labelLarge.copyWith(
                            fontWeight: FontWeight.w700,
                            color: isDark ? AppTheme.white : AppTheme.warmGray900,
                          ),
                        ),
                        Text(
                          package.storeProduct.description,
                          style: AppTheme.bodySmall.copyWith(
                            color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Price
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        package.storeProduct.priceString,
                        style: AppTheme.titleMedium.copyWith(
                          fontWeight: FontWeight.w800,
                          color: isDark ? AppTheme.white : AppTheme.warmGray900,
                        ),
                      ),
                      if (isYearly)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.success.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                          ),
                          child: Text(
                            l10n.bestValue.toUpperCase(),
                            style: AppTheme.labelSmall.copyWith(
                              color: AppTheme.success,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn().slideX(begin: 0.1, end: 0),
          );
        }),
        
        const SizedBox(height: AppTheme.space24),
        
        // Subscribe Button
        GestureDetector(
          onTap: () => _purchase(context, l10n, _selectedPackage!),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: AppTheme.space16),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(AppTheme.radiusFull),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Center(
              child: Text(
                l10n.subscribe,
                style: AppTheme.labelLarge.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ).animate(delay: 400.ms).fadeIn().scale(begin: const Offset(0.9, 0.9)),
        
        const SizedBox(height: AppTheme.space12),
        
        Text(
          l10n.cancelAnytime,
          style: AppTheme.bodySmall.copyWith(
            color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
          ),
        ),
      ],
    );
  }

  int _selectedFallbackIndex = 2; // Default to Yearly

  Widget _buildFallbackPackageOptions(
    BuildContext context,
    AppLocalizations l10n,
    bool isDark,
  ) {
    final fallbacks = [
      {
        'id': 'weeklypack',
        'title': l10n.weekly,
        'price': '\$2.99',
        'desc': 'Billed weekly',
      },
      {
        'id': 'monthlypack',
        'title': l10n.monthly,
        'price': '\$5.99',
        'desc': 'Billed monthly',
      },
      {
        'id': 'yearlypack',
        'title': l10n.yearly,
        'price': '\$15.99',
        'desc': 'Billed yearly',
        'best': true,
      },
    ];

    return Column(
      children: [
        ...fallbacks.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          final isSelected = _selectedFallbackIndex == index;
          
          return GestureDetector(
            onTap: () => setState(() => _selectedFallbackIndex = index),
            child: Container(
              margin: const EdgeInsets.only(bottom: AppTheme.space12),
              padding: const EdgeInsets.all(AppTheme.space16),
              decoration: BoxDecoration(
                color: isSelected 
                    ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.1)
                    : (isDark ? AppTheme.darkSurface : AppTheme.white),
                borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                border: Border.all(
                  color: isSelected 
                      ? Theme.of(context).colorScheme.primary 
                      : (isDark ? AppTheme.warmGray400 : AppTheme.warmGray200),
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected 
                            ? Theme.of(context).colorScheme.primary 
                            : AppTheme.warmGray400,
                        width: 2,
                      ),
                    ),
                    child: isSelected ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ) : null,
                  ),
                  const SizedBox(width: AppTheme.space16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title'] as String,
                          style: AppTheme.labelLarge.copyWith(
                            fontWeight: FontWeight.w700,
                            color: isDark ? AppTheme.white : AppTheme.warmGray900,
                          ),
                        ),
                        Text(
                          item['desc'] as String,
                          style: AppTheme.bodySmall.copyWith(
                            color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        item['price'] as String,
                        style: AppTheme.titleMedium.copyWith(
                          fontWeight: FontWeight.w800,
                          color: isDark ? AppTheme.white : AppTheme.warmGray900,
                        ),
                      ),
                      if (item['best'] == true)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.success.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                          ),
                          child: Text(
                            l10n.bestValue.toUpperCase(),
                            style: AppTheme.labelSmall.copyWith(
                              color: AppTheme.success,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
        
        const SizedBox(height: AppTheme.space24),
        
        GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Payment services are initializing. Please try again in a moment or on a supported device.'),
              ),
            );
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: AppTheme.space16),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(AppTheme.radiusFull),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Center(
              child: Text(
                l10n.subscribe,
                style: AppTheme.labelLarge.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
        
        const SizedBox(height: AppTheme.space12),
        
        Text(
          l10n.cancelAnytime,
          style: AppTheme.bodySmall.copyWith(
            color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
          ),
        ),
      ],
    );
  }

  String _getPackageTitle(Package package, AppLocalizations l10n) {
    switch (package.packageType) {
      case PackageType.weekly:
        return l10n.weekly;
      case PackageType.monthly:
        return l10n.monthly;
      case PackageType.annual:
        return l10n.yearly;
      default:
        return package.storeProduct.title;
    }
  }

  Widget _buildPremiumFeatures(AppLocalizations l10n, bool isDark) {
    return Column(
      children: [
        _FeatureRow(
          icon: Icons.auto_graph_rounded,
          title: l10n.advancedStats,
          description: l10n.advancedStatsDesc,
          isDark: isDark,
        ),
        _FeatureRow(
          icon: Icons.library_books_rounded,
          title: l10n.unlimitedBooks,
          description: l10n.unlimitedBooksDesc,
          isDark: isDark,
        ),
        _FeatureRow(
          icon: Icons.cloud_done_rounded,
          title: l10n.cloudBackup,
          description: l10n.cloudBackupDesc,
          isDark: isDark,
        ),
        _FeatureRow(
          icon: Icons.picture_as_pdf_rounded,
          title: l10n.pdfExport,
          description: l10n.pdfExportDesc,
          isDark: isDark,
        ),
        _FeatureRow(
          icon: Icons.palette_rounded,
          title: l10n.customThemes,
          description: l10n.customThemesDesc,
          isDark: isDark,
        ),
        _FeatureRow(
          icon: Icons.block,
          title: l10n.noAds,
          description: l10n.noAdsDesc,
          isDark: isDark,
        ),
      ],
    );
  }

  Widget _buildError(BuildContext context, AppLocalizations l10n, bool isDark) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 64,
              color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
            ),
            const SizedBox(height: AppTheme.space16),
            Text(
              l10n.purchaseFailed,
              style: AppTheme.titleMedium.copyWith(
                color: isDark ? AppTheme.white : AppTheme.warmGray900,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.space24),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.close),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _purchase(
    BuildContext context,
    AppLocalizations l10n,
    Package package,
  ) async {
    HapticFeedback.mediumImpact();
    setState(() => _isLoading = true);

    final result = await ref.read(premiumActionsProvider).purchase(package);

    if (mounted) {
      setState(() => _isLoading = false);

      if (result.success) {
        _showSuccessDialog(context, l10n);
      } else if (!result.cancelled) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result.error ?? l10n.purchaseFailed),
            backgroundColor: AppTheme.error,
          ),
        );
      }
    }
  }

  Future<void> _restorePurchases(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    HapticFeedback.lightImpact();
    setState(() => _isLoading = true);

    final result = await ref.read(premiumActionsProvider).restorePurchases();

    if (mounted) {
      setState(() => _isLoading = false);

      if (result.success && result.hasPremium) {
        _showSuccessDialog(context, l10n);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              result.success ? l10n.noPurchasesToRestore : l10n.restoreFailed,
            ),
          ),
        );
      }
    }
  }

  void _showSuccessDialog(BuildContext context, AppLocalizations l10n) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusXl),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.space32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(AppTheme.space20),
                decoration: BoxDecoration(
                  gradient: AppTheme.heroGradient,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: 48,
                ),
              ).animate().scale(
                begin: const Offset(0, 0),
                end: const Offset(1, 1),
                curve: Curves.elasticOut,
                duration: 600.ms,
              ),
              const SizedBox(height: AppTheme.space24),
              Text(
                l10n.purchaseSuccess,
                style: AppTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppTheme.space8),
              Text(
                l10n.welcomeToPremium,
                style: AppTheme.bodyMedium.copyWith(
                  color: AppTheme.warmGray600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppTheme.space24),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context); // Close dialog
                  Navigator.pop(context); // Close paywall
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: AppTheme.space16),
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  ),
                  child: Center(
                    child: Text(
                      l10n.continueText,
                      style: AppTheme.labelLarge.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isDark;

  const _FeatureRow({
    required this.icon,
    required this.title,
    required this.description,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppTheme.space10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.space10),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: Icon(
              icon,
              color: Theme.of(context).colorScheme.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: AppTheme.space16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.labelLarge.copyWith(
                    color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray900, // Fixed color condition here too just in case
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: AppTheme.bodySmall.copyWith(
                    color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.check_circle_rounded,
            color: AppTheme.success,
            size: 22,
          ),
        ],
      ),
    );
  }
}
