import 'package:flutter/material.dart';
import 'colors.dart';

/// Modern shadow system for the Books This Year app
/// Provides consistent elevation and depth throughout the app
class AppShadows {
  // Shadow Colors
  static final Color shadowColor = AppColors.shadowMedium;
  static final Color shadowColorLight = AppColors.shadowLight;
  static final Color shadowColorDark = AppColors.shadowDark;
  
  // Elevation Levels
  
  /// Level 0: No shadow (flat)
  static const List<BoxShadow> level0 = [];
  
  /// Level 1: Subtle shadow for cards and small elements
  static final List<BoxShadow> level1 = [
    BoxShadow(
      color: AppColors.shadowLight,
      offset: const Offset(0, 1),
      blurRadius: 3,
      spreadRadius: 0,
    ),
  ];
  
  /// Level 2: Medium shadow for floating elements
  static final List<BoxShadow> level2 = [
    BoxShadow(
      color: AppColors.shadowMedium,
      offset: const Offset(0, 2),
      blurRadius: 8,
      spreadRadius: 0,
    ),
  ];
  
  /// Level 3: Strong shadow for modals and dialogs
  static final List<BoxShadow> level3 = [
    BoxShadow(
      color: AppColors.shadowMedium,
      offset: const Offset(0, 4),
      blurRadius: 16,
      spreadRadius: 0,
    ),
  ];
  
  /// Level 4: Maximum shadow for tooltips and popovers
  static final List<BoxShadow> level4 = [
    BoxShadow(
      color: AppColors.shadowDark,
      offset: const Offset(0, 8),
      blurRadius: 24,
      spreadRadius: 0,
    ),
  ];
  
  // Component-specific shadows
  
  /// Card shadow
  static final List<BoxShadow> card = level1;
  
  /// Card shadow on hover
  static final List<BoxShadow> cardHover = level2;
  
  /// Button shadow
  static final List<BoxShadow> button = [
    BoxShadow(
      color: AppColors.primary.withOpacity(0.2),
      offset: const Offset(0, 2),
      blurRadius: 8,
      spreadRadius: 0,
    ),
  ];
  
  /// Floating Action Button shadow
  static final List<BoxShadow> fab = level3;
  
  /// Bottom Navigation Bar shadow
  static final List<BoxShadow> bottomNav = [
    BoxShadow(
      color: AppColors.shadowMedium,
      offset: const Offset(0, -2),
      blurRadius: 8,
      spreadRadius: 0,
    ),
  ];
  
  /// App Bar shadow
  static final List<BoxShadow> appBar = [
    BoxShadow(
      color: AppColors.shadowLight,
      offset: const Offset(0, 2),
      blurRadius: 4,
      spreadRadius: 0,
    ),
  ];
  
  /// Dialog shadow
  static final List<BoxShadow> dialog = level4;
  
  /// Bottom Sheet shadow
  static final List<BoxShadow> bottomSheet = [
    BoxShadow(
      color: AppColors.shadowDark,
      offset: const Offset(0, -4),
      blurRadius: 16,
      spreadRadius: 0,
    ),
  ];
  
  /// Book cover shadow
  static final List<BoxShadow> bookCover = [
    BoxShadow(
      color: Colors.black.withOpacity(0.15),
      offset: const Offset(0, 4),
      blurRadius: 12,
      spreadRadius: 0,
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      offset: const Offset(0, 2),
      blurRadius: 4,
      spreadRadius: 0,
    ),
  ];
  
  /// Progress card shadow (with colored shadow)
  static final List<BoxShadow> progressCard = [
    BoxShadow(
      color: AppColors.primary.withOpacity(0.15),
      offset: const Offset(0, 8),
      blurRadius: 24,
      spreadRadius: 0,
    ),
  ];
  
  // Neumorphic shadows (for neumorphic design)
  
  /// Neumorphic light shadow
  static final List<BoxShadow> neumorphicLight = [
    BoxShadow(
      color: Colors.white.withOpacity(0.7),
      offset: const Offset(-4, -4),
      blurRadius: 8,
      spreadRadius: 0,
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.15),
      offset: const Offset(4, 4),
      blurRadius: 8,
      spreadRadius: 0,
    ),
  ];
  
  /// Neumorphic pressed shadow
  static final List<BoxShadow> neumorphicPressed = [
    BoxShadow(
      color: Colors.black.withOpacity(0.15),
      offset: const Offset(2, 2),
      blurRadius: 4,
      spreadRadius: 0,
    ),
  ];
  
  // Glow effects (for special elements)
  
  /// Primary glow
  static final List<BoxShadow> glowPrimary = [
    BoxShadow(
      color: AppColors.primary.withOpacity(0.4),
      offset: const Offset(0, 0),
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];
  
  /// Success glow
  static final List<BoxShadow> glowSuccess = [
    BoxShadow(
      color: AppColors.success.withOpacity(0.4),
      offset: const Offset(0, 0),
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];
  
  /// Error glow
  static final List<BoxShadow> glowError = [
    BoxShadow(
      color: AppColors.error.withOpacity(0.4),
      offset: const Offset(0, 0),
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];
  
  // Helper methods
  
  /// Create custom shadow with specific parameters
  static List<BoxShadow> custom({
    required Color color,
    required Offset offset,
    required double blurRadius,
    double spreadRadius = 0,
  }) {
    return [
      BoxShadow(
        color: color,
        offset: offset,
        blurRadius: blurRadius,
        spreadRadius: spreadRadius,
      ),
    ];
  }
  
  /// Create colored shadow based on a color
  static List<BoxShadow> colored(Color color, {double opacity = 0.3}) {
    return [
      BoxShadow(
        color: color.withOpacity(opacity),
        offset: const Offset(0, 4),
        blurRadius: 12,
        spreadRadius: 0,
      ),
    ];
  }
  
  /// Create glow effect based on a color
  static List<BoxShadow> glow(Color color, {double opacity = 0.4, double blur = 20}) {
    return [
      BoxShadow(
        color: color.withOpacity(opacity),
        offset: const Offset(0, 0),
        blurRadius: blur,
        spreadRadius: 0,
      ),
    ];
  }
}
