import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../design_system/app_theme.dart';

// ═══════════════════════════════════════════════════════════════════════════
// PAGES PER DAY - Radial Progress with Daily Goal
// ═══════════════════════════════════════════════════════════════════════════
// UX: Radial gauge creates "filling up" sensation for daily reading quota.
// Needle animation provides satisfying feedback. Color gradient from cool
// to warm indicates progress intensity.

class DailyPagesGauge extends StatefulWidget {
  final int pagesReadToday;
  final int dailyGoal;
  final List<int> weeklyPages;
  final bool isDark;

  const DailyPagesGauge({
    super.key,
    required this.pagesReadToday,
    required this.dailyGoal,
    required this.weeklyPages,
    required this.isDark,
  });

  @override
  State<DailyPagesGauge> createState() => _DailyPagesGaugeState();
}

class _DailyPagesGaugeState extends State<DailyPagesGauge>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = (widget.pagesReadToday / widget.dailyGoal).clamp(0.0, 1.5);
    final avgPages = widget.weeklyPages.isEmpty 
        ? 0 
        : widget.weeklyPages.reduce((a, b) => a + b) ~/ widget.weeklyPages.length;

    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      decoration: BoxDecoration(
        color: widget.isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
        boxShadow: widget.isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(
        children: [
          _buildHeader(avgPages),
          const SizedBox(height: AppTheme.space16),
          _buildGauge(progress),
          const SizedBox(height: AppTheme.space8),
          _buildGoalIndicator(progress),
          const SizedBox(height: AppTheme.space20),
          _WeeklyMiniChart(
            weeklyPages: widget.weeklyPages,
            dailyGoal: widget.dailyGoal,
            isDark: widget.isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(int avgPages) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Bugünkü Okuma',
          style: AppTheme.labelMedium.copyWith(
            color: widget.isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
            letterSpacing: 1.2,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.space10, vertical: AppTheme.space4),
          decoration: BoxDecoration(
            color: widget.isDark 
                ? AppTheme.warmGray700.withValues(alpha: 0.5)
                : AppTheme.warmGray100,
            borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          ),
          child: Text(
            'Ort: $avgPages sayfa/gün',
            style: AppTheme.labelSmall.copyWith(
              color: widget.isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGauge(double progress) {
    return SizedBox(
      height: 160,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return CustomPaint(
            size: const Size(200, 160),
            painter: _GaugePainter(
              progress: progress * _animation.value,
              isDark: widget.isDark,
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${(widget.pagesReadToday * _animation.value).round()}',
                      style: AppTheme.displayMedium.copyWith(
                        color: widget.isDark ? AppTheme.white : AppTheme.warmGray900,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'sayfa',
                      style: AppTheme.bodySmall.copyWith(
                        color: widget.isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGoalIndicator(double progress) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          progress >= 1.0 ? Icons.check_circle_rounded : Icons.flag_rounded,
          color: progress >= 1.0 ? AppTheme.success : AppTheme.warmGray400,
          size: 16,
        ),
        const SizedBox(width: AppTheme.space6),
        Text(
          progress >= 1.0
              ? 'Günlük hedef tamamlandı!'
              : 'Hedef: ${widget.dailyGoal} sayfa',
          style: AppTheme.bodySmall.copyWith(
            color: progress >= 1.0
                ? AppTheme.success
                : (widget.isDark ? AppTheme.warmGray400 : AppTheme.warmGray500),
            fontWeight: progress >= 1.0 ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double progress;
  final bool isDark;

  _GaugePainter({required this.progress, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height - 20);
    final radius = size.width / 2 - 20;
    
    // Background arc
    final bgPaint = Paint()
      ..color = isDark ? AppTheme.warmGray700.withValues(alpha: 0.3) : AppTheme.warmGray200
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi,
      math.pi,
      false,
      bgPaint,
    );
    
    // Progress arc with gradient
    final progressPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    
    final sweepAngle = math.pi * progress.clamp(0.0, 1.0);
    final gradient = SweepGradient(
      startAngle: math.pi,
      endAngle: 2 * math.pi,
      colors: [AppTheme.secondary, AppTheme.primary, AppTheme.amber500],
      stops: const [0.0, 0.5, 1.0],
    );
    
    progressPaint.shader = gradient.createShader(
      Rect.fromCircle(center: center, radius: radius),
    );
    
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi,
      sweepAngle,
      false,
      progressPaint,
    );
    
    // Tick marks
    final tickPaint = Paint()
      ..color = isDark ? AppTheme.warmGray600 : AppTheme.warmGray300
      ..strokeWidth = 1;
    
    for (var i = 0; i <= 10; i++) {
      final angle = math.pi + (math.pi * i / 10);
      final innerRadius = radius - 20;
      final outerRadius = radius - 14;
      
      final start = Offset(
        center.dx + innerRadius * math.cos(angle),
        center.dy + innerRadius * math.sin(angle),
      );
      final end = Offset(
        center.dx + outerRadius * math.cos(angle),
        center.dy + outerRadius * math.sin(angle),
      );
      
      canvas.drawLine(start, end, tickPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _GaugePainter oldDelegate) => oldDelegate.progress != progress;
}

class _WeeklyMiniChart extends StatelessWidget {
  final List<int> weeklyPages;
  final int dailyGoal;
  final bool isDark;

  const _WeeklyMiniChart({
    required this.weeklyPages,
    required this.dailyGoal,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final days = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
    final maxPages = weeklyPages.isEmpty 
        ? dailyGoal.toDouble() 
        : math.max(weeklyPages.reduce(math.max).toDouble(), dailyGoal.toDouble());

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(7, (index) {
        final pages = index < weeklyPages.length ? weeklyPages[index] : 0;
        final height = maxPages > 0 ? (pages / maxPages * 40) : 0.0;
        final isToday = index == weeklyPages.length - 1;
        final metGoal = pages >= dailyGoal;

        return Column(
          children: [
            Container(
              width: 28,
              height: 44,
              alignment: Alignment.bottomCenter,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                width: 20,
                height: height + 4,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: metGoal
                        ? [AppTheme.primary, AppTheme.primaryLight]
                        : [
                            isDark ? AppTheme.warmGray600 : AppTheme.warmGray300,
                            isDark ? AppTheme.warmGray500 : AppTheme.warmGray200,
                          ],
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: AppTheme.space4),
            Text(
              days[index],
              style: AppTheme.labelSmall.copyWith(
                fontSize: 10,
                color: isToday
                    ? AppTheme.primary
                    : (isDark ? AppTheme.warmGray500 : AppTheme.warmGray400),
                fontWeight: isToday ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ],
        );
      }),
    );
  }
}
