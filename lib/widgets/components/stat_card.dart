import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../design_system/app_theme.dart';
import '../../generated/l10n/app_localizations.dart';

class StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData? icon;
  final Color? iconColor;
  final Color? backgroundColor;
  final bool useGradient;
  final VoidCallback? onTap;

  const StatCard({
    super.key,
    required this.value,
    required this.label,
    this.icon,
    this.iconColor,
    this.backgroundColor,
    this.useGradient = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space20),
        decoration: BoxDecoration(
          color: useGradient ? null : (backgroundColor ?? (isDark ? AppTheme.darkSurface : AppTheme.white)),
          gradient: useGradient ? AppTheme.heroGradient : null,
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          boxShadow: isDark ? null : AppTheme.shadowMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Container(
                padding: const EdgeInsets.all(AppTheme.space10),
                decoration: BoxDecoration(
                  color: useGradient 
                      ? Colors.white.withOpacity(0.2)
                      : (iconColor ?? AppTheme.primary).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
                child: Icon(
                  icon,
                  size: AppTheme.iconMd,
                  color: useGradient ? Colors.white : (iconColor ?? AppTheme.primary),
                ),
              ),
              const SizedBox(height: AppTheme.space16),
            ],
            Text(
              value,
              style: AppTheme.statNumber.copyWith(
                color: useGradient ? Colors.white : (isDark ? AppTheme.white : AppTheme.warmGray900),
                fontSize: 36,
              ),
            ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.2, end: 0),
            const SizedBox(height: AppTheme.space4),
            Text(
              label,
              style: AppTheme.labelMedium.copyWith(
                color: useGradient 
                    ? Colors.white.withOpacity(0.9)
                    : (isDark ? AppTheme.warmGray400 : AppTheme.warmGray600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MiniStatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color? color;

  const MiniStatCard({
    super.key,
    required this.value,
    required this.label,
    required this.icon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveColor = color ?? AppTheme.primary;

    return Container(
      padding: const EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: isDark ? null : AppTheme.shadowSm,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.space10),
            decoration: BoxDecoration(
              color: effectiveColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: Icon(
              icon,
              size: AppTheme.iconSm,
              color: effectiveColor,
            ),
          ),
          const SizedBox(width: AppTheme.space12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: AppTheme.titleLarge.copyWith(
                    fontWeight: FontWeight.w700,
                    color: isDark ? AppTheme.white : AppTheme.warmGray900,
                  ),
                ),
                Text(
                  label,
                  style: AppTheme.labelSmall.copyWith(
                    color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StreakCard extends StatelessWidget {
  final int currentStreak;
  final int longestStreak;
  final bool isActive;

  const StreakCard({
    super.key,
    required this.currentStreak,
    required this.longestStreak,
    this.isActive = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      decoration: BoxDecoration(
        gradient: isActive ? AppTheme.heroGradient : null,
        color: isActive ? null : (isDark ? AppTheme.darkSurface : AppTheme.warmGray200),
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: isActive ? AppTheme.shadowPrimary : null,
      ),
      child: Row(
        children: [
          // Flame icon with animation
          Container(
            padding: const EdgeInsets.all(AppTheme.space12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(isActive ? 0.2 : 0.5),
              borderRadius: BorderRadius.circular(AppTheme.radiusFull),
            ),
            child: Icon(
              Icons.local_fire_department_rounded,
              size: 32,
              color: isActive ? Colors.white : AppTheme.warmGray500,
            ),
          ).animate(
            onPlay: (controller) => isActive ? controller.repeat(reverse: true) : null,
          ).scale(
            begin: const Offset(1, 1),
            end: const Offset(1.1, 1.1),
            duration: 800.ms,
          ),
          const SizedBox(width: AppTheme.space16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.daysCount(currentStreak),
                  style: AppTheme.headlineMedium.copyWith(
                    color: isActive ? Colors.white : AppTheme.warmGray600,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!.readingStreakLabel,
                  style: AppTheme.labelMedium.copyWith(
                    color: isActive ? Colors.white.withOpacity(0.9) : AppTheme.warmGray500,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '$longestStreak',
                style: AppTheme.titleLarge.copyWith(
                  color: isActive ? Colors.white : AppTheme.warmGray600,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                AppLocalizations.of(context)!.longestStreak,
                style: AppTheme.labelSmall.copyWith(
                  color: isActive ? Colors.white.withOpacity(0.8) : AppTheme.warmGray500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
