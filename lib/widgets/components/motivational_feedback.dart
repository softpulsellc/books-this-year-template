import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../design_system/app_theme.dart';

// ═══════════════════════════════════════════════════════════════════════════
// MOTIVATIONAL FEEDBACK SYSTEM
// ═══════════════════════════════════════════════════════════════════════════
// UX: Subtle, non-intrusive feedback that celebrates progress without
// overwhelming the user. Uses micro-interactions and contextual messages.

/// Daily streak reminder - shows at top of home screen
class DailyStreakBanner extends StatelessWidget {
  final int currentStreak;
  final bool hasReadToday;
  final VoidCallback? onTap;

  const DailyStreakBanner({
    super.key,
    required this.currentStreak,
    required this.hasReadToday,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (hasReadToday && currentStreak > 0) {
      return _StreakActiveBanner(streak: currentStreak, isDark: isDark);
    } else if (currentStreak > 0) {
      return _StreakReminderBanner(streak: currentStreak, isDark: isDark, onTap: onTap);
    } else {
      return _StartStreakBanner(isDark: isDark, onTap: onTap);
    }
  }
}

class _StreakActiveBanner extends StatelessWidget {
  final int streak;
  final bool isDark;

  const _StreakActiveBanner({required this.streak, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.space16,
        vertical: AppTheme.space12,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primary.withValues(alpha: 0.15),
            AppTheme.amber500.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(
          color: AppTheme.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.space8),
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: Icon(
              Icons.local_fire_department_rounded,
              color: AppTheme.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: AppTheme.space12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$streak günlük seri! 🔥',
                  style: AppTheme.labelLarge.copyWith(
                    color: isDark ? AppTheme.white : AppTheme.warmGray900,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Bugün okudun, harika gidiyorsun!',
                  style: AppTheme.bodySmall.copyWith(
                    color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.check_circle_rounded,
            color: AppTheme.success,
            size: 24,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2, end: 0);
  }
}

class _StreakReminderBanner extends StatelessWidget {
  final int streak;
  final bool isDark;
  final VoidCallback? onTap;

  const _StreakReminderBanner({
    required this.streak,
    required this.isDark,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap?.call();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.space16,
          vertical: AppTheme.space12,
        ),
        decoration: BoxDecoration(
          color: AppTheme.amber500.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          border: Border.all(
            color: AppTheme.amber500.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.local_fire_department_rounded,
              color: AppTheme.amber500,
              size: 24,
            ).animate(onPlay: (c) => c.repeat(reverse: true))
              .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 800.ms),
            const SizedBox(width: AppTheme.space12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$streak günlük seriyi koru!',
                    style: AppTheme.labelLarge.copyWith(
                      color: isDark ? AppTheme.white : AppTheme.warmGray900,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Bugün henüz okumadın, serini kaybetme!',
                    style: AppTheme.bodySmall.copyWith(
                      color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppTheme.amber600,
              size: 16,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).shake(hz: 2, duration: 500.ms, delay: 300.ms);
  }
}

class _StartStreakBanner extends StatelessWidget {
  final bool isDark;
  final VoidCallback? onTap;

  const _StartStreakBanner({required this.isDark, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap?.call();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.space16,
          vertical: AppTheme.space12,
        ),
        decoration: BoxDecoration(
          color: isDark 
              ? AppTheme.darkSurfaceElevated 
              : AppTheme.warmGray100,
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        ),
        child: Row(
          children: [
            Icon(
              Icons.emoji_events_outlined,
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
              size: 24,
            ),
            const SizedBox(width: AppTheme.space12),
            Expanded(
              child: Text(
                'Bugün okumaya başla ve seri oluştur!',
                style: AppTheme.bodyMedium.copyWith(
                  color: isDark ? AppTheme.warmGray300 : AppTheme.warmGray700,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
              size: 16,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 400.ms);
  }
}


/// Milestone celebration popup
class MilestoneCelebration extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onDismiss;

  const MilestoneCelebration({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.all(AppTheme.space20),
      padding: const EdgeInsets.all(AppTheme.space24),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
        boxShadow: AppTheme.shadowLg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Animated icon
          Container(
            padding: const EdgeInsets.all(AppTheme.space20),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 48),
          ).animate(onPlay: (c) => c.repeat(reverse: true, count: 3))
            .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 500.ms),
          
          const SizedBox(height: AppTheme.space20),
          
          Text(
            title,
            style: AppTheme.headlineSmall.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppTheme.space8),
          
          Text(
            subtitle,
            style: AppTheme.bodyMedium.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppTheme.space24),
          
          // Confetti dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (i) {
              final colors = [
                AppTheme.primary,
                AppTheme.amber500,
                AppTheme.secondary,
                AppTheme.accent,
                AppTheme.success,
              ];
              return Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: colors[i],
                  shape: BoxShape.circle,
                ),
              ).animate(delay: Duration(milliseconds: i * 100))
                .fadeIn()
                .scale(begin: const Offset(0, 0), end: const Offset(1, 1));
            }),
          ),
          
          const SizedBox(height: AppTheme.space24),
          
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onDismiss,
              child: const Text('Harika! 🎉'),
            ),
          ),
        ],
      ),
    ).animate()
      .fadeIn(duration: 300.ms)
      .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1), curve: Curves.easeOutBack);
  }
}


