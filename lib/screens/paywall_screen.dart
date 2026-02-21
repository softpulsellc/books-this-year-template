import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../generated/l10n/app_localizations.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../providers/premium_provider.dart';

class PaywallScreen extends ConsumerWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final offeringsAsync = ref.watch(offeringsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.getPremium),
      ),
      body: offeringsAsync.when(
        data: (offerings) {
          if (offerings == null || offerings.current == null) {
            return Center(
              child: Text(l10n.premiumRequired),
            );
          }

          final packages = offerings.current!.availablePackages;
          final yearlyPackage = packages.firstWhere(
            (p) => p.identifier == '\$rc_annual',
            orElse: () => packages.first,
          );
          final lifetimePackage = packages.firstWhere(
            (p) => p.identifier == '\$rc_lifetime',
            orElse: () => packages.last,
          );

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Icon(
                Icons.star,
                size: 80,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 24),
              Text(
                l10n.getPremium,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.unlockPremium,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              
              // Premium Features
              _FeatureItem(
                icon: Icons.bar_chart,
                title: l10n.advancedStats,
                description: l10n.monthlyBreakdown,
              ),
              _FeatureItem(
                icon: Icons.file_download,
                title: l10n.export,
                description: '${l10n.exportCSV} & ${l10n.exportPDF}',
              ),
              _FeatureItem(
                icon: Icons.backup,
                title: l10n.backup,
                description: l10n.createBackup,
              ),
              const SizedBox(height: 32),

              // Yearly Package
              _PackageCard(
                package: yearlyPackage,
                title: l10n.yearlySubscription,
                badge: l10n.bestValue,
                onTap: () => _purchase(context, ref, yearlyPackage),
              ),
              const SizedBox(height: 16),

              // Lifetime Package
              _PackageCard(
                package: lifetimePackage,
                title: l10n.lifetimePurchase,
                onTap: () => _purchase(context, ref, lifetimePackage),
              ),
              const SizedBox(height: 24),

              // Restore Purchases
              TextButton(
                onPressed: () => _restorePurchases(context, ref),
                child: Text(l10n.restorePurchases),
              ),
              const SizedBox(height: 16),

              // Terms & Privacy
              Text(
                '${l10n.terms} • ${l10n.privacy}',
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64),
              const SizedBox(height: 16),
              Text(AppLocalizations.of(context)!.purchaseFailed),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _purchase(
    BuildContext context,
    WidgetRef ref,
    Package package,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    
    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    final result = await ref.read(premiumActionsProvider).purchase(package);

    if (context.mounted) {
      Navigator.pop(context); // Close loading

      if (result.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.purchaseSuccess)),
        );
        Navigator.pop(context); // Close paywall
      } else if (result.cancelled) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.purchaseCancelled)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result.error ?? l10n.purchaseFailed)),
        );
      }
    }
  }

  Future<void> _restorePurchases(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    
    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    final result = await ref.read(premiumActionsProvider).restorePurchases();

    if (context.mounted) {
      Navigator.pop(context); // Close loading

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.success ? l10n.restoreSuccess : l10n.restoreFailed,
          ),
        ),
      );

      if (result.success && result.hasPremium) {
        Navigator.pop(context); // Close paywall
      }
    }
  }
}

class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            color: Theme.of(context).colorScheme.primary,
            size: 32,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const Icon(Icons.check_circle, color: Colors.green),
        ],
      ),
    );
  }
}

class _PackageCard extends StatelessWidget {
  final Package package;
  final String title;
  final String? badge;
  final VoidCallback onTap;

  const _PackageCard({
    required this.package,
    required this.title,
    this.badge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: badge != null ? 4 : 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              if (badge != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    badge!,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                package.storeProduct.priceString,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
