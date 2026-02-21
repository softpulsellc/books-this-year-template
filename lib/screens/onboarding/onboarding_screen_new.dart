import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../design_system/app_theme.dart';
import '../../generated/l10n/app_localizations.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/illustrations/illustrations.dart';
import '../main_screen_new.dart';
import '../paywall_screen_new.dart';

// ═══════════════════════════════════════════════════════════════════════════
// ENHANCED ONBOARDING - First-Time User Experience
// ═══════════════════════════════════════════════════════════════════════════
// UX Improvements:
// 1. 4 focused steps including premium promotion
// 2. Interactive goal setting
// 3. Clear value proposition on each screen
// 4. Progress indicator shows completion
// 5. Premium features showcase on last step

class OnboardingScreenNew extends ConsumerStatefulWidget {
  const OnboardingScreenNew({super.key});

  @override
  ConsumerState<OnboardingScreenNew> createState() => _OnboardingScreenNewState();
}

class _OnboardingScreenNewState extends ConsumerState<OnboardingScreenNew> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  int _selectedGoal = 24; // Default yearly goal

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    HapticFeedback.mediumImpact();
    
    // Save the selected goal
    ref.read(settingsActionsProvider).updateYearlyGoal(_selectedGoal);
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_complete', true);
    
    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => 
              const MainScreenNew(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
    }
  }

  void _nextPage() {
    HapticFeedback.lightImpact();
    if (_currentPage < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    } else {
      _completeOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with skip
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.space20,
                vertical: AppTheme.space12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Progress indicator
                  Row(
                    children: List.generate(4, (index) {
                      final isActive = index <= _currentPage;
                      final isCurrent = index == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 8),
                        width: isCurrent ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isActive 
                              ? Theme.of(context).colorScheme.primary 
                              : (isDark ? AppTheme.warmGray700 : AppTheme.warmGray300),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                  // Skip button
                  if (_currentPage < 3)
                    GestureDetector(
                      onTap: _completeOnboarding,
                      child: Text(
                        AppLocalizations.of(context)?.skip ?? 'Atla',
                        style: AppTheme.labelMedium.copyWith(
                          color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Page content
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                physics: const BouncingScrollPhysics(),
                children: [
                  _WelcomePage(isDark: isDark),
                  _TrackingPage(isDark: isDark),
                  _GoalSettingPage(
                    isDark: isDark,
                    selectedGoal: _selectedGoal,
                    onGoalChanged: (goal) => setState(() => _selectedGoal = goal),
                  ),
                  _PremiumPage(
                    isDark: isDark,
                    onGetPremium: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const PaywallScreenNew()),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Bottom action
            Padding(
              padding: const EdgeInsets.all(AppTheme.space24),
              child: Column(
                children: [
                  // Main CTA
                  GestureDetector(
                    onTap: _nextPage,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: AppTheme.space16),
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          _currentPage == 3 
                              ? (AppLocalizations.of(context)?.getStarted ?? 'Başla')
                              : (AppLocalizations.of(context)?.next ?? 'Devam'),
                          style: AppTheme.labelLarge.copyWith(
                            color: AppTheme.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// ═══════════════════════════════════════════════════════════════════════════
// PAGE 1: Welcome
// ═══════════════════════════════════════════════════════════════════════════

class _WelcomePage extends StatelessWidget {
  final bool isDark;

  const _WelcomePage({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.space32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration
          AnimatedEmptyBooksIllustration(
            size: 200,
            isDark: isDark,
          ),
          
          const SizedBox(height: AppTheme.space40),
          
          // Title
          Text(
            AppLocalizations.of(context)?.onboardingWelcomeTitle ?? 'Your Reading Journey\nStarts Here',
            style: AppTheme.displaySmall.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppTheme.space16),
          
          // Subtitle
          Text(
            AppLocalizations.of(context)?.onboardingWelcomeSubtitle ?? 'Track the books you read,\ntake notes and reach your goals',
            style: AppTheme.bodyLarge.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}


// ═══════════════════════════════════════════════════════════════════════════
// PAGE 2: Tracking Features
// ═══════════════════════════════════════════════════════════════════════════

class _TrackingPage extends StatelessWidget {
  final bool isDark;

  const _TrackingPage({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.space32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration
          AnimatedReadingProgressIllustration(
            size: 180,
            isDark: isDark,
          ),
          
          const SizedBox(height: AppTheme.space40),
          
          // Title
          Text(
            AppLocalizations.of(context)?.onboardingTrackTitle ?? 'Track Everything',
            style: AppTheme.displaySmall.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppTheme.space24),
          
          // Feature list
          ...[
            ('📚', AppLocalizations.of(context)?.onboardingTrackFeature1 ?? 'Books you\'ve read and want to read'),
            ('📝', AppLocalizations.of(context)?.onboardingTrackFeature2 ?? 'Notes and quotes'),
            ('📊', AppLocalizations.of(context)?.onboardingTrackFeature3 ?? 'Detailed reading statistics'),
            ('🔥', AppLocalizations.of(context)?.onboardingTrackFeature4 ?? 'Daily reading streak'),
          ].asMap().entries.map((entry) {
            final index = entry.key;
            final feature = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: AppTheme.space12),
              child: Row(
                children: [
                  Text(feature.$1, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: AppTheme.space12),
                  Expanded(
                    child: Text(
                      feature.$2,
                      style: AppTheme.bodyMedium.copyWith(
                        color: isDark ? AppTheme.warmGray300 : AppTheme.warmGray700,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}


// ═══════════════════════════════════════════════════════════════════════════
// PAGE 3: Goal Setting (Interactive)
// ═══════════════════════════════════════════════════════════════════════════

class _GoalSettingPage extends StatelessWidget {
  final bool isDark;
  final int selectedGoal;
  final ValueChanged<int> onGoalChanged;

  const _GoalSettingPage({
    required this.isDark,
    required this.selectedGoal,
    required this.onGoalChanged,
  });

  @override
  Widget build(BuildContext context) {
    final goals = [12, 24, 36, 52];
    final l10n = AppLocalizations.of(context);
    final goalLabels = {
      12: l10n?.goalPerMonth1 ?? '1 per month',
      24: l10n?.goalPerMonth2 ?? '2 per month',
      36: l10n?.goalPerMonth3 ?? '3 per month',
      52: l10n?.goalPerWeek1 ?? '1 per week',
    };

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.space32, vertical: AppTheme.space24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Trophy illustration
          AnimatedGoalAchievedIllustration(
            size: 140,
            isDark: isDark,
          ),
          
          const SizedBox(height: AppTheme.space24),
          
          // Title
          Text(
            l10n?.onboardingGoalTitle ?? 'Set Your Yearly Goal',
            style: AppTheme.titleLarge.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppTheme.space8),
          
          Text(
            l10n?.onboardingGoalSubtitle ?? 'How many books do you want to read this year?',
            style: AppTheme.bodySmall.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppTheme.space24),
          
          // Goal selector
          Wrap(
            spacing: AppTheme.space12,
            runSpacing: AppTheme.space12,
            alignment: WrapAlignment.center,
            children: goals.asMap().entries.map((entry) {
              final index = entry.key;
              final goal = entry.value;
              final isSelected = selectedGoal == goal;
              
              return GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  onGoalChanged(goal);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.space20,
                    vertical: AppTheme.space16,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected 
                        ? Theme.of(context).colorScheme.primary 
                        : (isDark ? AppTheme.darkSurfaceElevated : AppTheme.white),
                    borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                    border: Border.all(
                      color: isSelected 
                          ? Theme.of(context).colorScheme.primary 
                          : (isDark ? AppTheme.warmGray700 : AppTheme.warmGray300),
                      width: isSelected ? 2 : 1,
                    ),
                    boxShadow: isSelected ? [
                      BoxShadow(
                        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ] : null,
                  ),
                  child: Column(
                    children: [
                      Text(
                        '$goal',
                        style: AppTheme.headlineMedium.copyWith(
                          color: isSelected 
                              ? AppTheme.white 
                              : (isDark ? AppTheme.white : AppTheme.warmGray900),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        goalLabels[goal]!,
                        style: AppTheme.labelSmall.copyWith(
                          color: isSelected 
                              ? AppTheme.white.withValues(alpha: 0.8)
                              : (isDark ? AppTheme.warmGray400 : AppTheme.warmGray500),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          
          const SizedBox(height: AppTheme.space24),
          
          // Encouragement based on selection
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Container(
              key: ValueKey(selectedGoal),
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.space16,
                vertical: AppTheme.space12,
              ),
              decoration: BoxDecoration(
                color: AppTheme.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    color: AppTheme.success,
                    size: 18,
                  ),
                  const SizedBox(width: AppTheme.space8),
                  Text(
                    _getEncouragement(selectedGoal, context),
                    style: AppTheme.bodySmall.copyWith(
                      color: isDark ? AppTheme.warmGray300 : AppTheme.warmGray700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getEncouragement(int goal, BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (goal <= 12) return l10n?.encouragement12 ?? 'Great start! Consistency is key.';
    if (goal <= 24) return l10n?.encouragement24 ?? 'Nice goal! Half a book per week.';
    if (goal <= 36) return l10n?.encouragement36 ?? 'Ambitious! One book every 10 days.';
    return l10n?.encouragement52 ?? 'Bookworm! One book per week goal.';
  }
}


// ═══════════════════════════════════════════════════════════════════════════
// PAGE 4: Premium Features Showcase
// ═══════════════════════════════════════════════════════════════════════════

class _PremiumPage extends StatelessWidget {
  final bool isDark;
  final VoidCallback onGetPremium;

  const _PremiumPage({
    required this.isDark,
    required this.onGetPremium,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    
    final features = [
      (Icons.block_rounded, l10n?.noAds ?? 'Reklamsız Deneyim', AppTheme.error),
      (Icons.all_inclusive_rounded, l10n?.unlimitedBooks ?? 'Sınırsız Kitap', Theme.of(context).colorScheme.primary),
      (Icons.bar_chart_rounded, l10n?.advancedStats ?? 'Detaylı İstatistikler', AppTheme.success),
      (Icons.cloud_upload_rounded, l10n?.cloudBackup ?? 'Bulut Yedekleme', Colors.blue),
      (Icons.picture_as_pdf_rounded, l10n?.pdfExport ?? 'PDF Dışa Aktarma', Colors.purple),
      (Icons.palette_rounded, l10n?.customThemes ?? 'Özel Temalar', Colors.teal),
    ];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppTheme.space24, vertical: AppTheme.space16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Premium badge
            Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.space20,
              vertical: AppTheme.space10,
            ),
            decoration: BoxDecoration(
              gradient: AppTheme.heroGradient,
              borderRadius: BorderRadius.circular(AppTheme.radiusFull),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.workspace_premium_rounded,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(width: AppTheme.space8),
                Text(
                  'PREMIUM',
                  style: AppTheme.labelLarge.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: AppTheme.space24),
          
          // Title
          Text(
            l10n?.onboardingPremiumTitle ?? 'Tüm Potansiyelini Aç',
            style: AppTheme.displaySmall.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppTheme.space8),
          
          Text(
            l10n?.onboardingPremiumSubtitle ?? 'Okuma yolculuğundan en iyi şekilde yararlan',
            style: AppTheme.bodyMedium.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppTheme.space32),
          
          // Features grid
          Wrap(
            spacing: AppTheme.space12,
            runSpacing: AppTheme.space12,
            alignment: WrapAlignment.center,
            children: features.asMap().entries.map((entry) {
              final index = entry.key;
              final feature = entry.value;
              return _PremiumFeatureChip(
                icon: feature.$1,
                label: feature.$2,
                color: feature.$3,
                isDark: isDark,
              );
            }).toList(),
          ),
          
          const SizedBox(height: AppTheme.space32),
          
          // Get Premium button
          GestureDetector(
            onTap: () {
              HapticFeedback.mediumImpact();
              onGetPremium();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.space24,
                vertical: AppTheme.space14,
              ),
              decoration: BoxDecoration(
                gradient: AppTheme.heroGradient,
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.star_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                  const SizedBox(width: AppTheme.space8),
                  Text(
                    l10n?.getPremium ?? 'Premium\'a Geç',
                    style: AppTheme.labelLarge.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: AppTheme.space16),
          
          // Price hint
          Text(
            '\$15.99 / ${l10n?.year ?? 'yıl'}',
            style: AppTheme.bodySmall.copyWith(
              color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
            ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PremiumFeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isDark;

  const _PremiumFeatureChip({
    required this.icon,
    required this.label,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.space16,
        vertical: AppTheme.space12,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(
          color: isDark ? AppTheme.warmGray700 : AppTheme.warmGray200,
        ),
        boxShadow: isDark ? null : [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: color,
              size: 18,
            ),
          ),
          const SizedBox(width: AppTheme.space10),
          Text(
            label,
            style: AppTheme.labelMedium.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray800,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
