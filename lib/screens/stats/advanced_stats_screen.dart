import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../generated/l10n/app_localizations.dart';
import '../../providers/stats_provider.dart';
import '../../providers/settings_provider.dart';
import '../../design_system/app_theme.dart';
import '../../widgets/charts/charts.dart';

class AdvancedStatsScreen extends ConsumerWidget {
  const AdvancedStatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final statsAsync = ref.watch(statsProvider);
    final settingsAsync = ref.watch(settingsProvider);

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.warmGray50,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Custom App Bar
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.warmGray50,
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_rounded,
                color: isDark ? AppTheme.white : AppTheme.warmGray900,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 56, bottom: 16),
              title: Text(
                l10n.stats,
                style: AppTheme.headlineMedium.copyWith(
                  color: isDark ? AppTheme.white : AppTheme.warmGray900,
                  fontSize: 20,
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  Icons.share_rounded,
                  color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                ),
                onPressed: () {
                  HapticFeedback.lightImpact();
                  // Share stats
                },
              ),
              const SizedBox(width: 8),
            ],
          ),

          // Content
          SliverPadding(
            padding: const EdgeInsets.all(AppTheme.space20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                statsAsync.when(
                  data: (stats) => settingsAsync.when(
                    data: (settings) => _buildContent(
                      context,
                      stats,
                      settings?.yearlyGoal ?? 24,
                      isDark,
                    ),
                    loading: () => _buildLoadingState(context, isDark),
                    error: (_, __) => _buildErrorState(context, isDark),
                  ),
                  loading: () => _buildLoadingState(context, isDark),
                  error: (_, __) => _buildErrorState(context, isDark),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    StatsData stats,
    int yearlyGoal,
    bool isDark,
  ) {
    // Generate sample data for demonstration
    // In production, this would come from actual user data
    final dailyPages = _generateSampleDailyPages();
    final weeklyPages = [25, 40, 15, 60, 30, 45, 35];
    final currentStreak = _calculateStreak(dailyPages);
    final longestStreak = currentStreak + 5; // Sample

    return Column(
      children: [
        // 1. Yearly Reading Journey
        YearlyReadingJourney(
          monthlyData: stats.monthlyBreakdown,
          yearlyGoal: yearlyGoal,
          isDark: isDark,
        ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),

        const SizedBox(height: AppTheme.space20),

        // 2. Goal Completion Ring
        GoalCompletionRing(
          completed: stats.totalFinished,
          goal: yearlyGoal,
          label: 'YILLIK HEDEF',
          isDark: isDark,
        ).animate(delay: 100.ms).fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),

        const SizedBox(height: AppTheme.space20),

        // 3. Reading Streak Calendar
        ReadingStreakCalendar(
          dailyPages: dailyPages,
          currentStreak: currentStreak,
          longestStreak: longestStreak,
          isDark: isDark,
        ).animate(delay: 200.ms).fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),

        const SizedBox(height: AppTheme.space20),

        // 4. Daily Pages Gauge
        DailyPagesGauge(
          pagesReadToday: weeklyPages.last,
          dailyGoal: 30,
          weeklyPages: weeklyPages,
          isDark: isDark,
        ).animate(delay: 300.ms).fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),

        const SizedBox(height: AppTheme.space20),

        // 5. Genre Distribution
        GenreDistributionBubbles(
          genreData: stats.tagDistribution.isEmpty 
              ? _getSampleGenreData() 
              : stats.tagDistribution,
          isDark: isDark,
        ).animate(delay: 400.ms).fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),

        const SizedBox(height: AppTheme.space20),

        // 6. Reading Insights
        ReadingInsightsCard(
          totalBooks: stats.totalFinished,
          totalPages: stats.totalPages,
          currentStreak: currentStreak,
          favoriteGenre: stats.tagDistribution.isNotEmpty 
              ? stats.tagDistribution.entries.first.key 
              : null,
          favoriteAuthor: stats.topAuthor,
          avgPagesPerDay: weeklyPages.reduce((a, b) => a + b) ~/ 7,
          isDark: isDark,
        ).animate(delay: 500.ms).fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),

        const SizedBox(height: AppTheme.space40),
      ],
    );
  }

  Map<DateTime, int> _generateSampleDailyPages() {
    final now = DateTime.now();
    final data = <DateTime, int>{};
    
    for (var i = 0; i < 90; i++) {
      final date = now.subtract(Duration(days: i));
      final normalizedDate = DateTime(date.year, date.month, date.day);
      // Random pages between 0-80, with some days having 0
      final random = (date.day * date.month + i) % 100;
      if (random > 30) {
        data[normalizedDate] = (random % 80) + 10;
      }
    }
    
    return data;
  }

  int _calculateStreak(Map<DateTime, int> dailyPages) {
    final now = DateTime.now();
    var streak = 0;
    
    for (var i = 0; i < 365; i++) {
      final date = DateTime(now.year, now.month, now.day).subtract(Duration(days: i));
      if (dailyPages.containsKey(date) && dailyPages[date]! > 0) {
        streak++;
      } else if (i > 0) {
        break;
      }
    }
    
    return streak;
  }

  Map<String, int> _getSampleGenreData() {
    return {
      'Roman': 8,
      'Bilim Kurgu': 5,
      'Kişisel Gelişim': 4,
      'Tarih': 3,
      'Biyografi': 2,
      'Felsefe': 2,
    };
  }

  Widget _buildLoadingState(BuildContext context, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 100),
          CircularProgressIndicator(
            color: AppTheme.primary,
            strokeWidth: 3,
          ),
          const SizedBox(height: AppTheme.space16),
          Text(
            l10n.statsLoading,
            style: AppTheme.bodyMedium.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 100),
          Icon(
            Icons.error_outline_rounded,
            size: 48,
            color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray400,
          ),
          const SizedBox(height: AppTheme.space16),
          Text(
            l10n.statsError,
            style: AppTheme.bodyMedium.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
            ),
          ),
        ],
      ),
    );
  }
}
