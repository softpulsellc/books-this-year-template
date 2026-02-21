import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../design_system/app_theme.dart';
import '../../generated/l10n/app_localizations.dart';

class DailyStreakCard extends StatelessWidget {
  final Map<int, bool> weeklyActivity;
  final int currentStreak;
  final VoidCallback? onTap;

  const DailyStreakCard({
    super.key,
    required this.weeklyActivity,
    required this.currentStreak,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final today = DateTime.now().weekday - 1; // 0=Monday

    final dayLabels = [
      l10n.mon,
      l10n.tue,
      l10n.wed,
      l10n.thu,
      l10n.fri,
      l10n.sat,
      l10n.sun,
    ];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space20),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkSurface : AppTheme.white,
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          boxShadow: isDark ? null : AppTheme.shadowMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppTheme.space8),
                      decoration: BoxDecoration(
                        color: AppTheme.accent.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      ),
                      child: Icon(
                        Icons.local_fire_department_rounded,
                        color: AppTheme.accent,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: AppTheme.space12),
                    Text(
                      l10n.dailyStreak,
                      style: AppTheme.titleMedium.copyWith(
                        color: isDark ? AppTheme.white : AppTheme.warmGray900,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.space12,
                    vertical: AppTheme.space6,
                  ),
                  decoration: BoxDecoration(
                    gradient: currentStreak > 0 ? AppTheme.heroGradient : null,
                    color: currentStreak > 0 ? null : (isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray100),
                    borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (currentStreak > 0)
                        Icon(
                          Icons.whatshot_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                      if (currentStreak > 0)
                        const SizedBox(width: AppTheme.space4),
                      Text(
                        currentStreak > 0 
                            ? '$currentStreak' 
                            : '0',
                        style: AppTheme.labelMedium.copyWith(
                          color: currentStreak > 0 
                              ? Colors.white 
                              : (isDark ? AppTheme.warmGray400 : AppTheme.warmGray600),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.space20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(7, (index) {
                final isActive = weeklyActivity[index] ?? false;
                final isToday = index == today;
                
                return _DayBox(
                  label: dayLabels[index],
                  isActive: isActive,
                  isToday: isToday,
                  isDark: isDark,
                  index: index,
                );
              }),
            ),
            const SizedBox(height: AppTheme.space12),
            Text(
              currentStreak > 0 ? l10n.keepItUp : l10n.startReading,
              style: AppTheme.bodySmall.copyWith(
                color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DayBox extends StatelessWidget {
  final String label;
  final bool isActive;
  final bool isToday;
  final bool isDark;
  final int index;

  const _DayBox({
    required this.label,
    required this.isActive,
    required this.isToday,
    required this.isDark,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: AppTheme.labelSmall.copyWith(
            color: isToday 
                ? AppTheme.primary 
                : (isDark ? AppTheme.warmGray500 : AppTheme.warmGray400),
            fontWeight: isToday ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
        const SizedBox(height: AppTheme.space8),
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isActive 
                ? AppTheme.success 
                : (isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray100),
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            border: isToday 
                ? Border.all(color: AppTheme.primary, width: 2) 
                : null,
          ),
          child: isActive 
              ? Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: 20,
                ).animate().scale(
                  begin: const Offset(0, 0),
                  end: const Offset(1, 1),
                  duration: 300.ms,
                  curve: Curves.elasticOut,
                )
              : null,
        ),
      ],
    );
  }
}
