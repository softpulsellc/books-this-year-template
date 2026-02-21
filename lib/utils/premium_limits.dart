import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/premium_provider.dart';
import '../providers/books_provider.dart';
import '../services/remote_config_service.dart';
import '../screens/paywall_screen_new.dart';

/// Utility class for managing premium feature limits
class PremiumLimits {
  /// Get the book limit for free users (from remote config)
  static int get freeBookLimit => RemoteConfigService.instance.config.freeBookLimit;
  
  /// Check if user can add more books
  static Future<bool> canAddBook(WidgetRef ref) async {
    final isPremium = ref.read(premiumStatusProvider);
    if (isPremium) return true;
    
    final books = await ref.read(booksProvider.future);
    return books.length < freeBookLimit;
  }
  
  /// Get remaining book slots for free users
  static Future<int> getRemainingBookSlots(WidgetRef ref) async {
    final isPremium = ref.read(premiumStatusProvider);
    if (isPremium) return -1; // -1 means unlimited
    
    final books = await ref.read(booksProvider.future);
    return (freeBookLimit - books.length).clamp(0, freeBookLimit);
  }
  
  /// Show paywall if limit reached, returns true if user can proceed
  static Future<bool> checkAndShowPaywall({
    required BuildContext context,
    required WidgetRef ref,
    required PremiumFeature feature,
  }) async {
    final isPremium = ref.read(premiumStatusProvider);
    if (isPremium) return true;
    
    bool limitReached = false;
    String message = '';
    
    switch (feature) {
      case PremiumFeature.addBook:
        final books = await ref.read(booksProvider.future);
        limitReached = books.length >= freeBookLimit;
        message = 'Ücretsiz sürümde en fazla $freeBookLimit kitap ekleyebilirsiniz.';
        break;
        
      case PremiumFeature.advancedStats:
        limitReached = true;
        message = 'Detaylı istatistikler Premium üyelere özeldir.';
        break;
        
      case PremiumFeature.cloudBackup:
        limitReached = true;
        message = 'Bulut yedekleme Premium üyelere özeldir.';
        break;
        
      case PremiumFeature.customThemes:
        limitReached = true;
        message = 'Özel temalar Premium üyelere özeldir.';
        break;
        
      case PremiumFeature.pdfExport:
        limitReached = true;
        message = 'PDF dışa aktarma Premium üyelere özeldir.';
        break;
        
      case PremiumFeature.unlimitedBooks:
        final books = await ref.read(booksProvider.future);
        limitReached = books.length >= freeBookLimit;
        message = 'Sınırsız kitap eklemek için Premium\'a geçin.';
        break;
    }
    
    if (limitReached) {
      await _showPremiumDialog(context, message);
      return false;
    }
    
    return true;
  }
  
  /// Show premium upgrade dialog
  static Future<void> _showPremiumDialog(BuildContext context, String message) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.workspace_premium_rounded, color: Colors.amber),
            SizedBox(width: 8),
            Text('Premium Gerekli'),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Premium\'a Geç'),
          ),
        ],
      ),
    );
    
    if (result == true && context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PaywallScreenNew()),
      );
    }
  }
  
  /// Show inline limit warning (for non-blocking notifications)
  static void showLimitWarning(BuildContext context, int remaining) {
    if (remaining <= 5 && remaining > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$remaining kitap daha ekleyebilirsiniz. Premium\'a geçerek sınırsız kitap ekleyin!'),
          action: SnackBarAction(
            label: 'Premium',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PaywallScreenNew()),
              );
            },
          ),
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }
}

/// Enum for premium features
enum PremiumFeature {
  addBook,
  advancedStats,
  cloudBackup,
  customThemes,
  pdfExport,
  unlimitedBooks,
}

/// Provider for checking if user can add books
final canAddBookProvider = FutureProvider<bool>((ref) async {
  final isPremium = ref.watch(premiumStatusProvider);
  if (isPremium) return true;
  
  final books = await ref.watch(booksProvider.future);
  return books.length < PremiumLimits.freeBookLimit;
});

/// Provider for remaining book slots
final remainingBookSlotsProvider = FutureProvider<int>((ref) async {
  final isPremium = ref.watch(premiumStatusProvider);
  if (isPremium) return -1;
  
  final books = await ref.watch(booksProvider.future);
  return (PremiumLimits.freeBookLimit - books.length).clamp(0, PremiumLimits.freeBookLimit);
});
