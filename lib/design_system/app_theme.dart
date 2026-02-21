import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Premium Design System for "Bu Yıl Okuduğum Kitaplar"
/// A warm, book-lover focused design language

class AppTheme {
  // ═══════════════════════════════════════════════════════════════════════════
  // COLOR PALETTE
  // ═══════════════════════════════════════════════════════════════════════════
  
  // Primary - Warm Terracotta (evokes old book pages, warmth)
  static const Color primary = Color(0xFFD4714E);
  static const Color primaryLight = Color(0xFFE8956F);
  static const Color primaryDark = Color(0xFFB85A3A);
  static const Color primarySurface = Color(0xFFFFF5F0);
  
  // Secondary - Deep Forest Green (calm, focused reading)
  static const Color secondary = Color(0xFF2D5A4A);
  static const Color secondaryLight = Color(0xFF3D7A64);
  static const Color secondaryDark = Color(0xFF1D3A32);
  
  // Accent - Golden Amber (achievements, highlights)
  static const Color accent = Color(0xFFE5A84B);
  static const Color accentLight = Color(0xFFF5C86B);
  static const Color accentDark = Color(0xFFC5882B);
  
  // Semantic Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color warning = Color(0xFFFF9800);
  static const Color warningLight = Color(0xFFFFF3E0);
  static const Color error = Color(0xFFE53935);
  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color info = Color(0xFF2196F3);
  static const Color infoLight = Color(0xFFE3F2FD);
  
  // Status Colors (for book states)
  static const Color statusToRead = Color(0xFF9E9E9E);
  static const Color statusReading = Color(0xFF2196F3);
  static const Color statusFinished = Color(0xFF4CAF50);
  static const Color statusAbandoned = Color(0xFFE53935);
  
  // Neutral Palette - Light Mode
  static const Color white = Color(0xFFFFFFFF);
  static const Color cream = Color(0xFFFAF8F5);
  static const Color warmGray50 = Color(0xFFF9F7F4);
  static const Color warmGray100 = Color(0xFFF3F0EB);
  static const Color warmGray200 = Color(0xFFE8E4DD);
  static const Color warmGray300 = Color(0xFFD4CFC6);
  static const Color warmGray400 = Color(0xFFADA89F);
  static const Color warmGray500 = Color(0xFF8A857C);
  static const Color warmGray600 = Color(0xFF6B665E);
  static const Color warmGray700 = Color(0xFF4D4943);
  static const Color warmGray800 = Color(0xFF33302B);
  static const Color warmGray900 = Color(0xFF1A1816);
  
  // Dark Mode Colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkBg = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkSurfaceElevated = Color(0xFF2C2C2C);
  static const Color darkSurfaceHighest = Color(0xFF383838);
  
  // Amber Colors (for streaks, achievements)
  static const Color amber300 = Color(0xFFFCD34D);
  static const Color amber500 = Color(0xFFF59E0B);
  static const Color amber600 = Color(0xFFD97706);
  
