import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:math' as math;
import '../../design_system/app_theme.dart';

// ═══════════════════════════════════════════════════════════════════════════
// 1. YEARLY READING JOURNEY - Organic Flow Chart
// ═══════════════════════════════════════════════════════════════════════════
// UX: Flowing area chart resembles a mountain range - emotional connection
// to the reader's "journey" through the year with peaks for productive months.

class YearlyReadingJourney extends StatefulWidget {
  final Map<int, int> monthlyData;
  final int yearlyGoal;
  final bool isDark;

  const YearlyReadingJourney({
    super.key,
    required this.monthlyData,
    required this.yearlyGoal,
    required this.isDark,
  });

  @override
  State<YearlyReadingJourney> createState() => _YearlyReadingJourneyState();
}

class _YearlyReadingJourneyState extends State<YearlyReadingJourney>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalRead = widget.monthlyData.values.fold(0, (a, b) => a + b);
    final progress = totalRead / widget.yearlyGoal;
    final maxBooks = widget.monthlyData.values.isEmpty 
        ? 5.0 
        : widget.monthlyData.values.reduce(math.max).toDouble();

    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: widget.isDark
              ? [AppTheme.darkSurfaceElevated, AppTheme.darkSurface]
              : [AppTheme.white, AppTheme.warmGray50],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
        boxShadow: widget.isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Okuma Yolculuğun',
                    style: AppTheme.labelMedium.copyWith(
                      color: widget.isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: AppTheme.space4),
                  AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) => Text(
                      '${(totalRead * _animation.value).round()} / ${widget.yearlyGoal}',
                      style: AppTheme.displaySmall.copyWith(
                        color: widget.isDark ? AppTheme.white : AppTheme.warmGray900,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              _buildProgressRing(progress),
            ],
          ),
          const SizedBox(height: AppTheme.space24),
          SizedBox(
            height: 180,
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) => _buildChart(maxBooks),
            ),
          ),
          const SizedBox(height: AppTheme.space16),
          _buildMotivationalMessage(progress, totalRead),
        ],
      ),
    );
  }

  Widget _buildProgressRing(double progress) {
    return SizedBox(
      width: 70,
      height: 70,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final animatedProgress = progress * _animation.value;
          return Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: 1,
                strokeWidth: 6,
                backgroundColor: widget.isDark
                    ? AppTheme.warmGray700.withValues(alpha: 0.3)
                    : AppTheme.warmGray200,
                color: Colors.transparent,
              ),
              CircularProgressIndicator(
                value: animatedProgress.clamp(0.0, 1.0),
                strokeWidth: 6,
                strokeCap: StrokeCap.round,
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(
                  animatedProgress >= 1.0 ? AppTheme.success : AppTheme.primary,
                ),
              ),
              Text(
                '${(animatedProgress * 100).round()}%',
                style: AppTheme.titleMedium.copyWith(
                  color: widget.isDark ? AppTheme.white : AppTheme.warmGray900,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildChart(double maxBooks) {
    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: maxBooks > 0 ? maxBooks / 4 : 1,
          getDrawingHorizontalLine: (value) => FlLine(
            color: widget.isDark
                ? AppTheme.warmGray700.withValues(alpha: 0.3)
                : AppTheme.warmGray200.withValues(alpha: 0.5),
            strokeWidth: 1,
            dashArray: [5, 5],
          ),
        ),
        titlesData: FlTitlesData(
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                const months = ['O', 'Ş', 'M', 'N', 'M', 'H', 'T', 'A', 'E', 'E', 'K', 'A'];
                if (value.toInt() >= 0 && value.toInt() < 12) {
                  final isCurrentMonth = value.toInt() == DateTime.now().month - 1;
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      months[value.toInt()],
                      style: AppTheme.labelSmall.copyWith(
                        color: isCurrentMonth
                            ? AppTheme.primary
                            : (widget.isDark ? AppTheme.warmGray500 : AppTheme.warmGray400),
                        fontWeight: isCurrentMonth ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        minX: 0,
        maxX: 11,
        minY: 0,
        maxY: maxBooks + 1,
        lineBarsData: [
          LineChartBarData(
            spots: List.generate(12, (index) {
              final value = (widget.monthlyData[index + 1] ?? 0) * _animation.value;
              return FlSpot(index.toDouble(), value);
            }),
            isCurved: true,
            curveSmoothness: 0.35,
            color: AppTheme.primary,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, barData, index) {
                final hasData = (widget.monthlyData[index + 1] ?? 0) > 0;
                return FlDotCirclePainter(
                  radius: hasData ? 4 : 0,
                  color: AppTheme.white,
                  strokeWidth: 2,
                  strokeColor: AppTheme.primary,
                );
              },
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppTheme.primary.withValues(alpha: 0.3),
                  AppTheme.primary.withValues(alpha: 0.05),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMotivationalMessage(double progress, int totalRead) {
    String message;
    IconData icon;
    Color color;

    if (progress >= 1.0) {
      message = 'Tebrikler! 🎉 Hedefini aştın!';
      icon = Icons.emoji_events_rounded;
      color = AppTheme.success;
    } else if (progress >= 0.75) {
      message = 'Harika gidiyorsun! Son düzlüğe girdin.';
      icon = Icons.rocket_launch_rounded;
      color = AppTheme.primary;
    } else if (progress >= 0.5) {
      message = 'Yarıyı geçtin! Devam et.';
      icon = Icons.trending_up_rounded;
      color = AppTheme.secondary;
    } else if (totalRead > 0) {
      message = 'Her kitap bir adım. Devam et!';
      icon = Icons.menu_book_rounded;
      color = AppTheme.warmGray500;
    } else {
      message = 'İlk kitabını ekleyerek başla!';
      icon = Icons.add_circle_outline_rounded;
      color = AppTheme.warmGray400;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.space16, vertical: AppTheme.space12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: AppTheme.space12),
          Expanded(
            child: Text(
              message,
              style: AppTheme.bodyMedium.copyWith(
                color: widget.isDark ? AppTheme.warmGray200 : AppTheme.warmGray700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 800.ms).slideX(begin: -0.1, end: 0);
  }
}
