import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/settings_model.dart';
import 'database_provider.dart';

// Settings provider
final settingsProvider = FutureProvider<SettingsModel?>((ref) async {
  try {
    final repository = ref.read(settingsRepositoryProvider);
    return await repository.getSettings();
  } catch (e, stack) {
    print('Settings provider error: $e');
    print(stack);
    // Return null which will lead to default settings being used
    return null;
  }
});

// Settings actions provider
final settingsActionsProvider = Provider<SettingsActions>((ref) {
  final repository = ref.read(settingsRepositoryProvider);
  return SettingsActions(repository, ref);
});

class SettingsActions {
  final dynamic _repository;
  final Ref _ref;

  SettingsActions(this._repository, this._ref);

  Future<void> updateYearlyGoal(int goal) async {
    try {
      await _repository.updateYearlyGoal(goal);
      _ref.invalidate(settingsProvider);
    } catch (e) {
      print('Failed to update yearly goal: $e');
    }
  }

  Future<void> updateLocale(String locale) async {
    try {
      await _repository.updateLocale(locale);
      _ref.invalidate(settingsProvider);
    } catch (e) {
      print('Failed to update locale: $e');
    }
  }

  Future<void> updateTheme(String theme) async {
    try {
      await _repository.updateTheme(theme);
      _ref.invalidate(settingsProvider);
    } catch (e) {
      print('Failed to update theme: $e');
    }
  }

  Future<void> updateCurrentYear(int year) async {
    try {
      await _repository.updateCurrentYear(year);
      _ref.invalidate(settingsProvider);
    } catch (e) {
      print('Failed to update current year: $e');
    }
  }
}
