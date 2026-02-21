import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../generated/l10n/app_localizations.dart';
import '../../providers/stats_provider.dart';
import '../../providers/premium_provider.dart';
import '../../providers/settings_provider.dart';
import '../../providers/books_provider.dart';
import '../../design_system/app_theme.dart';
import '../../widgets/components/stat_card.dart';
import '../../widgets/charts/reading_chart.dart';
import '../paywall_screen_new.dart';

class StatsScreenNew extends ConsumerWidget {
  const StatsScreenNew({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final statsAsync = ref.watch(statsProvider);
    final hasPremium = ref.watch(premiumStatusProvider);
    final settingsAsync = ref.watch(settingsProvider);
    final streakAsync = ref.watch(readingStreakProvider);

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
      body: RefreshIndicator(
        onRefresh: () async {
          HapticFeedback.mediumImpact();
          ref.invalidate(statsProvider);
        },
        color: Theme.of(context).colorScheme.primary,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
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
                      l10n.stats,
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
              sliver: statsAsync.when(
                data: (stats) => settingsAsync.when(
                  data: (settings) => SliverList(
                    delegate: SliverChildListDelegate([
                      const SizedBox(height: AppTheme.space8),

                      // Goal Progress
                      GoalProgressChart(
                        current: stats.totalFinished,
                        goal: settings?.yearlyGoal ?? 24,
                        label: l10n.yearlyGoal,
                      ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),

                      const SizedBox(height: AppTheme.space24),

                      // Quick Stats Grid
                      _buildStatsGrid(context, stats, l10n, isDark),

                      const SizedBox(height: AppTheme.space24),

                      // Reading Streak
                      streakAsync.when(
                        data: (streakData) => StreakCard(
                          currentStreak: streakData['currentStreak'] as int,
                          longestStreak: (streakData['currentStreak'] as int) + 2,
                          isActive: (streakData['currentStreak'] as int) > 0,
                        ),
                        loading: () => StreakCard(
                          currentStreak: 0,
                          longestStreak: 0,
                          isActive: false,
                        ),
                        error: (_, __) => StreakCard(
                          currentStreak: 0,
                          longestStreak: 0,
                          isActive: false,
                        ),
                      ).animate(delay: 200.ms).fadeIn(duration: 400.ms).slideY(begin: 0.1, end: 0),

                      const SizedBox(height: AppTheme.space24),

                      // Premium Stats Section
                      if (hasPremium) ...[
                        // Monthly Chart
                        MonthlyReadingChart(
                          monthlyData: stats.monthlyBreakdown,
                          currentMonth: DateTime.now().month,
                        ).animate(delay: 300.ms).fadeIn(duration: 400.ms),

                        const SizedBox(height: AppTheme.space20),

                        // Weekly Activity
                        streakAsync.when(
                          data: (streakData) {
                            final weeklyActivity = streakData['weeklyActivity'] as Map<int, bool>;
                            return WeeklyActivityChart(
                              weeklyData: List.generate(7, (i) => weeklyActivity[i] == true ? 1 : 0),
                            );
                          },
                          loading: () => WeeklyActivityChart(weeklyData: [0, 0, 0, 0, 0, 0, 0]),
                          error: (_, __) => WeeklyActivityChart(weeklyData: [0, 0, 0, 0, 0, 0, 0]),
                        ).animate(delay: 400.ms).fadeIn(duration: 400.ms),

                        const SizedBox(height: AppTheme.space20),

                        // Tag Distribution
                        if (stats.tagDistribution.isNotEmpty)
                          PieChartWidget(
                            data: stats.tagDistribution,
                            title: l10n.tagDistribution,
                          ).animate(delay: 500.ms).fadeIn(duration: 400.ms),

                        const SizedBox(height: AppTheme.space20),

                        // Additional Stats
                        _buildAdditionalStats(context, stats, l10n, isDark),
                      ] else ...[
                        // Premium Locked
                        _buildPremiumLocked(context, l10n, isDark),
                      ],

                      const SizedBox(height: AppTheme.space40),
                    ]),
                  ),
                  loading: () => _buildLoadingSliver(context),
                  error: (_, __) => _buildErrorSliver(l10n),
                ),
                loading: () => _buildLoadingSliver(context),
                error: (_, __) => _buildErrorSliver(l10n),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context, StatsData stats, AppLocalizations l10n, bool isDark) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _StatTile(
                value: stats.totalFinished.toString(),
                label: l10n.totalFinished,
                icon: Icons.check_circle_rounded,
                color: AppTheme.success,
                isDark: isDark,
              ),
            ),
            const SizedBox(width: AppTheme.space12),
            Expanded(
              child: _StatTile(
                value: stats.finishedThisMonth.toString(),
                label: l10n.finishedThisMonth,
                icon: Icons.calendar_month_rounded,
                color: Theme.of(context).colorScheme.primary,
                isDark: isDark,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppTheme.space12),
        Row(
          children: [
            Expanded(
              child: _StatTile(
                value: stats.averageDays != null ? l10n.days(stats.averageDays!) : '-',
                label: l10n.averageTime,
                icon: Icons.timer_rounded,
                color: AppTheme.accent,
                isDark: isDark,
              ),
            ),
            const SizedBox(width: AppTheme.space12),
            Expanded(
              child: _StatTile(
                value: stats.topAuthor ?? '-',
                label: l10n.topAuthor,
                icon: Icons.person_rounded,
                color: AppTheme.secondary,
                isDark: isDark,
                isText: true,
              ),
            ),
          ],
        ),
      ],
    ).animate(delay: 100.ms).fadeIn(duration: 400.ms);
  }

