import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../design_system/app_theme.dart';

// ═══════════════════════════════════════════════════════════════════════════
// GENRE DISTRIBUTION - Organic Bubble Chart
// ═══════════════════════════════════════════════════════════════════════════
// UX: Instead of pie chart, organic bubble layout feels more playful and
// less corporate. Bubble size = genre proportion. Soft colors create harmony.

class GenreDistributionBubbles extends StatefulWidget {
  final Map<String, int> genreData;
  final bool isDark;

  const GenreDistributionBubbles({
    super.key,
    required this.genreData,
    required this.isDark,
  });

  @override
  State<GenreDistributionBubbles> createState() => _GenreDistributionBubblesState();
}

class _GenreDistributionBubblesState extends State<GenreDistributionBubbles>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  static final List<Color> _genreColors = [
    AppTheme.primary,
    AppTheme.secondary,
    AppTheme.accent,
    AppTheme.amber500,
    AppTheme.success,
    const Color(0xFF8B5CF6),
    const Color(0xFFEC4899),
    const Color(0xFF06B6D4),
  ];

  static const _genreIcons = {
    'Roman': Icons.auto_stories_rounded,
    'Bilim Kurgu': Icons.rocket_launch_rounded,
    'Fantastik': Icons.auto_awesome_rounded,
    'Tarih': Icons.history_edu_rounded,
    'Biyografi': Icons.person_rounded,
    'Kişisel Gelişim': Icons.psychology_rounded,
    'Bilim': Icons.science_rounded,
    'Felsefe': Icons.lightbulb_rounded,
    'Şiir': Icons.format_quote_rounded,
    'Polisiye': Icons.search_rounded,
    'Korku': Icons.nightlight_rounded,
    'Aşk': Icons.favorite_rounded,
  };

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.genreData.isEmpty) {
      return _EmptyGenreState(isDark: widget.isDark);
    }

    final total = widget.genreData.values.fold(0, (a, b) => a + b);
    final sortedGenres = widget.genreData.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      decoration: BoxDecoration(
        color: widget.isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
        boxShadow: widget.isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tür Dağılımı',
            style: AppTheme.labelMedium.copyWith(
              color: widget.isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: AppTheme.space20),
          SizedBox(
            height: 200,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) => CustomPaint(
                size: const Size(double.infinity, 200),
                painter: _BubblePainter(
                  genres: sortedGenres,
                  total: total,
                  colors: _genreColors,
                  progress: _controller.value,
                  isDark: widget.isDark,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppTheme.space20),
          Wrap(
            spacing: AppTheme.space12,
            runSpacing: AppTheme.space8,
            children: sortedGenres.take(6).toList().asMap().entries.map((entry) {
              final index = entry.key;
              final genre = entry.value;
              final percentage = (genre.value / total * 100).round();
              final color = _genreColors[index % _genreColors.length];
              final icon = _genreIcons[genre.key] ?? Icons.book_rounded;

              return _GenreLegendItem(
                name: genre.key,
                percentage: percentage,
                color: color,
                icon: icon,
                isDark: widget.isDark,
                delay: index * 100,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _BubblePainter extends CustomPainter {
  final List<MapEntry<String, int>> genres;
  final int total;
  final List<Color> colors;
  final double progress;
  final bool isDark;

  _BubblePainter({
    required this.genres,
    required this.total,
    required this.colors,
    required this.progress,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (genres.isEmpty) return;

    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.height / 2 - 20;
    var currentAngle = -3.14159 / 2;
    
    for (var i = 0; i < genres.length && i < 8; i++) {
      final genre = genres[i];
      final proportion = genre.value / total;
      final radius = (20.0 > maxRadius * proportion.clamp(0.0, 1.0) * 1.8 
          ? 20.0 
          : maxRadius * proportion.clamp(0.0, 1.0) * 1.8) * progress;
      
      final distance = maxRadius * 0.5 + (i * 15);
      final x = center.dx + (currentAngle).cos() * distance * 0.6;
      final y = center.dy + (currentAngle).sin() * distance * 0.8;
      
      final bubbleCenter = Offset(
        x.clamp(radius + 10, size.width - radius - 10), 
        y.clamp(radius + 10, size.height - radius - 10),
      );
      
      // Shadow
      final shadowPaint = Paint()
        ..color = colors[i % colors.length].withValues(alpha: 0.2)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawCircle(bubbleCenter + const Offset(2, 4), radius, shadowPaint);
      
      // Gradient fill
      final gradient = RadialGradient(
        colors: [
          colors[i % colors.length].withValues(alpha: 0.9),
          colors[i % colors.length],
        ],
      );
      
      final paint = Paint()
        ..shader = gradient.createShader(
          Rect.fromCircle(center: bubbleCenter, radius: radius),
        );
      
      canvas.drawCircle(bubbleCenter, radius, paint);
      
      // Inner highlight
      final highlightPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.3);
      
      canvas.drawCircle(
        bubbleCenter - Offset(radius * 0.3, radius * 0.3),
        radius * 0.2,
        highlightPaint,
      );
      
      currentAngle += 3.14159 * 0.4 + (i * 0.1);
    }
  }

  @override
  bool shouldRepaint(covariant _BubblePainter oldDelegate) => oldDelegate.progress != progress;
}

extension on double {
  double cos() => _cos(this);
  double sin() => _sin(this);
}

double _cos(double x) {
  double result = 1.0;
  double term = 1.0;
  for (int i = 1; i <= 10; i++) {
    term *= -x * x / ((2 * i - 1) * (2 * i));
    result += term;
  }
  return result;
}

double _sin(double x) {
  double result = x;
  double term = x;
  for (int i = 1; i <= 10; i++) {
    term *= -x * x / ((2 * i) * (2 * i + 1));
    result += term;
  }
  return result;
}

class _GenreLegendItem extends StatelessWidget {
  final String name;
  final int percentage;
  final Color color;
  final IconData icon;
  final bool isDark;
  final int delay;

  const _GenreLegendItem({
    required this.name,
    required this.percentage,
    required this.color,
    required this.icon,
    required this.isDark,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.space12, vertical: AppTheme.space8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: AppTheme.space6),
          Text(
            name,
            style: AppTheme.labelSmall.copyWith(
              color: isDark ? AppTheme.warmGray200 : AppTheme.warmGray700,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: AppTheme.space4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.space6, vertical: AppTheme.space2),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            ),
            child: Text(
              '$percentage%',
              style: AppTheme.labelSmall.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    ).animate(delay: Duration(milliseconds: delay))
      .fadeIn(duration: 300.ms)
      .slideX(begin: -0.1, end: 0);
  }
}

class _EmptyGenreState extends StatelessWidget {
  final bool isDark;

  const _EmptyGenreState({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space24),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
        boxShadow: isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(
        children: [
          Icon(
            Icons.pie_chart_outline_rounded,
            size: 48,
            color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray300,
          ),
          const SizedBox(height: AppTheme.space12),
          Text(
            'Henüz tür verisi yok',
            style: AppTheme.bodyMedium.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
            ),
          ),
          const SizedBox(height: AppTheme.space4),
          Text(
            'Kitaplarına tür ekleyerek\nistatistiklerini zenginleştir',
            textAlign: TextAlign.center,
            style: AppTheme.bodySmall.copyWith(
              color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
            ),
          ),
        ],
      ),
    );
  }
}
