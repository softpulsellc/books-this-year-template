import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../design_system/app_theme.dart';
import '../../generated/l10n/app_localizations.dart';

// ═══════════════════════════════════════════════════════════════════════════
// HABIT FORMATION NUDGES
// ═══════════════════════════════════════════════════════════════════════════
// UX: Gentle nudges that encourage reading habits without being annoying.
// Based on behavioral psychology principles for habit formation.

/// Time-based reading reminder
class ReadingTimeNudge extends StatelessWidget {
  final String timeOfDay; // 'morning', 'afternoon', 'evening'
  final String? lastBookTitle;
  final VoidCallback onContinueReading;
  final bool isDark;

  const ReadingTimeNudge({
    super.key,
    required this.timeOfDay,
    this.lastBookTitle,
    required this.onContinueReading,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final message = _getMessage();
    
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onContinueReading();
      },
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.secondary.withValues(alpha: 0.15),
              AppTheme.secondary.withValues(alpha: 0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          border: Border.all(
            color: AppTheme.secondary.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.space10),
              decoration: BoxDecoration(
                color: AppTheme.secondary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Icon(
                _getIcon(),
                color: AppTheme.secondary,
                size: 20,
              ),
            ),
            const SizedBox(width: AppTheme.space12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.$1,
                    style: AppTheme.labelMedium.copyWith(
                      color: isDark ? AppTheme.white : AppTheme.warmGray900,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (lastBookTitle != null)
                    Text(
                      message.$2,
                      style: AppTheme.bodySmall.copyWith(
                        color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                      ),
                    ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppTheme.secondary,
              size: 16,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.1, end: 0);
  }

  IconData _getIcon() {
    switch (timeOfDay) {
      case 'morning':
        return Icons.wb_sunny_rounded;
      case 'afternoon':
        return Icons.wb_cloudy_rounded;
      case 'evening':
        return Icons.nightlight_rounded;
      default:
        return Icons.menu_book_rounded;
    }
  }

  (String, String) _getMessage() {
    switch (timeOfDay) {
      case 'morning':
        return (
          'Günaydın! Okumaya hazır mısın?',
          lastBookTitle != null ? '"$lastBookTitle" seni bekliyor' : 'Bugün ne okuyacaksın?',
        );
      case 'afternoon':
        return (
          'Öğle molası zamanı',
          lastBookTitle != null ? '"$lastBookTitle" ile biraz mola ver' : 'Birkaç sayfa okumaya ne dersin?',
        );
      case 'evening':
        return (
          'Akşam okuma vakti',
          lastBookTitle != null ? '"$lastBookTitle" ile günü bitir' : 'Uyumadan önce birkaç sayfa?',
        );
      default:
        return ('Okumaya devam et', '');
    }
  }
}


/// Weekly progress summary card
class WeeklyProgressCard extends StatelessWidget {
  final int booksThisWeek;
  final int pagesThisWeek;
  final int streakDays;
  final bool isImprovement; // compared to last week
  final bool isDark;

  const WeeklyProgressCard({
    super.key,
    required this.booksThisWeek,
    required this.pagesThisWeek,
    required this.streakDays,
    required this.isImprovement,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusXl),
        boxShadow: isDark ? null : AppTheme.shadowSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.thisWeek,
                style: AppTheme.titleMedium.copyWith(
                  color: isDark ? AppTheme.white : AppTheme.warmGray900,
                ),
              ),
              if (isImprovement)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.space8,
                    vertical: AppTheme.space4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.success.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.trending_up_rounded,
                        color: AppTheme.success,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        AppLocalizations.of(context)!.keepItUp,
                        style: AppTheme.labelSmall.copyWith(
                          color: AppTheme.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppTheme.space16),
          Row(
            children: [
              Expanded(
                child: _StatItem(
                  value: '$booksThisWeek',
                  label: AppLocalizations.of(context)!.booksLabel,
                  icon: Icons.menu_book_rounded,
                  color: AppTheme.primary,
                  isDark: isDark,
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: isDark ? AppTheme.warmGray700 : AppTheme.warmGray200,
              ),
              Expanded(
                child: _StatItem(
                  value: '$pagesThisWeek',
                  label: 'Sayfa',
                  icon: Icons.auto_stories_rounded,
                  color: AppTheme.secondary,
                  isDark: isDark,
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: isDark ? AppTheme.warmGray700 : AppTheme.warmGray200,
              ),
              Expanded(
                child: _StatItem(
                  value: '$streakDays',
                  label: AppLocalizations.of(context)!.streakDaysLabel,
                  icon: Icons.local_fire_department_rounded,
                  color: AppTheme.amber500,
                  isDark: isDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;
  final bool isDark;

  const _StatItem({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: AppTheme.space6),
        Text(
          value,
          style: AppTheme.titleLarge.copyWith(
            color: isDark ? AppTheme.white : AppTheme.warmGray900,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: AppTheme.labelSmall.copyWith(
            color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray500,
          ),
        ),
      ],
    );
  }
}


/// Gentle reminder to update reading progress
class UpdateProgressNudge extends StatelessWidget {
  final String bookTitle;
  final int currentPage;
  final int totalPages;
  final int daysSinceUpdate;
  final VoidCallback onUpdate;
  final bool isDark;

  const UpdateProgressNudge({
    super.key,
    required this.bookTitle,
    required this.currentPage,
    required this.totalPages,
    required this.daysSinceUpdate,
    required this.onUpdate,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    if (daysSinceUpdate < 2) return const SizedBox.shrink();

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onUpdate();
      },
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space14),
        decoration: BoxDecoration(
          color: isDark 
              ? AppTheme.warmGray800.withValues(alpha: 0.5)
              : AppTheme.warmGray100,
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        ),
        child: Row(
          children: [
            Icon(
              Icons.update_rounded,
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
              size: 20,
            ),
            const SizedBox(width: AppTheme.space12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'İlerleme güncelle',
                    style: AppTheme.labelMedium.copyWith(
                      color: isDark ? AppTheme.warmGray300 : AppTheme.warmGray700,
                    ),
                  ),
                  Text(
                    '"$bookTitle" - $daysSinceUpdate gündür güncellenmedi',
                    style: AppTheme.bodySmall.copyWith(
                      color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                color: AppTheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              ),
              child: Text(
                'Güncelle',
                style: AppTheme.labelSmall.copyWith(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


/// Achievement unlock notification
class AchievementUnlock extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final VoidCallback onDismiss;

  const AchievementUnlock({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppTheme.space20,
        vertical: AppTheme.space8,
      ),
      padding: const EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurfaceHighest : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.shadowMd,
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.space12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ).animate(onPlay: (c) => c.repeat(reverse: true, count: 2))
            .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 400.ms),
          const SizedBox(width: AppTheme.space14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '🏆 ',
                      style: const TextStyle(fontSize: 14),
                    ),
                    Text(
                      'Başarım Açıldı!',
                      style: AppTheme.labelSmall.copyWith(
                        color: color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  style: AppTheme.titleSmall.copyWith(
                    color: isDark ? AppTheme.white : AppTheme.warmGray900,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: AppTheme.bodySmall.copyWith(
                    color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onDismiss,
            child: Icon(
              Icons.close_rounded,
              color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
              size: 20,
            ),
          ),
        ],
      ),
    ).animate()
      .fadeIn(duration: 300.ms)
      .slideY(begin: -0.5, end: 0, curve: Curves.easeOutBack)
      .then()
      .shimmer(duration: 1000.ms, color: color.withValues(alpha: 0.3));
  }
}


/// Simple encouragement messages
class EncouragementBubble extends StatelessWidget {
  final String message;
  final bool isDark;

  const EncouragementBubble({
    super.key,
    required this.message,
    required this.isDark,
  });

  /// Get contextual encouragement based on user's reading behavior
  static String getContextualMessage({
    required int booksThisYear,
    required int currentStreak,
    required int goalProgress, // percentage
  }) {
    if (currentStreak >= 7) {
      return '🔥 $currentStreak günlük seri! Muhteşem gidiyorsun!';
    }
    if (goalProgress >= 100) {
      return '🎉 Yıllık hedefini tamamladın! Yeni hedef koy?';
    }
    if (goalProgress >= 75) {
      return '🚀 Hedefe çok yaklaştın! Son hamle!';
    }
    if (goalProgress >= 50) {
      return '📚 Yarıyı geçtin! Devam et!';
    }
    if (booksThisYear > 0) {
      return '✨ Her kitap yeni bir dünya. Okumaya devam!';
    }
    return '📖 İlk adım en önemlisi. Başla!';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.space14,
        vertical: AppTheme.space10,
      ),
      decoration: BoxDecoration(
        color: isDark 
            ? AppTheme.primary.withValues(alpha: 0.15)
            : AppTheme.primarySurface,
        borderRadius: BorderRadius.circular(AppTheme.radiusFull),
      ),
      child: Text(
        message,
        style: AppTheme.bodySmall.copyWith(
          color: isDark ? AppTheme.warmGray200 : AppTheme.warmGray700,
        ),
      ),
    ).animate().fadeIn(duration: 300.ms);
  }
}