/// Progress encouragement toast
class ProgressToast extends StatelessWidget {
  final String message;
  final IconData icon;
  final Color color;

  const ProgressToast({
    super.key,
    required this.message,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.space16,
        vertical: AppTheme.space12,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurfaceHighest : AppTheme.warmGray800,
        borderRadius: BorderRadius.circular(AppTheme.radiusFull),
        boxShadow: AppTheme.shadowMd,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: AppTheme.space10),
          Text(
            message,
            style: AppTheme.labelMedium.copyWith(
              color: AppTheme.white,
            ),
          ),
        ],
      ),
    ).animate()
      .fadeIn(duration: 200.ms)
      .slideY(begin: 1, end: 0, curve: Curves.easeOutBack);
  }
}


/// Quick action suggestion card
class QuickActionSuggestion extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final bool isDark;

  const QuickActionSuggestion({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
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
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.primary.withValues(alpha: 0.1),
              AppTheme.primaryLight.withValues(alpha: 0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          border: Border.all(
            color: AppTheme.primary.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.space10),
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Icon(icon, color: AppTheme.primary, size: 20),
            ),
            const SizedBox(width: AppTheme.space12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.labelLarge.copyWith(
                      color: isDark ? AppTheme.white : AppTheme.warmGray900,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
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
              Icons.arrow_forward_rounded,
              color: AppTheme.primary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}


/// Reading time suggestion
class ReadingTimeSuggestion extends StatelessWidget {
  final int suggestedMinutes;
  final int pagesToGoal;
  final bool isDark;

  const ReadingTimeSuggestion({
    super.key,
    required this.suggestedMinutes,
    required this.pagesToGoal,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: isDark ? null : AppTheme.shadowSm,
      ),
      child: Row(
        children: [
          Icon(
            Icons.schedule_rounded,
            color: AppTheme.secondary,
            size: 24,
          ),
          const SizedBox(width: AppTheme.space12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Günlük hedefin için',
                  style: AppTheme.bodySmall.copyWith(
                    color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                  ),
                ),
                RichText(
                  text: TextSpan(
                    style: AppTheme.bodyMedium.copyWith(
                      color: isDark ? AppTheme.warmGray200 : AppTheme.warmGray700,
                    ),
                    children: [
                      TextSpan(
                        text: '$suggestedMinutes dakika ',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const TextSpan(text: 'okuman yeterli'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.space10,
              vertical: AppTheme.space6,
            ),
            decoration: BoxDecoration(
              color: AppTheme.secondary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            ),
            child: Text(
              '$pagesToGoal sayfa',
              style: AppTheme.labelSmall.copyWith(
                color: AppTheme.secondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
