import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'generated/l10n/app_localizations.dart';
import 'screens/main_screen_new.dart';
import 'screens/onboarding/onboarding_screen_new.dart';
import 'screens/language_selection_screen.dart';
import 'providers/settings_provider.dart';
import 'providers/theme_provider.dart';
import 'data/repositories/entitlement_repository.dart';
import 'design_system/app_theme.dart';
import 'services/remote_config_service.dart';
import 'services/device_service.dart';
import 'services/ad_service.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Device ID first (needed for RevenueCat)
  try {
    await DeviceService.instance.getDeviceId();
  } catch (e) {
    print('DeviceService initialization failed: $e');
  }
  
  // Initialize Firebase (optional - will fail gracefully if not configured)
  try {
    if (kIsWeb) {
      // Firebase on web requires options, skip for now if not provided
      // If you have a firebase_options.dart, you should use it here
      print('Firebase initialization skipped on web - missing options');
    } else {
      await Firebase.initializeApp();
      // Initialize push notifications after Firebase
      await NotificationService.instance.initialize();
    }
  } catch (e) {
    print('Firebase initialization failed: $e');
    // App continues without Firebase features
  }
  
  // Initialize Remote Config
  try {
    await RemoteConfigService.instance.initialize();
  } catch (e) {
    print('RemoteConfig initialization failed: $e');
  }
  
  // Initialize RevenueCat with device ID
  try {
    final config = RemoteConfigService.instance.config;
    // Get platform-specific RevenueCat API key
    String revenueCatKey;
    if (kIsWeb) {
      revenueCatKey = config.revenueCatApiKeyIOS; // Web usually uses iOS or a specific key
    } else {
      revenueCatKey = Platform.isIOS 
          ? config.revenueCatApiKeyIOS 
          : config.revenueCatApiKeyAndroid;
    }
    
    final entitlementRepo = EntitlementRepository();
    await entitlementRepo.initialize(revenueCatKey);
  } catch (e) {
    print('RevenueCat initialization failed: $e');
  }
  
  // Initialize AdMob
  try {
    if (!kIsWeb) {
      await AdService.instance.initialize();
      // Preload interstitial ad
      AdService.instance.loadInterstitialAd();
    }
  } catch (e) {
    print('AdMob initialization failed: $e');
  }
  
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(settingsProvider);
    // Watch theme preset at top level for proper reactivity
    final themePreset = ref.watch(themePresetProvider);
    
    return settingsAsync.when(
      data: (settings) {
        // Automatic language detection based on device locale
        String locale = settings?.locale ?? _getDeviceLocale();
        final theme = settings?.theme ?? 'light';
        
        // Set system UI overlay style based on theme
        SystemChrome.setSystemUIOverlayStyle(
          theme == 'light'
              ? SystemUiOverlayStyle.dark.copyWith(
                  statusBarColor: Colors.transparent,
                  systemNavigationBarColor: AppTheme.white,
                )
              : SystemUiOverlayStyle.light.copyWith(
                  statusBarColor: Colors.transparent,
                  systemNavigationBarColor: AppTheme.darkSurface,
                ),
        );
        
        return MaterialApp(
          title: 'Bu Yıl Okuduğum Kitaplar',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(
            primaryColor: themePreset.primaryColor,
            secondaryColor: themePreset.secondaryColor,
            accentColor: themePreset.accentColor,
          ),
          darkTheme: AppTheme.darkTheme(
            primaryColor: themePreset.primaryColor,
            secondaryColor: themePreset.secondaryColor,
            accentColor: themePreset.accentColor,
          ),
          themeMode: theme == 'dark' ? ThemeMode.dark : ThemeMode.light,
          locale: Locale(locale),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en'),
            Locale('tr'),
            Locale('es'),
            Locale('fr'),
            Locale('ru'),
            Locale('zh'),
          ],
          home: const _InitialScreen(),
        );
      },
      loading: () => const MaterialApp(
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      ),
      error: (error, stack) => MaterialApp(
        home: Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 48),
                const SizedBox(height: 16),
                Text('Error loading settings: $error'),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () => ref.invalidate(settingsProvider),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getDeviceLocale() {
    // Get device locale and check if it's supported
    final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    const supportedLocales = ['en', 'tr', 'es', 'fr', 'ru', 'zh'];
    
    // Return device locale if supported, otherwise default to Turkish
    return supportedLocales.contains(deviceLocale) ? deviceLocale : 'tr';
  }
}

class _InitialScreen extends StatefulWidget {
  const _InitialScreen();

  @override
  State<_InitialScreen> createState() => _InitialScreenState();
}

class _InitialScreenState extends State<_InitialScreen> {
  bool? _languageSelected;
  bool? _onboardingComplete;

  @override
  void initState() {
    super.initState();
    _checkInitialState();
  }

  Future<void> _checkInitialState() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _languageSelected = prefs.getBool('language_selected') ?? false;
      _onboardingComplete = prefs.getBool('onboarding_complete') ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_languageSelected == null || _onboardingComplete == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // First show language selection if not done
    if (!_languageSelected!) {
      return LanguageSelectionScreen(
        onLanguageSelected: () {
          setState(() => _languageSelected = true);
        },
      );
    }

    // Then show onboarding if not complete
    if (!_onboardingComplete!) {
      return const OnboardingScreenNew();
    }

    // Finally show main screen
    return const MainScreenNew();
  }
}
