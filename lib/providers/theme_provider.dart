import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../design_system/theme_presets.dart';
import 'premium_provider.dart';

const String _themePresetKey = 'selected_theme_preset';

/// Provider for current theme preset ID
final themePresetIdProvider = StateNotifierProvider<ThemePresetNotifier, String>((ref) {
  return ThemePresetNotifier();
});

/// Provider for current theme preset
final themePresetProvider = Provider<ThemePreset>((ref) {
  final presetId = ref.watch(themePresetIdProvider);
  return ThemePresets.getPreset(presetId) ?? ThemePresets.defaultPreset;
});

/// Provider for available theme presets based on premium status
final availablePresetsProvider = Provider<List<ThemePreset>>((ref) {
  final isPremium = ref.watch(premiumStatusProvider);
  if (isPremium) {
    return ThemePresets.presets;
  }
  return ThemePresets.freePresets;
});

class ThemePresetNotifier extends StateNotifier<String> {
  ThemePresetNotifier() : super('default') {
    _loadPreset();
  }

  Future<void> _loadPreset() async {
    final prefs = await SharedPreferences.getInstance();
    final savedPreset = prefs.getString(_themePresetKey);
    if (savedPreset != null) {
      state = savedPreset;
    }
  }

  Future<void> setPreset(String presetId) async {
    state = presetId;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themePresetKey, presetId);
  }

  Future<void> reset() async {
    state = 'default';
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_themePresetKey);
  }
}

/// Provider for dynamic primary color based on selected theme
final dynamicPrimaryColorProvider = Provider<Color>((ref) {
  final preset = ref.watch(themePresetProvider);
  return preset.primaryColor;
});

/// Provider for dynamic secondary color based on selected theme
final dynamicSecondaryColorProvider = Provider<Color>((ref) {
  final preset = ref.watch(themePresetProvider);
  return preset.secondaryColor;
});

/// Provider for dynamic accent color based on selected theme
final dynamicAccentColorProvider = Provider<Color>((ref) {
  final preset = ref.watch(themePresetProvider);
  return preset.accentColor;
});
