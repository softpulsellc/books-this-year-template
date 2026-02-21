import 'package:flutter/material.dart';

/// Premium theme presets for the app
class ThemePresets {
  /// Available theme presets
  static const List<ThemePreset> presets = [
    ThemePreset(
      id: 'default',
      name: 'Varsayılan',
      nameEn: 'Default',
      primaryColor: Color(0xFFD4714E),  // Original terracotta
      secondaryColor: Color(0xFF2D5A4A), // Original forest green
      accentColor: Color(0xFFE5A84B),    // Original golden amber
      gradientStart: Color(0xFFD4714E),  // Original heroGradient start
      gradientEnd: Color(0xFFE5A84B),    // Original heroGradient end
      isPremium: false,
    ),
    ThemePreset(
      id: 'ocean',
      name: 'Okyanus',
      nameEn: 'Ocean',
      primaryColor: Color(0xFF0077B6),
      secondaryColor: Color(0xFF00B4D8),
      accentColor: Color(0xFF90E0EF),
      gradientStart: Color(0xFF0077B6),
      gradientEnd: Color(0xFF00B4D8),
      isPremium: true,
    ),
    ThemePreset(
      id: 'forest',
      name: 'Orman',
      nameEn: 'Forest',
      primaryColor: Color(0xFF2D6A4F),
      secondaryColor: Color(0xFF40916C),
      accentColor: Color(0xFF95D5B2),
      gradientStart: Color(0xFF2D6A4F),
      gradientEnd: Color(0xFF52B788),
      isPremium: true,
    ),
    ThemePreset(
      id: 'sunset',
      name: 'Gün Batımı',
      nameEn: 'Sunset',
      primaryColor: Color(0xFFE63946),
      secondaryColor: Color(0xFFF4A261),
      accentColor: Color(0xFFFFB5A7),
      gradientStart: Color(0xFFE63946),
      gradientEnd: Color(0xFFF4A261),
      isPremium: true,
    ),
    ThemePreset(
      id: 'midnight',
      name: 'Gece Yarısı',
      nameEn: 'Midnight',
      primaryColor: Color(0xFF7B2CBF),
      secondaryColor: Color(0xFF9D4EDD),
      accentColor: Color(0xFFC77DFF),
      gradientStart: Color(0xFF7B2CBF),
      gradientEnd: Color(0xFFE040FB),
      isPremium: true,
    ),
    ThemePreset(
      id: 'rose',
      name: 'Gül',
      nameEn: 'Rose',
      primaryColor: Color(0xFFBE185D),
      secondaryColor: Color(0xFFEC4899),
      accentColor: Color(0xFFFBCFE8),
      gradientStart: Color(0xFFBE185D),
      gradientEnd: Color(0xFFF472B6),
      isPremium: true,
    ),
    ThemePreset(
      id: 'coffee',
      name: 'Kahve',
      nameEn: 'Coffee',
      primaryColor: Color(0xFF6F4E37),
      secondaryColor: Color(0xFFA67B5B),
      accentColor: Color(0xFFD4A574),
      gradientStart: Color(0xFF6F4E37),
      gradientEnd: Color(0xFFBC8A5F),
      isPremium: true,
    ),
  ];

  /// Get preset by ID
  static ThemePreset? getPreset(String id) {
    try {
      return presets.firstWhere((p) => p.id == id);
    } catch (e) {
      return presets.first;
    }
  }

  /// Get default preset
  static ThemePreset get defaultPreset => presets.first;

  /// Get premium presets only
  static List<ThemePreset> get premiumPresets => 
      presets.where((p) => p.isPremium).toList();

  /// Get free presets only
  static List<ThemePreset> get freePresets => 
      presets.where((p) => !p.isPremium).toList();
}

/// Theme preset model
class ThemePreset {
  final String id;
  final String name;
  final String nameEn;
  final Color primaryColor;
  final Color secondaryColor;
  final Color accentColor;
  final Color gradientStart;
  final Color gradientEnd;
  final bool isPremium;

  const ThemePreset({
    required this.id,
    required this.name,
    required this.nameEn,
    required this.primaryColor,
    required this.secondaryColor,
    required this.accentColor,
    required this.gradientStart,
    required this.gradientEnd,
    required this.isPremium,
  });

  /// Generate hero gradient for cards
  LinearGradient get heroGradient => LinearGradient(
    colors: [gradientStart, gradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Get a lighter version of primary color
  Color get primaryLight => Color.lerp(primaryColor, Colors.white, 0.3)!;

  /// Get a darker version of primary color
  Color get primaryDark => Color.lerp(primaryColor, Colors.black, 0.2)!;

  /// Get localized name based on locale
  String getLocalizedName(String locale) {
    if (locale == 'tr') {
      return name;
    }
    return nameEn;
  }
}
