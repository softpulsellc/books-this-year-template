import 'package:drift/drift.dart';
import '../database/database.dart';
import '../models/settings_model.dart';

class SettingsRepository {
  final AppDatabase _db;

  SettingsRepository(this._db);

  // Get settings
  Future<SettingsModel?> getSettings() async {
    try {
      final settings = await _db.select(_db.settings).getSingleOrNull();
      return settings != null ? _settingsFromDb(settings) : null;
    } catch (e) {
      print('SettingsRepository: Error fetching settings: $e');
      return null;
    }
  }

  // Update yearly goal
  Future<bool> updateYearlyGoal(int goal) async {
    try {
      final settings = await getSettings();
      if (settings == null) {
        await _db.into(_db.settings).insert(
              SettingsCompanion.insert(
                yearlyGoal: Value(goal),
                currentYear: DateTime.now().year,
              ),
            );
        return true;
      }

      return await _db.update(_db.settings).replace(
            Setting(
              id: settings.id!,
              yearlyGoal: goal,
              currentYear: settings.currentYear,
              locale: settings.locale,
              theme: settings.theme,
            ),
          );
    } catch (e) {
      print('SettingsRepository: Error updating yearly goal: $e');
      return false;
    }
  }

  // Update locale
  Future<bool> updateLocale(String locale) async {
    try {
      final settings = await getSettings();
      if (settings == null) {
        await _db.into(_db.settings).insert(
              SettingsCompanion.insert(
                yearlyGoal: const Value(24),
                currentYear: DateTime.now().year,
                locale: Value(locale),
              ),
            );
        return true;
      }

      return await _db.update(_db.settings).replace(
            Setting(
              id: settings.id!,
              yearlyGoal: settings.yearlyGoal,
              currentYear: settings.currentYear,
              locale: locale,
              theme: settings.theme,
            ),
          );
    } catch (e) {
      print('SettingsRepository: Error updating locale: $e');
      return false;
    }
  }

  // Update theme
  Future<bool> updateTheme(String theme) async {
    try {
      final settings = await getSettings();
      if (settings == null) {
        await _db.into(_db.settings).insert(
              SettingsCompanion.insert(
                yearlyGoal: const Value(24),
                currentYear: DateTime.now().year,
                theme: Value(theme),
              ),
            );
        return true;
      }

      return await _db.update(_db.settings).replace(
            Setting(
              id: settings.id!,
              yearlyGoal: settings.yearlyGoal,
              currentYear: settings.currentYear,
              locale: settings.locale,
              theme: theme,
            ),
          );
    } catch (e) {
      print('SettingsRepository: Error updating theme: $e');
      return false;
    }
  }

  // Update current year (for year rollover)
  Future<bool> updateCurrentYear(int year) async {
    try {
      final settings = await getSettings();
      if (settings == null) {
        await _db.into(_db.settings).insert(
              SettingsCompanion.insert(
                yearlyGoal: const Value(24),
                currentYear: year,
              ),
            );
        return true;
      }

      return await _db.update(_db.settings).replace(
            Setting(
              id: settings.id!,
              yearlyGoal: settings.yearlyGoal,
              currentYear: year,
              locale: settings.locale,
              theme: settings.theme,
            ),
          );
    } catch (e) {
      print('SettingsRepository: Error updating current year: $e');
      return false;
    }
  }

  // Helper method
  SettingsModel _settingsFromDb(Setting setting) {
    return SettingsModel(
      id: setting.id,
      yearlyGoal: setting.yearlyGoal,
      currentYear: setting.currentYear,
      locale: setting.locale,
      theme: setting.theme,
    );
  }
}
