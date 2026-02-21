import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../generated/l10n/app_localizations.dart';
import '../../providers/settings_provider.dart';
import '../../providers/premium_provider.dart';
import '../../providers/books_provider.dart';
import '../../data/models/settings_model.dart';
import '../../design_system/app_theme.dart';
import '../../widgets/components/app_button.dart';
import '../../services/export_service.dart';
import '../../services/pdf_export_service.dart';
import '../paywall_screen_new.dart';
import '../../providers/backup_provider.dart';
import '../../utils/premium_limits.dart';
import '../../providers/theme_provider.dart';
import '../../design_system/theme_presets.dart';
import '../onboarding/onboarding_screen_new.dart';

class SettingsScreenNew extends ConsumerWidget {
  const SettingsScreenNew({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final settingsAsync = ref.watch(settingsProvider);
    final hasPremium = ref.watch(premiumStatusProvider);

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 80,
            floating: true,
            pinned: false,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Text(
                    l10n.settings,
                    style: AppTheme.headlineMedium.copyWith(
                      color: isDark ? AppTheme.white : AppTheme.warmGray900,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Content
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: settingsAsync.when(
              data: (settings) => SliverList(
                delegate: SliverChildListDelegate([
                  const SizedBox(height: AppTheme.space8),

                  // Premium Card
                  if (!hasPremium)
                    _PremiumCard(
                      l10n: l10n,
                      isDark: isDark,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const PaywallScreenNew()),
                      ),
                    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1, end: 0),

                  if (!hasPremium) const SizedBox(height: AppTheme.space24),

                  // Reading Goal Section
                  _SectionHeader(title: l10n.readingGoal, isDark: isDark),
                  const SizedBox(height: AppTheme.space12),
                  _GoalCard(
                    currentGoal: settings?.yearlyGoal ?? 24,
                    onGoalChanged: (goal) {
                      ref.read(settingsActionsProvider).updateYearlyGoal(goal);
                    },
                    l10n: l10n,
                    isDark: isDark,
                  ).animate(delay: 100.ms).fadeIn(duration: 400.ms),

                  const SizedBox(height: AppTheme.space24),

                  // Appearance Section
                  _SectionHeader(title: l10n.appearance, isDark: isDark),
                  const SizedBox(height: AppTheme.space12),
                  _SettingsCard(
                    children: [
                      _SettingsTile(
                        icon: Icons.dark_mode_rounded,
                        title: l10n.theme,
                        subtitle: settings?.theme == 'dark' ? l10n.dark : l10n.light,
                        trailing: _ThemeToggle(
                          isDarkMode: settings?.theme == 'dark',
                          onChanged: (isDarkMode) {
                            ref.read(settingsActionsProvider).updateTheme(
                              isDarkMode ? 'dark' : 'light',
                            );
                          },
                        ),
                        isDark: isDark,
                      ),
                      const Divider(height: 1),
                      _SettingsTile(
                        icon: Icons.language_rounded,
                        title: l10n.language,
                        subtitle: _getLanguageName(settings?.locale ?? 'en'),
                        onTap: () => _showLanguageSheet(context, ref, settings?.locale ?? 'en', l10n, isDark),
                        isDark: isDark,
                      ),
                      const Divider(height: 1),
                      _SettingsTile(
                        icon: Icons.palette_rounded,
                        title: l10n.colorTheme,
                        subtitle: ref.watch(themePresetProvider).getLocalizedName(Localizations.localeOf(context).languageCode),
                        onTap: () => _showThemeSheet(context, ref, l10n, isDark, hasPremium),
                        isDark: isDark,
                        isPremium: !hasPremium,
                      ),
                    ],
                    isDark: isDark,
                  ).animate(delay: 150.ms).fadeIn(duration: 400.ms),

                  const SizedBox(height: AppTheme.space24),

                  // Data Section
                  _SectionHeader(title: l10n.data, isDark: isDark),
                  const SizedBox(height: AppTheme.space12),
                  _SettingsCard(
                    children: [
                      _SettingsTile(
                        icon: Icons.download_rounded,
                        title: l10n.exportData,
                        subtitle: l10n.exportDataSubtitle,
                        onTap: () => _showExportOptions(context, l10n, isDark),
                        isDark: isDark,
                      ),
                      const Divider(height: 1),
                      _SettingsTile(
                        icon: Icons.backup_rounded,
                        title: l10n.backupData,
                        subtitle: l10n.backupDataSubtitle,
                        onTap: () => _showBackupOptions(context, ref, l10n, isDark, hasPremium),
                        isDark: isDark,
                        isPremium: !hasPremium,
                      ),
                    ],
                    isDark: isDark,
                  ).animate(delay: 200.ms).fadeIn(duration: 400.ms),

                  const SizedBox(height: AppTheme.space24),

                  // About Section
                  _SectionHeader(title: l10n.aboutApp, isDark: isDark),
                  const SizedBox(height: AppTheme.space12),
                  _SettingsCard(
                    children: [
                      _SettingsTile(
                        icon: Icons.star_rounded,
                        title: l10n.rateApp,
                        onTap: () => _rateApp(context, l10n),
                        isDark: isDark,
                      ),
                      const Divider(height: 1),
                      _SettingsTile(
                        icon: Icons.share_rounded,
                        title: l10n.shareWithFriends,
                        onTap: () => _shareApp(context, l10n),
                        isDark: isDark,
                      ),
                      const Divider(height: 1),
                      _SettingsTile(
                        icon: Icons.mail_rounded,
                        title: l10n.feedback,
                        onTap: () => _sendFeedback(context, l10n),
                        isDark: isDark,
                      ),
                      const Divider(height: 1),
                      _SettingsTile(
                        icon: Icons.info_rounded,
                        title: l10n.version,
                        subtitle: '1.0.0',
                        isDark: isDark,
                      ),
                      const Divider(height: 1),
                      _SettingsTile(
                        icon: Icons.play_circle_outline_rounded,
                        title: l10n.tutorial,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const OnboardingScreenNew()),
                        ),
                        isDark: isDark,
                      ),
                      const Divider(height: 1),
                      _SettingsTile(
                        icon: Icons.description_rounded,
                        title: l10n.terms,
                        onTap: () => _openUrl('https://booksthisyear.com/terms.php?lang=${settings?.locale ?? 'en'}'),
                        isDark: isDark,
                      ),
                      const Divider(height: 1),
                      _SettingsTile(
                        icon: Icons.privacy_tip_rounded,
                        title: l10n.privacy,
                        onTap: () => _openUrl('https://booksthisyear.com/privacy.php?lang=${settings?.locale ?? 'en'}'),
                        isDark: isDark,
                      ),
                    ],
                    isDark: isDark,
                  ).animate(delay: 250.ms).fadeIn(duration: 400.ms),

                  const SizedBox(height: AppTheme.space40),
                ]),
              ),
              loading: () => SliverFillRemaining(
                child: Center(
                  child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary),
                ),
              ),
              error: (_, __) => SliverFillRemaining(
                child: Center(child: Text(l10n.settingsLoadError)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getLanguageName(String locale) {
    switch (locale) {
      case 'tr':
        return 'Türkçe';
      case 'en':
        return 'English';
      case 'es':
        return 'Español';
      case 'fr':
        return 'Français';
      case 'ru':
        return 'Русский';
      case 'zh':
        return '中文';
      default:
        return 'English';
    }
  }

  void _showLanguageSheet(BuildContext context, WidgetRef ref, String currentLocale, AppLocalizations l10n, bool isDark) {
    final languages = [
      ('tr', 'Türkçe', '🇹🇷'),
      ('en', 'English', '🇬🇧'),
      ('es', 'Español', '🇪🇸'),
      ('fr', 'Français', '🇫🇷'),
      ('ru', 'Русский', '🇷🇺'),
      ('zh', '中文', '🇨🇳'),
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppTheme.radiusBottomSheet),
        ),
      ),
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTheme.space20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.space20),
              Text(
                l10n.language,
                style: AppTheme.titleLarge.copyWith(
                  color: isDark ? AppTheme.white : AppTheme.warmGray900,
                ),
              ),
              const SizedBox(height: AppTheme.space16),
              ...languages.map((lang) => _LanguageOption(
                code: lang.$1,
                name: lang.$2,
                flag: lang.$3,
                isSelected: currentLocale == lang.$1,
                onTap: () {
                  ref.read(settingsActionsProvider).updateLocale(lang.$1);
                  Navigator.pop(context);
                },
                isDark: isDark,
              )),
            ],
          ),
        ),
      ),
    );
  }

  void _showThemeSheet(BuildContext context, WidgetRef ref, AppLocalizations l10n, bool isDark, bool hasPremium) {
    final currentPresetId = ref.read(themePresetIdProvider);
    
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppTheme.radiusBottomSheet),
        ),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.space20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.space20),
              Text(
                l10n.colorTheme,
                style: AppTheme.titleLarge.copyWith(
                  color: isDark ? AppTheme.white : AppTheme.warmGray900,
                ),
              ),
              const SizedBox(height: AppTheme.space16),
              Wrap(
                spacing: AppTheme.space12,
                runSpacing: AppTheme.space12,
                children: ThemePresets.presets.map((preset) {
                  final isSelected = preset.id == currentPresetId;
                  final isLocked = preset.isPremium && !hasPremium;
                  
                  return GestureDetector(
                    onTap: () {
                      if (isLocked) {
                        Navigator.pop(sheetContext);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const PaywallScreenNew()),
                        );
                        return;
                      }
                      ref.read(themePresetIdProvider.notifier).setPreset(preset.id);
                      Navigator.pop(sheetContext);
                    },
                    child: Container(
                      width: 80,
                      padding: const EdgeInsets.all(AppTheme.space12),
                      decoration: BoxDecoration(
                        color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray50,
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                        border: isSelected
                            ? Border.all(color: preset.primaryColor, width: 2)
                            : null,
                      ),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  gradient: preset.heroGradient,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              if (isLocked)
                                Positioned(
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: const BoxDecoration(
                                      color: Colors.amber,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.lock,
                                      size: 12,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              if (isSelected)
                                Positioned(
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: preset.primaryColor,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.check,
                                      size: 12,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: AppTheme.space8),
                          Text(
                            preset.getLocalizedName(Localizations.localeOf(context).languageCode),
                            style: AppTheme.labelSmall.copyWith(
                              color: isDark ? AppTheme.warmGray300 : AppTheme.warmGray700,
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showExportOptions(BuildContext context, AppLocalizations l10n, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppTheme.radiusBottomSheet),
        ),
      ),
      builder: (sheetContext) => Consumer(
        builder: (context, ref, child) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.space20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: AppTheme.space20),
                Text(
                  l10n.exportData,
                  style: AppTheme.titleLarge.copyWith(
                    color: isDark ? AppTheme.white : AppTheme.warmGray900,
                  ),
                ),
                const SizedBox(height: AppTheme.space16),
                _ExportOption(
                  icon: Icons.table_chart_rounded,
                  title: 'CSV',
                  subtitle: l10n.excelCompatible,
                  onTap: () async {
                    Navigator.pop(sheetContext);
                    await _exportToCSV(context, ref, l10n);
                  },
                  isDark: isDark,
                ),
                const SizedBox(height: AppTheme.space12),
                _ExportOption(
                  icon: Icons.picture_as_pdf_rounded,
                  title: 'PDF',
                  subtitle: l10n.printableReport,
                  onTap: () async {
                    Navigator.pop(sheetContext);
                    await _exportToPDF(context, ref, l10n);
                  },
                  isDark: isDark,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _exportToCSV(BuildContext context, WidgetRef ref, AppLocalizations l10n) async {
    try {
      final booksAsync = await ref.read(booksProvider.future);
      final exportService = ExportService();
      final filePath = await exportService.exportToCSV(booksAsync);
      await exportService.shareCSV(filePath);
      
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.csvCreated),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.exportError}: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _exportToPDF(BuildContext context, WidgetRef ref, AppLocalizations l10n) async {
    try {
      final booksAsync = await ref.read(booksProvider.future);
      final pdfService = PdfExportService();
      final filePath = await pdfService.exportToPdf(booksAsync);
      await Share.shareXFiles([XFile(filePath)], text: 'Kitap Listesi PDF');
      
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.pdfCreated),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.exportError}: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _rateApp(BuildContext context, AppLocalizations l10n) async {
    // TODO: Replace with actual app store URLs
    const androidUrl = 'https://play.google.com/store/apps/details?id=com.example.booksthisyear';
    const iosUrl = 'https://apps.apple.com/app/id123456789';
    
    // ...
    final url = Theme.of(context).platform == TargetPlatform.iOS ? iosUrl : androidUrl;
    
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.couldNotOpenStore),
              backgroundColor: Colors.orange,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.couldNotOpenStore),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }
  }

  void _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _shareApp(BuildContext context, AppLocalizations l10n) {
    Share.share(
      l10n.shareAppMessage,
      subject: l10n.shareAppSubject,
    );
  }

  void _sendFeedback(BuildContext context, AppLocalizations l10n) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'support@booksthisyear.com',
      query: 'subject=${l10n.feedbackEmailSubject}&body=${l10n.feedbackEmailBody}',
    );
    
    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.couldNotOpenEmail),
              backgroundColor: Colors.orange,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.couldNotOpenEmail),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }
  }

  void _showBackupOptions(BuildContext context, WidgetRef ref, AppLocalizations l10n, bool isDark, bool hasPremium) {
    // Check if premium
    if (!hasPremium) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PaywallScreenNew()),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppTheme.radiusBottomSheet),
        ),
      ),
      builder: (sheetContext) => Consumer(
        builder: (context, ref, child) {
          final lastBackupAsync = ref.watch(lastBackupProvider);
          
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.space20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTheme.space20),
                  Text(
                    l10n.backupData,
                    style: AppTheme.titleLarge.copyWith(
                      color: isDark ? AppTheme.white : AppTheme.warmGray900,
                    ),
                  ),
                  const SizedBox(height: AppTheme.space8),
                  lastBackupAsync.when(
                    data: (lastBackup) => Text(
                      lastBackup != null 
                          ? l10n.lastBackup(_formatDate(lastBackup))
                          : l10n.noBackupYet,
                      style: AppTheme.bodySmall.copyWith(
                        color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                      ),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                  const SizedBox(height: AppTheme.space16),
                  _BackupOption(
                    icon: Icons.cloud_upload_rounded,
                    title: l10n.backupNow,
                    subtitle: l10n.backupSubtitle,
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _performBackup(context, ref, l10n);
                    },
                    isDark: isDark,
                  ),
                  const SizedBox(height: AppTheme.space12),
                  _BackupOption(
                    icon: Icons.cloud_download_rounded,
                    title: l10n.restoreNow,
                    subtitle: l10n.restoreSubtitle,
                    onTap: () {
                      Navigator.pop(sheetContext);
                      // Use Future.delayed to ensure context is still valid
                      Future.delayed(const Duration(milliseconds: 100), () {
                        _performRestore(context, ref, l10n);
                      });
                    },
                    isDark: isDark,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}.${date.month}.${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _performBackup(BuildContext context, WidgetRef ref, AppLocalizations l10n) async {
    final navigator = Navigator.of(context);
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    final backupActions = ref.read(backupActionsProvider);
    
    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      print('_performBackup: Starting backup...');
      final result = await backupActions.backup();
      print('_performBackup: Backup result - success: ${result.success}, bookCount: ${result.bookCount}, error: ${result.error}');

      navigator.pop(); // Close loading dialog

      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text(
            result.success 
                ? l10n.booksBackedUp(result.bookCount ?? 0)
                : result.error ?? l10n.backupFailed,
          ),
          backgroundColor: result.success ? Colors.green : Colors.red,
        ),
      );
    } catch (e) {
      print('_performBackup: Exception - $e');
      navigator.pop(); // Close loading dialog
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text('${l10n.backupFailed}: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _performRestore(BuildContext context, WidgetRef ref, AppLocalizations l10n) async {
    if (!context.mounted) return;
    
    // Show loading snackbar
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    scaffoldMessenger.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Text(l10n.restoreSubtitle),
          ],
        ),
        duration: const Duration(seconds: 30),
      ),
    );

    final result = await ref.read(backupActionsProvider).restore();

    scaffoldMessenger.hideCurrentSnackBar();
    
    scaffoldMessenger.showSnackBar(
      SnackBar(
        content: Text(
          result.success 
              ? l10n.booksRestored(result.books?.length ?? 0)
              : result.error ?? l10n.restoreFailed,
        ),
        backgroundColor: result.success ? Colors.green : Colors.red,
      ),
    );
  }
}

