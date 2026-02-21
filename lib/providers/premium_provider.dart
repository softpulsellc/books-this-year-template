import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'database_provider.dart';

// Premium status provider
final premiumStatusProvider = StateNotifierProvider<PremiumStatusNotifier, bool>((ref) {
  final repository = ref.watch(entitlementRepositoryProvider);
  return PremiumStatusNotifier(repository);
});

class PremiumStatusNotifier extends StateNotifier<bool> {
  final dynamic _repository;

  PremiumStatusNotifier(this._repository) : super(false) {
    _checkPremiumStatus();
  }

  Future<void> _checkPremiumStatus() async {
    final hasPremium = await _repository.hasPremium();
    state = hasPremium;
  }

  Future<void> refresh() async {
    await _checkPremiumStatus();
  }
}

// Offerings provider
final offeringsProvider = FutureProvider<Offerings?>((ref) async {
  final repository = ref.read(entitlementRepositoryProvider);
  return await repository.getOfferings();
});

// Premium actions provider
final premiumActionsProvider = Provider<PremiumActions>((ref) {
  final repository = ref.read(entitlementRepositoryProvider);
  return PremiumActions(repository, ref);
});

class PremiumActions {
  final dynamic _repository;
  final Ref _ref;

  PremiumActions(this._repository, this._ref);

  Future<dynamic> purchase(Package package) async {
    final result = await _repository.purchase(package);
    if (result.success) {
      _ref.read(premiumStatusProvider.notifier).refresh();
    }
    return result;
  }

  Future<dynamic> restorePurchases() async {
    final result = await _repository.restorePurchases();
    if (result.success) {
      _ref.read(premiumStatusProvider.notifier).refresh();
    }
    return result;
  }
}
