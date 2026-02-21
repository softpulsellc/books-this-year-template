import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../design_system/app_theme.dart';

// ═══════════════════════════════════════════════════════════════════════════
// READING INSIGHTS CARD - Smart Summary
// ═══════════════════════════════════════════════════════════════════════════
// UX: Personalized insights make user feel understood. AI-like summaries
// create engagement and make statistics feel more meaningful than raw numbers.

class ReadingInsightsCard extends StatelessWidget {
  final int totalBooks;
  final int totalPages;
  final int currentStreak;
  final String? favoriteGenre;
  final String? favoriteAuthor;
  final int avgPagesPerDay;
  final bool isDark;

  const ReadingInsightsCard({
    super.key,
    required this.totalBooks,
    required this.totalPages,
    required this.currentStreak,
    this.favoriteGenre,
    this.favoriteAuthor,
    required this.avgPagesPerDay,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final insights = _generateInsights();

    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [AppTheme.primaryDark.withValues(alpha: 0.3), AppTheme.darkSurfaceElevated]
              : [AppTheme.primarySurface, AppTheme.white],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
        boxShadow: isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppTheme.space10),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
                child: Icon(
                  Icons.auto_awesome_rounded,
                  color: AppTheme.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppTheme.space12),
              Text(
                'Okuma Özetlerin',
                style: AppTheme.titleMedium.copyWith(
                  color: isDark ? AppTheme.white : AppTheme.warmGray900,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.space20),
          ...insights.asMap().entries.map((entry) {
            return _InsightItem(
              insight: entry.value,
              isDark: isDark,
              delay: entry.key * 150,
            );
          }),
        ],
      ),
    );
  }

  List<_Insight> _generateInsights() {
    final insights = <_Insight>[];

    // Reading pace insight
    if (totalBooks > 0) {
      final booksPerMonth = totalBooks / DateTime.now().month;
      if (booksPerMonth >= 4) {
        insights.add(_Insight(
          icon: Icons.speed_rounded,
          color: AppTheme.success,
          text: 'Ayda ${booksPerMonth.toStringAsFixed(1)} kitap okuyorsun - harika bir tempo!',
        ));
      } else if (booksPerMonth >= 2) {
        insights.add(_Insight(
          icon: Icons.trending_up_rounded,
          color: AppTheme.primary,
          text: 'Ayda ${booksPerMonth.toStringAsFixed(1)} kitap ile istikrarlı gidiyorsun.',
        ));
      } else {
        insights.add(_Insight(
          icon: Icons.menu_book_rounded,
          color: AppTheme.secondary,
          text: 'Bu yıl $totalBooks kitap okudun. Her kitap değerli!',
        ));
      }
    }

    // Streak insight
    if (currentStreak >= 30) {
      insights.add(_Insight(
        icon: Icons.local_fire_department_rounded,
        color: AppTheme.amber500,
        text: '$currentStreak günlük seri! Alışkanlık ustası oldun 🔥',
      ));
    } else if (currentStreak >= 7) {
      insights.add(_Insight(
        icon: Icons.local_fire_department_rounded,
        color: AppTheme.primary,
        text: '$currentStreak günlük serin var. Devam et!',
      ));
    } else if (currentStreak > 0) {
      insights.add(_Insight(
        icon: Icons.wb_sunny_rounded,
        color: AppTheme.amber500,
        text: '$currentStreak günlük seri başlattın. Momentum kazan!',
      ));
    }

    // Pages insight
    if (totalPages > 5000) {
      insights.add(_Insight(
        icon: Icons.auto_stories_rounded,
        color: AppTheme.accent,
        text: '$totalPages sayfa okudun - bu ${(totalPages / 300).round()} ortalama kitap!',
      ));
    } else if (totalPages > 1000) {
      insights.add(_Insight(
        icon: Icons.auto_stories_rounded,
        color: AppTheme.secondary,
        text: '$totalPages sayfa ile güzel bir yolculuk.',
      ));
    }

    // Favorite genre insight
    if (favoriteGenre != null) {
      insights.add(_Insight(
        icon: Icons.favorite_rounded,
        color: Color(0xFFEC4899),
        text: 'En sevdiğin tür: $favoriteGenre',
      ));
    }

    // Favorite author insight
    if (favoriteAuthor != null) {
      insights.add(_Insight(
        icon: Icons.person_rounded,
        color: Color(0xFF8B5CF6),
        text: 'En çok okuduğun yazar: $favoriteAuthor',
      ));
    }

    // Daily average insight
    if (avgPagesPerDay > 0) {
      String paceDescription;
      if (avgPagesPerDay >= 50) {
        paceDescription = 'Günde $avgPagesPerDay sayfa - kitap kurdu!';
      } else if (avgPagesPerDay >= 20) {
        paceDescription = 'Günde ortalama $avgPagesPerDay sayfa okuyorsun.';
      } else {
        paceDescription = 'Her gün biraz okumak bile fark yaratır.';
      }
      insights.add(_Insight(
        icon: Icons.schedule_rounded,
        color: AppTheme.secondary,
        text: paceDescription,
      ));
    }

    // If no insights, add encouraging message
    if (insights.isEmpty) {
      insights.add(_Insight(
        icon: Icons.lightbulb_rounded,
        color: AppTheme.warmGray400,
        text: 'Kitap ekleyerek kişisel istatistiklerini oluştur!',
      ));
    }

    return insights.take(4).toList();
  }
}

class _Insight {
  final IconData icon;
  final Color color;
  final String text;

  _Insight({
    required this.icon,
    required this.color,
    required this.text,
  });
}

class _InsightItem extends StatelessWidget {
  final _Insight insight;
  final bool isDark;
  final int delay;

  const _InsightItem({
    required this.insight,
    required this.isDark,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTheme.space12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.space6),
            decoration: BoxDecoration(
              color: insight.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            ),
            child: Icon(insight.icon, color: insight.color, size: 16),
          ),
          const SizedBox(width: AppTheme.space12),
          Expanded(
            child: Text(
              insight.text,
              style: AppTheme.bodyMedium.copyWith(
                color: isDark ? AppTheme.warmGray200 : AppTheme.warmGray700,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    ).animate(delay: Duration(milliseconds: delay))
      .fadeIn(duration: 400.ms)
      .slideX(begin: 0.1, end: 0);
  }
}
