import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../design_system/app_theme.dart';

// ═══════════════════════════════════════════════════════════════════════════
// READING STREAK CALENDAR - Heat Map Style
// ═══════════════════════════════════════════════════════════════════════════
// UX: GitHub-style contribution graph creates accomplishment and habit
// visualization. Each cell = day, intensity = reading activity.
// Gamifies reading and encourages daily engagement.

class ReadingStreakCalendar extends StatelessWidget {
  final Map<DateTime, int> dailyPages;
  final int currentStreak;
  final int longestStreak;
  final bool isDark;

  const ReadingStreakCalendar({
    super.key,
    required this.dailyPages,
    required this.currentStreak,
    required this.longestStreak,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
        boxShadow: isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: AppTheme.space20),
          _HeatMapGrid(dailyPages: dailyPages, isDark: isDark),
          const SizedBox(height: AppTheme.space16),
          _buildLegend(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Okuma Serisi',
                style: AppTheme.labelMedium.copyWith(
                  color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: AppTheme.space4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$currentStreak',
                    style: AppTheme.displaySmall.copyWith(
                      color: currentStreak > 0
                          ? AppTheme.primary
                          : (isDark ? AppTheme.warmGray500 : AppTheme.warmGray400),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4, left: 4),
                    child: Text(
                      'gün',
                      style: AppTheme.bodyMedium.copyWith(
                        color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                      ),
                    ),
                  ),
                  if (currentStreak > 0) ...[
                    const SizedBox(width: AppTheme.space8),
                    Icon(Icons.local_fire_department_rounded, color: AppTheme.primary, size: 28)
                        .animate(onPlay: (c) => c.repeat())
                        .shimmer(duration: 2000.ms, color: AppTheme.amber300),
                  ],
                ],
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.space12, vertical: AppTheme.space8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppTheme.amber500.withValues(alpha: 0.2),
                AppTheme.amber600.withValues(alpha: 0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(AppTheme.radiusLg),
            border: Border.all(color: AppTheme.amber500.withValues(alpha: 0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.emoji_events_rounded, color: AppTheme.amber500, size: 16),
              const SizedBox(width: AppTheme.space6),
              Text(
                'En iyi: $longestStreak gün',
                style: AppTheme.labelSmall.copyWith(
                  color: AppTheme.amber600,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLegend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text('Az', style: AppTheme.labelSmall.copyWith(
          color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
        )),
        const SizedBox(width: AppTheme.space8),
        ...List.generate(5, (index) {
          final opacity = index * 0.25;
          return Container(
            width: 12,
            height: 12,
            margin: const EdgeInsets.only(right: 3),
            decoration: BoxDecoration(
              color: index == 0
                  ? (isDark ? AppTheme.warmGray700 : AppTheme.warmGray200)
                  : AppTheme.primary.withValues(alpha: opacity + 0.25),
              borderRadius: BorderRadius.circular(2),
            ),
          );
        }),
        const SizedBox(width: AppTheme.space4),
        Text('Çok', style: AppTheme.labelSmall.copyWith(
          color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
        )),
      ],
    );
  }
}

class _HeatMapGrid extends StatelessWidget {
  final Map<DateTime, int> dailyPages;
  final bool isDark;

  const _HeatMapGrid({required this.dailyPages, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final weeks = _generateWeeks(today);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: ['P', 'S', 'Ç', 'P', 'C', 'C', 'P'].asMap().entries.map((e) {
            return Container(
              height: 14,
              margin: const EdgeInsets.only(bottom: 3),
              alignment: Alignment.centerRight,
              child: e.key % 2 == 0
                  ? Text(e.value, style: AppTheme.labelSmall.copyWith(
                      fontSize: 9,
                      color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
                    ))
                  : null,
            );
          }).toList(),
        ),
        const SizedBox(width: AppTheme.space8),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: weeks.asMap().entries.map((weekEntry) {
              return Column(
                children: weekEntry.value.asMap().entries.map((dayEntry) {
                  final date = dayEntry.value;
                  final pages = dailyPages[DateTime(date.year, date.month, date.day)] ?? 0;
                  final isToday = date.year == today.year && 
                                  date.month == today.month && 
                                  date.day == today.day;
                  final isFuture = date.isAfter(today);
                  
                  return _HeatMapCell(
                    pages: pages,
                    isToday: isToday,
                    isFuture: isFuture,
                    isDark: isDark,
                    delay: (weekEntry.key * 7 + dayEntry.key) * 10,
                  );
                }).toList(),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  List<List<DateTime>> _generateWeeks(DateTime today) {
    var currentDate = today.subtract(const Duration(days: 83));
    while (currentDate.weekday != DateTime.monday) {
      currentDate = currentDate.subtract(const Duration(days: 1));
    }
    
    final weeks = <List<DateTime>>[];
    for (var week = 0; week < 12; week++) {
      final weekDays = <DateTime>[];
      for (var day = 0; day < 7; day++) {
        weekDays.add(currentDate);
        currentDate = currentDate.add(const Duration(days: 1));
      }
      weeks.add(weekDays);
    }
    return weeks;
  }
}

class _HeatMapCell extends StatelessWidget {
  final int pages;
  final bool isToday;
  final bool isFuture;
  final bool isDark;
  final int delay;

  const _HeatMapCell({
    required this.pages,
    required this.isToday,
    required this.isFuture,
    required this.isDark,
    required this.delay,
  });

  Color _getColor() {
    if (isFuture) return isDark ? AppTheme.warmGray800.withValues(alpha: 0.3) : AppTheme.warmGray100;
    if (pages == 0) return isDark ? AppTheme.warmGray700 : AppTheme.warmGray200;
    final intensity = (pages / 50).clamp(0.25, 1.0);
    return AppTheme.primary.withValues(alpha: intensity);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      margin: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        color: _getColor(),
        borderRadius: BorderRadius.circular(3),
        border: isToday ? Border.all(color: AppTheme.primary, width: 2) : null,
      ),
    ).animate(delay: Duration(milliseconds: delay))
      .fadeIn(duration: 200.ms)
      .scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1));
  }
}
