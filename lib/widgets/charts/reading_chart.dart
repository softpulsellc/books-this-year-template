import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../design_system/app_theme.dart';
import '../../providers/theme_provider.dart';
import '../../generated/l10n/app_localizations.dart';

class MonthlyReadingChart extends StatelessWidget {
  final Map<int, int> monthlyData;
  final int currentMonth;

  const MonthlyReadingChart({
    super.key,
    required this.monthlyData,
    this.currentMonth = 0,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final maxValue = monthlyData.values.isEmpty 
        ? 5.0 
        : (monthlyData.values.reduce((a, b) => a > b ? a : b) + 2).toDouble();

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
            AppLocalizations.of(context)!.monthlyReading,
            style: AppTheme.titleMedium.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
            ),
          ),
          const SizedBox(height: AppTheme.space24),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: maxValue,
                minY: 0,
                barTouchData: BarTouchData(
                  enabled: true,
                  touchTooltipData: BarTouchTooltipData(
                    tooltipBgColor: isDark 
                        ? AppTheme.darkSurfaceHighest 
                        : AppTheme.warmGray800,
                    tooltipPadding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.space12,
                      vertical: AppTheme.space8,
                    ),
                    tooltipRoundedRadius: AppTheme.radiusSm,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      return BarTooltipItem(
                        AppLocalizations.of(context)!.tooltipBooks(rod.toY.toInt()),
                        AppTheme.labelMedium.copyWith(color: Colors.white),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final l10n = AppLocalizations.of(context)!;
                        final months = [l10n.monthJan, l10n.monthFeb, l10n.monthMar, l10n.monthApr, l10n.monthMay, l10n.monthJun, l10n.monthJul, l10n.monthAug, l10n.monthSep, l10n.monthOct, l10n.monthNov, l10n.monthDec];
                        final index = value.toInt() - 1;
                        if (index >= 0 && index < months.length) {
                          final isCurrentMonth = value.toInt() == currentMonth;
                          return Padding(
                            padding: const EdgeInsets.only(top: AppTheme.space8),
                            child: Text(
                              months[index],
                              style: AppTheme.labelSmall.copyWith(
                                color: isCurrentMonth 
                                    ? AppTheme.primary 
                                    : (isDark ? AppTheme.warmGray500 : AppTheme.warmGray400),
                                fontWeight: isCurrentMonth ? FontWeight.w700 : FontWeight.w500,
                              ),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                      reservedSize: 30,
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      interval: maxValue > 10 ? (maxValue / 5).ceilToDouble() : 1,
                      getTitlesWidget: (value, meta) {
                        if (value == 0) return const SizedBox.shrink();
                        return Text(
                          value.toInt().toString(),
                          style: AppTheme.labelSmall.copyWith(
                            color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
                          ),
                        );
                      },
                    ),
                  ),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: maxValue > 10 ? (maxValue / 5).ceilToDouble() : 1,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: isDark 
                          ? AppTheme.warmGray700.withOpacity(0.3) 
                          : AppTheme.warmGray200,
                      strokeWidth: 1,
                      dashArray: [5, 5],
                    );
                  },
                ),
                borderData: FlBorderData(show: false),
                barGroups: List.generate(12, (index) {
                  final month = index + 1;
                  final count = monthlyData[month] ?? 0;
                  final isCurrentMonth = month == currentMonth;
                  
                  return BarChartGroupData(
                    x: month,
                    barRods: [
                      BarChartRodData(
                        toY: count.toDouble(),
                        width: 20,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(6),
                        ),
                        gradient: isCurrentMonth
                            ? AppTheme.heroGradient
                            : LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  AppTheme.primary.withOpacity(0.6),
                                  AppTheme.primary.withOpacity(0.8),
                                ],
                              ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class WeeklyActivityChart extends StatelessWidget {
  final List<int> weeklyData; // 7 days, starting from Monday

  const WeeklyActivityChart({
    super.key,
    required this.weeklyData,
  });

  List<String> _getDayLabels(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return [l10n.dayMon, l10n.dayTue, l10n.dayWed, l10n.dayThu, l10n.dayFri, l10n.daySat, l10n.daySun];
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final today = DateTime.now().weekday - 1; // 0-indexed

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
            AppLocalizations.of(context)!.thisWeek,
            style: AppTheme.titleMedium.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
            ),
          ),
          const SizedBox(height: AppTheme.space20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (index) {
              final pages = index < weeklyData.length ? weeklyData[index] : 0;
              final isToday = index == today;
              final hasActivity = pages > 0;

              return Column(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: hasActivity
                          ? (isToday ? AppTheme.primary : AppTheme.primary.withOpacity(0.2))
                          : (isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray100),
                      shape: BoxShape.circle,
                      border: isToday
                          ? Border.all(color: AppTheme.primary, width: 2)
                          : null,
                    ),
                    child: Center(
                      child: hasActivity
                          ? Icon(
                              Icons.check_rounded,
                              size: 18,
                              color: isToday ? Colors.white : AppTheme.primary,
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(height: AppTheme.space8),
                  Text(
                    _getDayLabels(context)[index],
                    style: AppTheme.labelSmall.copyWith(
                      color: isToday
                          ? AppTheme.primary
                          : (isDark ? AppTheme.warmGray500 : AppTheme.warmGray500),
                      fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}

class GoalProgressChart extends StatelessWidget {
  final int current;
  final int goal;
  final String label;

  const GoalProgressChart({
    super.key,
    required this.current,
    required this.goal,
    this.label = 'Yıllık Hedef',
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = goal > 0 ? (current / goal).clamp(0.0, 1.0) : 0.0;
    final remaining = (goal - current).clamp(0, goal);
    final isCompleted = current >= goal;

    return _GoalProgressContent(
      current: current,
      goal: goal,
      label: label,
      progress: progress,
      remaining: remaining,
      isCompleted: isCompleted,
      isDark: isDark,
    );
  }
}

class _GoalProgressContent extends ConsumerWidget {
  final int current;
  final int goal;
  final String label;
  final double progress;
  final int remaining;
  final bool isCompleted;
  final bool isDark;

  const _GoalProgressContent({
    required this.current,
    required this.goal,
    required this.label,
    required this.progress,
    required this.remaining,
    required this.isCompleted,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themePreset = ref.watch(themePresetProvider);
    
    return Container(
      padding: const EdgeInsets.all(AppTheme.space24),
      decoration: BoxDecoration(
        gradient: isCompleted ? AppTheme.successGradient : themePreset.heroGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: AppTheme.shadowLg,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTheme.labelMedium.copyWith(
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                  const SizedBox(height: AppTheme.space4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '$current',
                        style: AppTheme.displaySmall.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          AppLocalizations.of(context)!.goalBooksCount(goal),
                          style: AppTheme.titleMedium.copyWith(
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(AppTheme.space12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                ),
                child: Icon(
                  isCompleted ? Icons.emoji_events_rounded : Icons.flag_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.space20),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppTheme.radiusFull),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              backgroundColor: Colors.white.withOpacity(0.3),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: AppTheme.space12),
          Text(
            isCompleted
                ? AppLocalizations.of(context)!.congratsGoalReached
                : AppLocalizations.of(context)!.booksRemaining(remaining),
            style: AppTheme.labelMedium.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class PieChartWidget extends StatelessWidget {
  final Map<String, int> data;
  final String title;

  const PieChartWidget({
    super.key,
    required this.data,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final total = data.values.fold(0, (sum, val) => sum + val);
    
    final colors = [
      AppTheme.primary,
      AppTheme.secondary,
      AppTheme.accent,
      AppTheme.success,
      AppTheme.info,
      AppTheme.warning,
    ];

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
            title,
            style: AppTheme.titleMedium.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
            ),
          ),
          const SizedBox(height: AppTheme.space20),
          if (data.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.space32),
                child: Text(
                  'Henüz veri yok',
                  style: AppTheme.bodyMedium.copyWith(
                    color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
                  ),
                ),
              ),
            )
          else
            Row(
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: 30,
                      sections: data.entries.toList().asMap().entries.map((entry) {
                        final index = entry.key;
                        final item = entry.value;
                        final percentage = total > 0 ? (item.value / total * 100) : 0;
                        
                        return PieChartSectionData(
                          color: colors[index % colors.length],
                          value: item.value.toDouble(),
                          title: '',
                          radius: 25,
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(width: AppTheme.space20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: data.entries.toList().asMap().entries.map((entry) {
                      final index = entry.key;
                      final item = entry.value;
                      final percentage = total > 0 ? (item.value / total * 100).round() : 0;
                      
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppTheme.space8),
                        child: Row(
                          children: [
                            Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: colors[index % colors.length],
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                            const SizedBox(width: AppTheme.space8),
                            Expanded(
                              child: Text(
                                item.key,
                                style: AppTheme.labelSmall.copyWith(
                                  color: isDark ? AppTheme.warmGray300 : AppTheme.warmGray700,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              '$percentage%',
                              style: AppTheme.labelSmall.copyWith(
                                color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