  // ═══════════════════════════════════════════════════════════════════════════
  // GRADIENTS
  // ═══════════════════════════════════════════════════════════════════════════
  
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFD4714E), Color(0xFFE8956F)],
  );
  
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFD4714E), Color(0xFFE5A84B)],
  );
  
  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4CAF50), Color(0xFF81C784)],
  );
  
  static const LinearGradient readingGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2D5A4A), Color(0xFF3D7A64)],
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFFFFF), Color(0xFFFAF8F5)],
  );
  
  static const LinearGradient darkCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2C2C2C), Color(0xFF1E1E1E)],
  );
  
  // ═══════════════════════════════════════════════════════════════════════════
  // TYPOGRAPHY
  // ═══════════════════════════════════════════════════════════════════════════
  
  // Display - For hero numbers and big statements
  static const TextStyle displayLarge = TextStyle(
    fontSize: 56,
    fontWeight: FontWeight.w700,
    height: 1.1,
    letterSpacing: -1.5,
  );
  
  static const TextStyle displayMedium = TextStyle(
    fontSize: 44,
    fontWeight: FontWeight.w700,
    height: 1.1,
    letterSpacing: -1,
  );
  
  static const TextStyle displaySmall = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: -0.5,
  );
  
  // Headlines
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    height: 1.3,
    letterSpacing: -0.3,
  );
  
  static const TextStyle headlineMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.3,
    letterSpacing: -0.2,
  );
  
  static const TextStyle headlineSmall = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );
  
  // Titles
  static const TextStyle titleLarge = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );
  
  static const TextStyle titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );
  
  static const TextStyle titleSmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );
  
  // Body
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );
  
  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );
  
  // Labels
  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.3,
    letterSpacing: 0.1,
  );
  
  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.3,
    letterSpacing: 0.2,
  );
  
  static const TextStyle labelSmall = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 1.3,
    letterSpacing: 0.3,
  );
  
  // Special - For stats and numbers
  static const TextStyle statNumber = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.w700,
    height: 1.0,
    letterSpacing: -1,
  );
  
  static const TextStyle statLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.3,
    letterSpacing: 0.5,
  );
  
  // ═══════════════════════════════════════════════════════════════════════════
  // SPACING
  // ═══════════════════════════════════════════════════════════════════════════
  
  static const double space2 = 2;
  static const double space4 = 4;
  static const double space6 = 6;
  static const double space8 = 8;
  static const double space10 = 10;
  static const double space12 = 12;
  static const double space14 = 14;
  static const double space16 = 16;
  static const double space20 = 20;
  static const double space24 = 24;
  static const double space32 = 32;
  static const double space40 = 40;
  static const double space48 = 48;
  static const double space56 = 56;
  static const double space64 = 64;
  static const double space80 = 80;
  
  // Screen padding
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(horizontal: 20);
  static const EdgeInsets screenPaddingAll = EdgeInsets.all(20);
  
  // ═══════════════════════════════════════════════════════════════════════════
  // BORDER RADIUS
  // ═══════════════════════════════════════════════════════════════════════════
  
  static const double radiusXs = 4;
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 20;
  static const double radiusXxl = 24;
  static const double radiusFull = 999;
  
  // Component-specific
  static const double radiusCard = 20;
  static const double radiusButton = 12;
  static const double radiusInput = 12;
  static const double radiusChip = 20;
  static const double radiusBottomSheet = 28;
  
  // ═══════════════════════════════════════════════════════════════════════════
  // SHADOWS
  // ═══════════════════════════════════════════════════════════════════════════
  
  static List<BoxShadow> shadowSm = [
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];
  
  static List<BoxShadow> shadowMd = [
    BoxShadow(
      color: Colors.black.withOpacity(0.06),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];
  
  static List<BoxShadow> shadowLg = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];
  
  static List<BoxShadow> shadowXl = [
    BoxShadow(
      color: Colors.black.withOpacity(0.12),
      blurRadius: 32,
      offset: const Offset(0, 12),
    ),
  ];
  
  static List<BoxShadow> shadowPrimary = [
    BoxShadow(
      color: primary.withOpacity(0.3),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];
  
  static List<BoxShadow> shadowBook = [
    BoxShadow(
      color: Colors.black.withOpacity(0.15),
      blurRadius: 12,
      offset: const Offset(4, 4),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];
  
  // ═══════════════════════════════════════════════════════════════════════════
  // COMPONENT SIZES
  // ═══════════════════════════════════════════════════════════════════════════
  
  // Book covers
  static const double bookCoverTinyW = 40;
  static const double bookCoverTinyH = 60;
  static const double bookCoverSmallW = 56;
  static const double bookCoverSmallH = 84;
  static const double bookCoverMediumW = 80;
  static const double bookCoverMediumH = 120;
  static const double bookCoverLargeW = 120;
  static const double bookCoverLargeH = 180;
  static const double bookCoverXLargeW = 160;
  static const double bookCoverXLargeH = 240;
  
  // Buttons
  static const double buttonHeightSm = 36;
  static const double buttonHeightMd = 48;
  static const double buttonHeightLg = 56;
  
  // Icons
  static const double iconXs = 16;
  static const double iconSm = 20;
  static const double iconMd = 24;
  static const double iconLg = 32;
  static const double iconXl = 48;
  
  // Bottom nav
  static const double bottomNavHeight = 80;
  
  // ═══════════════════════════════════════════════════════════════════════════
  // ANIMATION DURATIONS
  // ═══════════════════════════════════════════════════════════════════════════
  
  static const Duration durationFast = Duration(milliseconds: 150);
  static const Duration durationMedium = Duration(milliseconds: 300);
  static const Duration durationSlow = Duration(milliseconds: 500);
  static const Duration durationVerySlow = Duration(milliseconds: 800);
  
  // ═══════════════════════════════════════════════════════════════════════════
  // THEME DATA
  // ═══════════════════════════════════════════════════════════════════════════
  
  static ThemeData lightTheme({Color? primaryColor, Color? secondaryColor, Color? accentColor}) {
    final effectivePrimary = primaryColor ?? primary;
    final effectiveSecondary = secondaryColor ?? secondary;
    final effectiveAccent = accentColor ?? accent;
    
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: _lightColorScheme(primaryColor: effectivePrimary, secondaryColor: effectiveSecondary, accentColor: effectiveAccent),
      scaffoldBackgroundColor: cream,
      
      // AppBar
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        centerTitle: false,
        titleTextStyle: headlineMedium.copyWith(color: warmGray900),
        iconTheme: const IconThemeData(color: warmGray900),
      ),
      
      // Cards
      cardTheme: CardThemeData(
        elevation: 0,
        color: white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
      ),
      
      // Buttons
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: white,
          minimumSize: const Size(0, buttonHeightMd),
          padding: const EdgeInsets.symmetric(horizontal: space24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
          textStyle: labelLarge,
        ),
      ),
      
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          minimumSize: const Size(0, buttonHeightMd),
          padding: const EdgeInsets.symmetric(horizontal: space24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
          side: const BorderSide(color: primary, width: 1.5),
          textStyle: labelLarge,
        ),
      ),
      
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          minimumSize: const Size(0, buttonHeightMd),
          padding: const EdgeInsets.symmetric(horizontal: space16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
          textStyle: labelLarge,
        ),
      ),
      
      // Input
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: warmGray100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: const BorderSide(color: error, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: space16,
          vertical: space16,
        ),
        hintStyle: bodyMedium.copyWith(color: warmGray400),
        labelStyle: bodyMedium.copyWith(color: warmGray600),
      ),
      
      // Bottom Navigation
      navigationBarTheme: NavigationBarThemeData(
        height: bottomNavHeight,
        backgroundColor: white,
        surfaceTintColor: Colors.transparent,
        indicatorColor: primarySurface,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: primary, size: iconMd);
          }
          return IconThemeData(color: warmGray400, size: iconMd);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return labelSmall.copyWith(color: primary, fontWeight: FontWeight.w600);
          }
          return labelSmall.copyWith(color: warmGray400);
        }),
      ),
      
      // Chip
      chipTheme: ChipThemeData(
        backgroundColor: warmGray100,
        selectedColor: primarySurface,
        labelStyle: labelMedium,
        padding: const EdgeInsets.symmetric(horizontal: space12, vertical: space8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusChip),
        ),
      ),
      
      // Dialog
      dialogTheme: DialogThemeData(
        backgroundColor: white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusXxl),
        ),
      ),
      
      // Bottom Sheet
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: white,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(radiusBottomSheet),
          ),
        ),
      ),
      
      // Divider
      dividerTheme: const DividerThemeData(
        color: warmGray200,
        thickness: 1,
        space: space16,
      ),
      
      // Text Theme
      textTheme: TextTheme(
        displayLarge: displayLarge.copyWith(color: warmGray900),
        displayMedium: displayMedium.copyWith(color: warmGray900),
        displaySmall: displaySmall.copyWith(color: warmGray900),
        headlineLarge: headlineLarge.copyWith(color: warmGray900),
        headlineMedium: headlineMedium.copyWith(color: warmGray900),
        headlineSmall: headlineSmall.copyWith(color: warmGray900),
        titleLarge: titleLarge.copyWith(color: warmGray900),
        titleMedium: titleMedium.copyWith(color: warmGray900),
        titleSmall: titleSmall.copyWith(color: warmGray900),
        bodyLarge: bodyLarge.copyWith(color: warmGray800),
        bodyMedium: bodyMedium.copyWith(color: warmGray700),
        bodySmall: bodySmall.copyWith(color: warmGray600),
        labelLarge: labelLarge.copyWith(color: warmGray900),
        labelMedium: labelMedium.copyWith(color: warmGray700),
        labelSmall: labelSmall.copyWith(color: warmGray600),
      ),
    );
  }
  
  static ThemeData darkTheme({Color? primaryColor, Color? secondaryColor, Color? accentColor}) {
    final effectivePrimary = primaryColor ?? primary;
    final effectiveSecondary = secondaryColor ?? secondary;
    final effectiveAccent = accentColor ?? accent;
    final effectivePrimaryLight = Color.lerp(effectivePrimary, Colors.white, 0.3)!;
    
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: _darkColorScheme(primaryColor: effectivePrimary, secondaryColor: effectiveSecondary, accentColor: effectiveAccent),
      scaffoldBackgroundColor: darkBg,
      
      // AppBar
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        centerTitle: false,
        titleTextStyle: headlineMedium.copyWith(color: white),
        iconTheme: const IconThemeData(color: white),
      ),
      
      // Cards
      cardTheme: CardThemeData(
        elevation: 0,
        color: darkSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
      ),
      
      // Buttons
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primaryLight,
          foregroundColor: warmGray900,
          minimumSize: const Size(0, buttonHeightMd),
          padding: const EdgeInsets.symmetric(horizontal: space24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
          textStyle: labelLarge,
        ),
      ),
      
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryLight,
          minimumSize: const Size(0, buttonHeightMd),
          padding: const EdgeInsets.symmetric(horizontal: space24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
          side: const BorderSide(color: primaryLight, width: 1.5),
          textStyle: labelLarge,
        ),
      ),
      
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryLight,
          minimumSize: const Size(0, buttonHeightMd),
          padding: const EdgeInsets.symmetric(horizontal: space16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
          textStyle: labelLarge,
        ),
      ),
      
      // Input
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkSurfaceElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: const BorderSide(color: primaryLight, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: const BorderSide(color: error, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: space16,
          vertical: space16,
        ),
        hintStyle: bodyMedium.copyWith(color: warmGray500),
        labelStyle: bodyMedium.copyWith(color: warmGray400),
      ),
      
      // Bottom Navigation
      navigationBarTheme: NavigationBarThemeData(
        height: bottomNavHeight,
        backgroundColor: darkSurface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: primaryDark.withOpacity(0.3),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: primaryLight, size: iconMd);
          }
          return IconThemeData(color: warmGray500, size: iconMd);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return labelSmall.copyWith(color: primaryLight, fontWeight: FontWeight.w600);
          }
          return labelSmall.copyWith(color: warmGray500);
        }),
      ),
      
      // Chip
      chipTheme: ChipThemeData(
        backgroundColor: darkSurfaceElevated,
        selectedColor: primaryDark.withOpacity(0.3),
        labelStyle: labelMedium.copyWith(color: white),
        padding: const EdgeInsets.symmetric(horizontal: space12, vertical: space8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusChip),
        ),
      ),
      
      // Dialog
      dialogTheme: DialogThemeData(
        backgroundColor: darkSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusXxl),
        ),
      ),
      
      // Bottom Sheet
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: darkSurface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(radiusBottomSheet),
          ),
        ),
      ),
      
      // Divider
      dividerTheme: DividerThemeData(
        color: warmGray700.withOpacity(0.5),
        thickness: 1,
        space: space16,
      ),
      
      // Text Theme
      textTheme: TextTheme(
        displayLarge: displayLarge.copyWith(color: white),
        displayMedium: displayMedium.copyWith(color: white),
        displaySmall: displaySmall.copyWith(color: white),
        headlineLarge: headlineLarge.copyWith(color: white),
        headlineMedium: headlineMedium.copyWith(color: white),
        headlineSmall: headlineSmall.copyWith(color: white),
        titleLarge: titleLarge.copyWith(color: white),
        titleMedium: titleMedium.copyWith(color: white),
        titleSmall: titleSmall.copyWith(color: white),
        bodyLarge: bodyLarge.copyWith(color: warmGray200),
        bodyMedium: bodyMedium.copyWith(color: warmGray300),
        bodySmall: bodySmall.copyWith(color: warmGray400),
        labelLarge: labelLarge.copyWith(color: white),
        labelMedium: labelMedium.copyWith(color: warmGray300),
        labelSmall: labelSmall.copyWith(color: warmGray400),
      ),
    );
  }
  
  static ColorScheme _lightColorScheme({Color? primaryColor, Color? secondaryColor, Color? accentColor}) {
    final effectivePrimary = primaryColor ?? primary;
    final effectiveSecondary = secondaryColor ?? secondary;
    final effectiveAccent = accentColor ?? accent;
    
    return ColorScheme.light(
      primary: effectivePrimary,
      onPrimary: white,
      primaryContainer: Color.lerp(effectivePrimary, white, 0.85)!,
      onPrimaryContainer: Color.lerp(effectivePrimary, Colors.black, 0.3)!,
      secondary: effectiveSecondary,
      onSecondary: white,
      secondaryContainer: Color.lerp(effectiveSecondary, white, 0.85)!,
      onSecondaryContainer: Color.lerp(effectiveSecondary, Colors.black, 0.3)!,
      tertiary: effectiveAccent,
      onTertiary: white,
      tertiaryContainer: Color.lerp(effectiveAccent, white, 0.85)!,
      onTertiaryContainer: Color.lerp(effectiveAccent, Colors.black, 0.3)!,
      error: error,
      onError: white,
      errorContainer: errorLight,
      onErrorContainer: error,
      surface: white,
      onSurface: warmGray900,
      surfaceContainerHighest: warmGray100,
      onSurfaceVariant: warmGray600,
      outline: warmGray300,
      outlineVariant: warmGray200,
    );
  }
  
  static ColorScheme _darkColorScheme({Color? primaryColor, Color? secondaryColor, Color? accentColor}) {
    final effectivePrimary = primaryColor ?? primary;
    final effectiveSecondary = secondaryColor ?? secondary;
    final effectiveAccent = accentColor ?? accent;
    final effectivePrimaryLight = Color.lerp(effectivePrimary, Colors.white, 0.3)!;
    final effectiveSecondaryLight = Color.lerp(effectiveSecondary, Colors.white, 0.3)!;
    final effectiveAccentLight = Color.lerp(effectiveAccent, Colors.white, 0.3)!;
    
    return ColorScheme.dark(
      primary: effectivePrimaryLight,
      onPrimary: warmGray900,
      primaryContainer: Color.lerp(effectivePrimary, Colors.black, 0.3)!,
      onPrimaryContainer: effectivePrimaryLight,
      secondary: effectiveSecondaryLight,
      onSecondary: warmGray900,
      secondaryContainer: Color.lerp(effectiveSecondary, Colors.black, 0.3)!,
      onSecondaryContainer: effectiveSecondaryLight,
      tertiary: effectiveAccentLight,
      onTertiary: warmGray900,
      tertiaryContainer: Color.lerp(effectiveAccent, Colors.black, 0.3)!,
      onTertiaryContainer: effectiveAccentLight,
      error: const Color(0xFFFF6B6B),
      onError: warmGray900,
      errorContainer: const Color(0xFF5C1A1A),
      onErrorContainer: const Color(0xFFFF6B6B),
      surface: darkSurface,
      onSurface: white,
      surfaceContainerHighest: darkSurfaceHighest,
      onSurfaceVariant: warmGray400,
      outline: warmGray600,
      outlineVariant: warmGray700,
    );
  }
}