class _BackupOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isDark;

  const _BackupOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space16),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray50,
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.space12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              ),
              child: Icon(icon, color: Theme.of(context).colorScheme.primary, size: 24),
            ),
            const SizedBox(width: AppTheme.space16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.titleSmall.copyWith(
                      color: isDark ? AppTheme.white : AppTheme.warmGray900,
                    ),
                  ),
                  const SizedBox(height: AppTheme.space4),
                  Text(
                    subtitle,
                    style: AppTheme.bodySmall.copyWith(
                      color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray400,
            ),
          ],
        ),
      ),
    );
  }
}

class _PremiumCard extends StatelessWidget {
  final AppLocalizations l10n;
  final bool isDark;
  final VoidCallback onTap;

  const _PremiumCard({
    required this.l10n,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space20),
        decoration: BoxDecoration(
          gradient: AppTheme.heroGradient,
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          boxShadow: AppTheme.shadowPrimary,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.space12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: const Icon(
                Icons.workspace_premium_rounded,
                color: Colors.white,
                size: 28,
              ),
            ),
            const SizedBox(width: AppTheme.space16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.upgradeToPremium,
                    style: AppTheme.titleMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppTheme.space4),
                  Text(
                    l10n.unlockAllFeatures,
                    style: AppTheme.bodySmall.copyWith(
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.white.withOpacity(0.8),
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final bool isDark;

  const _SectionHeader({required this.title, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTheme.labelLarge.copyWith(
        color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final int currentGoal;
  final Function(int) onGoalChanged;
  final AppLocalizations l10n;
  final bool isDark;

  const _GoalCard({
    required this.currentGoal,
    required this.onGoalChanged,
    required this.l10n,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.yearlyGoal,
                style: AppTheme.titleMedium.copyWith(
                  color: isDark ? AppTheme.white : AppTheme.warmGray900,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.space16,
                  vertical: AppTheme.space8,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                ),
                child: Text(
                  '$currentGoal ${l10n.books}',
                  style: AppTheme.labelLarge.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.space20),
          Row(
            children: [
              _GoalButton(
                icon: Icons.remove_rounded,
                onTap: () {
                  if (currentGoal > 1) {
                    HapticFeedback.lightImpact();
                    onGoalChanged(currentGoal - 1);
                  }
                },
                isDark: isDark,
              ),
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: Theme.of(context).colorScheme.primary,
                    inactiveTrackColor: isDark 
                        ? AppTheme.darkSurfaceElevated 
                        : AppTheme.warmGray200,
                    thumbColor: Theme.of(context).colorScheme.primary,
                    overlayColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                    trackHeight: 6,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
                  ),
                  child: Slider(
                    value: currentGoal.toDouble(),
                    min: 1,
                    max: 100,
                    onChanged: (value) {
                      onGoalChanged(value.round());
                    },
                  ),
                ),
              ),
              _GoalButton(
                icon: Icons.add_rounded,
                onTap: () {
                  if (currentGoal < 100) {
                    HapticFeedback.lightImpact();
                    onGoalChanged(currentGoal + 1);
                  }
                },
                isDark: isDark,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GoalButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isDark;

  const _GoalButton({
    required this.icon,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space10),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray100,
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        ),
        child: Icon(
          icon,
          size: 20,
          color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  final bool isDark;

  const _SettingsCard({required this.children, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(children: children),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isDark;
  final bool isPremium;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    required this.isDark,
    this.isPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.space10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              ),
              child: Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(width: AppTheme.space16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: AppTheme.bodyMedium.copyWith(
                          color: isDark ? AppTheme.white : AppTheme.warmGray900,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (isPremium) ...[
                        const SizedBox(width: AppTheme.space8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppTheme.space8,
                            vertical: AppTheme.space2,
                          ),
                          decoration: BoxDecoration(
                            gradient: AppTheme.heroGradient,
                            borderRadius: BorderRadius.circular(AppTheme.radiusXs),
                          ),
                          child: Text(
                            'PRO',
                            style: AppTheme.labelSmall.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 9,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: AppTheme.space2),
                    Text(
                      subtitle!,
                      style: AppTheme.bodySmall.copyWith(
                        color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null)
              trailing!
            else if (onTap != null)
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray400,
              ),
          ],
        ),
      ),
    );
  }
}

class _ThemeToggle extends StatelessWidget {
  final bool isDarkMode;
  final Function(bool) onChanged;

  const _ThemeToggle({
    required this.isDarkMode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onChanged(!isDarkMode);
      },
      child: AnimatedContainer(
        duration: AppTheme.durationFast,
        width: 52,
        height: 28,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: isDarkMode ? Theme.of(context).colorScheme.primary : AppTheme.warmGray300,
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
        ),
        child: AnimatedAlign(
          duration: AppTheme.durationFast,
          alignment: isDarkMode ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
              size: 14,
              color: isDarkMode ? Theme.of(context).colorScheme.primary : AppTheme.accent,
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  final String code;
  final String name;
  final String flag;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDark;

  const _LanguageOption({
    required this.code,
    required this.name,
    required this.flag,
    required this.isSelected,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.space16,
          vertical: AppTheme.space14,
        ),
        margin: const EdgeInsets.only(bottom: AppTheme.space8),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
              : (isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray50),
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          border: isSelected
              ? Border.all(color: Theme.of(context).colorScheme.primary.withOpacity(0.3))
              : null,
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 24)),
            const SizedBox(width: AppTheme.space12),
            Text(
              name,
              style: AppTheme.bodyMedium.copyWith(
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : (isDark ? AppTheme.warmGray300 : AppTheme.warmGray700),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
            const Spacer(),
            if (isSelected)
              Icon(
                Icons.check_rounded,
                size: 20,
                color: Theme.of(context).colorScheme.primary,
              ),
          ],
        ),
      ),
    );
  }
}

class _ExportOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isDark;

  const _ExportOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space16),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray50,
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.space10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              ),
              child: Icon(icon, size: 24, color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(width: AppTheme.space16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.titleSmall.copyWith(
                      color: isDark ? AppTheme.white : AppTheme.warmGray900,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: AppTheme.bodySmall.copyWith(
                      color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray400,
            ),
          ],
        ),
      ),
    );
  }
}
