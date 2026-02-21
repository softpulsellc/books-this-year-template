import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../design_system/app_theme.dart';
import '../providers/settings_provider.dart';

class LanguageSelectionScreen extends ConsumerWidget {
  final VoidCallback onLanguageSelected;

  const LanguageSelectionScreen({
    super.key,
    required this.onLanguageSelected,
  });

  static const languages = [
    ('en', 'English', '🇬🇧'),
    ('tr', 'Türkçe', '🇹🇷'),
    ('es', 'Español', '🇪🇸'),
    ('fr', 'Français', '🇫🇷'),
    ('ru', 'Русский', '🇷🇺'),
    ('zh', '中文', '🇨🇳'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.space24),
          child: Column(
            children: [
              const SizedBox(height: AppTheme.space32),
              // App Icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: AppTheme.shadowMd,
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  size: 40,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: AppTheme.space16),
              // Title
              Text(
                'Select Language',
                style: AppTheme.titleLarge.copyWith(
                  color: AppTheme.warmGray900,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppTheme.space4),
              Text(
                'Choose your preferred language',
                style: AppTheme.bodySmall.copyWith(
                  color: AppTheme.warmGray600,
                ),
              ),
              const SizedBox(height: AppTheme.space24),
              // Language Grid - 2 columns
              Expanded(
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.4,
                  ),
                  itemCount: languages.length,
                  itemBuilder: (context, index) {
                    final lang = languages[index];
                    return _LanguageCard(
                      code: lang.$1,
                      name: lang.$2,
                      flag: lang.$3,
                      onTap: () async {
                        try {
                          HapticFeedback.mediumImpact();
                          // Save language selection
                          await ref.read(settingsActionsProvider).updateLocale(lang.$1);
                          // Mark language as selected
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setBool('language_selected', true);
                        } catch (e) {
                          print('Error during language selection: $e');
                        } finally {
                          // Continue to app regardless of database failure
                          onLanguageSelected();
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  final String code;
  final String name;
  final String flag;
  final VoidCallback onTap;

  const _LanguageCard({
    required this.code,
    required this.name,
    required this.flag,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          boxShadow: AppTheme.shadowSm,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(flag, style: const TextStyle(fontSize: 36)),
            const SizedBox(height: AppTheme.space8),
            Text(
              name,
              style: AppTheme.titleSmall.copyWith(
                color: AppTheme.warmGray900,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