  Widget _buildAdditionalStats(BuildContext context, StatsData stats, AppLocalizations l10n, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.detailedStats,
            style: AppTheme.titleMedium.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
            ),
          ),
          const SizedBox(height: AppTheme.space20),
          _DetailStatRow(
            label: l10n.last30Days,
            value: l10n.booksCount(stats.last30DaysCount),
            icon: Icons.trending_up_rounded,
            isDark: isDark,
          ),
          const Divider(height: AppTheme.space24),
          _DetailStatRow(
            label: l10n.totalPages,
            value: _formatNumber(stats.totalPages),
            icon: Icons.menu_book_rounded,
            isDark: isDark,
          ),
          const Divider(height: AppTheme.space24),
          _DetailStatRow(
            label: l10n.avgPagesPerBook,
            value: stats.totalFinished > 0 
                ? '${(stats.totalPages / stats.totalFinished).round()}' 
                : '-',
            icon: Icons.analytics_rounded,
            isDark: isDark,
          ),
        ],
      ),
    ).animate(delay: 600.ms).fadeIn(duration: 400.ms);
  }

  Widget _buildPremiumLocked(BuildContext context, AppLocalizations l10n, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space32),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.space20),
            decoration: BoxDecoration(
              gradient: AppTheme.heroGradient,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.lock_rounded,
              size: 40,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: AppTheme.space20),
          Text(
            l10n.premiumRequired,
            style: AppTheme.titleLarge.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
            ),
          ),
          const SizedBox(height: AppTheme.space8),
          Text(
            l10n.unlockPremium,
            style: AppTheme.bodyMedium.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppTheme.space24),
          Container(
            decoration: BoxDecoration(
              gradient: AppTheme.heroGradient,
              borderRadius: BorderRadius.circular(AppTheme.radiusButton),
              boxShadow: AppTheme.shadowPrimary,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  HapticFeedback.mediumImpact();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PaywallScreenNew()),
                  );
                },
                borderRadius: BorderRadius.circular(AppTheme.radiusButton),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.space24,
                    vertical: AppTheme.space16,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded, color: Colors.white),
                      const SizedBox(width: AppTheme.space8),
                      Text(
                        l10n.getPremium,
                        style: AppTheme.labelLarge.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate(delay: 300.ms).fadeIn(duration: 400.ms).scale(begin: const Offset(0.95, 0.95));
  }

  SliverList _buildLoadingSliver(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([
        const SizedBox(height: 200),
        Center(
          child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary),
        ),
      ]),
    );
  }

  SliverList _buildErrorSliver(AppLocalizations l10n) {
    return SliverList(
      delegate: SliverChildListDelegate([
        const SizedBox(height: 100),
        Center(
          child: Text(
            l10n.noBooks,
            style: AppTheme.bodyMedium.copyWith(color: AppTheme.warmGray500),
          ),
        ),
      ]),
    );
  }

  int _calculateStreak(StatsData stats) {
    // Simplified streak calculation - would need actual reading log data
    return stats.last30DaysCount > 0 ? stats.last30DaysCount.clamp(0, 30) : 0;
  }

  int _calculateLongestStreak(StatsData stats) {
    // Simplified - would need historical data
    return _calculateStreak(stats) + 5;
  }

  List<int> _getWeeklyData(StatsData stats) {
    // Simplified - would need actual daily reading data
    return [1, 0, 1, 1, 0, 1, 0];
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    }
    if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
  }
}

class _StatTile extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;
  final bool isDark;
  final bool isText;

  const _StatTile({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
    required this.isDark,
    this.isText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: isDark ? null : AppTheme.shadowSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppTheme.space8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: Icon(icon, size: 18, color: color),
              ),
              const Spacer(),
            ],
          ),
          const SizedBox(height: AppTheme.space12),
          Tooltip(
            message: value,
            child: Text(
              value,
              style: isText 
                  ? AppTheme.labelMedium.copyWith(
                      color: isDark ? AppTheme.white : AppTheme.warmGray900,
                      fontWeight: FontWeight.w600,
                    )
                  : AppTheme.headlineSmall.copyWith(
                      color: isDark ? AppTheme.white : AppTheme.warmGray900,
                      fontWeight: FontWeight.w700,
                    ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: AppTheme.space4),
          Text(
            label,
            style: AppTheme.labelSmall.copyWith(
              color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _DetailStatRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final bool isDark;

  const _DetailStatRow({
    required this.label,
    required this.value,
    required this.icon,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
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
          child: Text(
            label,
            style: AppTheme.bodyMedium.copyWith(
              color: isDark ? AppTheme.warmGray300 : AppTheme.warmGray700,
            ),
          ),
        ),
        Text(
          value,
          style: AppTheme.titleSmall.copyWith(
            color: isDark ? AppTheme.white : AppTheme.warmGray900,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
