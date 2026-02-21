import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../design_system/app_theme.dart';

/// Goal Achieved Illustration
/// Style: Celebratory but elegant - trophy/laurel with stacked books
/// Conveys accomplishment without being childish

class GoalAchievedIllustration extends StatelessWidget {
  final double size;
  final bool isDark;

  const GoalAchievedIllustration({
    super.key,
    this.size = 200,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _GoalAchievedPainter(isDark: isDark),
        size: Size(size, size),
      ),
    );
  }
}

class _GoalAchievedPainter extends CustomPainter {
  final bool isDark;

  _GoalAchievedPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final centerX = w / 2;
    final centerY = h / 2;

    // Colors
    final goldPrimary = AppTheme.amber500;
    final goldLight = AppTheme.amber300;
    final goldDark = AppTheme.amber600;
    final bookColors = [
      AppTheme.primary,
      AppTheme.secondary,
      AppTheme.accent,
    ];
    final laurelColor = isDark ? AppTheme.secondaryLight : AppTheme.secondary;
    final starColor = goldLight.withValues(alpha: 0.6);

    // === STACKED BOOKS BASE ===
    final booksY = centerY + 35;
    
    // Bottom book (widest)
    _drawBook(
      canvas,
      centerX,
      booksY,
      width: 80,
      height: 14,
      color: bookColors[0],
      isDark: isDark,
    );

    // Middle book
    _drawBook(
      canvas,
      centerX - 5,
      booksY - 16,
      width: 70,
      height: 14,
      color: bookColors[1],
      isDark: isDark,
    );

    // Top book
    _drawBook(
      canvas,
      centerX + 3,
      booksY - 32,
      width: 60,
      height: 14,
      color: bookColors[2],
      isDark: isDark,
    );

    // === TROPHY/CUP ===
    final trophyY = booksY - 50;
    
    // Trophy cup body
    final cupPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [goldLight, goldPrimary, goldDark],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromLTWH(centerX - 25, trophyY - 45, 50, 45));

    final cupPath = Path();
    cupPath.moveTo(centerX - 22, trophyY - 45);
    cupPath.quadraticBezierTo(centerX - 25, trophyY - 20, centerX - 15, trophyY - 5);
    cupPath.lineTo(centerX + 15, trophyY - 5);
    cupPath.quadraticBezierTo(centerX + 25, trophyY - 20, centerX + 22, trophyY - 45);
    cupPath.close();
    canvas.drawPath(cupPath, cupPaint);

    // Trophy rim
    final rimPaint = Paint()
      ..color = goldDark
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(centerX, trophyY - 47), width: 50, height: 6),
        const Radius.circular(3),
      ),
      rimPaint,
    );

    // Trophy stem
    final stemPaint = Paint()
      ..color = goldPrimary
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(centerX, trophyY), width: 10, height: 12),
        const Radius.circular(2),
      ),
      stemPaint,
    );

    // Trophy base
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(centerX, trophyY + 8), width: 30, height: 6),
        const Radius.circular(2),
      ),
      rimPaint,
    );

    // Trophy handles
    final handlePaint = Paint()
      ..color = goldPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    // Left handle
    final leftHandle = Path();
    leftHandle.moveTo(centerX - 22, trophyY - 38);
    leftHandle.quadraticBezierTo(centerX - 35, trophyY - 35, centerX - 35, trophyY - 25);
    leftHandle.quadraticBezierTo(centerX - 35, trophyY - 15, centerX - 22, trophyY - 15);
    canvas.drawPath(leftHandle, handlePaint);

    // Right handle
    final rightHandle = Path();
    rightHandle.moveTo(centerX + 22, trophyY - 38);
    rightHandle.quadraticBezierTo(centerX + 35, trophyY - 35, centerX + 35, trophyY - 25);
    rightHandle.quadraticBezierTo(centerX + 35, trophyY - 15, centerX + 22, trophyY - 15);
    canvas.drawPath(rightHandle, handlePaint);

    // === LAUREL WREATH ===
    final laurelPaint = Paint()
      ..color = laurelColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    // Left laurel branch
    _drawLaurelBranch(canvas, centerX - 50, centerY - 10, laurelPaint, isLeft: true);
    
    // Right laurel branch
    _drawLaurelBranch(canvas, centerX + 50, centerY - 10, laurelPaint, isLeft: false);

    // === STAR/SPARKLES ===
    final starPaint = Paint()
      ..color = starColor
      ..style = PaintingStyle.fill;

    // Main star above trophy
    _drawStar(canvas, centerX, trophyY - 65, 8, starPaint);
    
    // Smaller sparkles
    _drawSparkle(canvas, centerX - 40, trophyY - 55, 4, starPaint);
    _drawSparkle(canvas, centerX + 42, trophyY - 50, 3, starPaint);
    _drawSparkle(canvas, centerX - 30, trophyY - 70, 3, starPaint);
    _drawSparkle(canvas, centerX + 35, trophyY - 68, 2.5, starPaint);

    // === DECORATIVE DOTS ===
    final dotPaint = Paint()
      ..color = goldPrimary.withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(centerX - 55, centerY + 20), 2.5, dotPaint);
    canvas.drawCircle(Offset(centerX + 58, centerY + 15), 2, dotPaint);
    canvas.drawCircle(Offset(centerX - 48, centerY - 50), 2, dotPaint);
    canvas.drawCircle(Offset(centerX + 52, centerY - 45), 2.5, dotPaint);
  }

  void _drawBook(
    Canvas canvas,
    double x,
    double y, {
    required double width,
    required double height,
    required Color color,
    required bool isDark,
  }) {
    final bookPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Book body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(x, y), width: width, height: height),
        const Radius.circular(2),
      ),
      bookPaint,
    );

    // Pages edge
    final pagesPaint = Paint()
      ..color = isDark ? AppTheme.warmGray400 : AppTheme.cream
      ..style = PaintingStyle.fill;

    canvas.drawRect(
      Rect.fromLTWH(x - width / 2 + 3, y - height / 2 + 2, 3, height - 4),
      pagesPaint,
    );

    // Spine highlight
    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill;

    canvas.drawRect(
      Rect.fromLTWH(x + width / 2 - 8, y - height / 2, 2, height),
      highlightPaint,
    );
  }

  void _drawLaurelBranch(
    Canvas canvas,
    double x,
    double y,
    Paint paint, {
    required bool isLeft,
  }) {
    final direction = isLeft ? 1 : -1;
    
    // Main stem
    final stem = Path();
    stem.moveTo(x, y + 50);
    stem.quadraticBezierTo(
      x + (direction * 15),
      y + 25,
      x + (direction * 5),
      y - 30,
    );
    canvas.drawPath(stem, paint);

    // Leaves along the stem
    for (var i = 0; i < 5; i++) {
      final leafY = y + 40 - (i * 15);
      final leafX = x + (direction * (5 + i * 2));
      
      final leaf = Path();
      leaf.moveTo(leafX, leafY);
      leaf.quadraticBezierTo(
        leafX + (direction * 12),
        leafY - 5,
        leafX + (direction * 8),
        leafY - 12,
      );
      canvas.drawPath(leaf, paint);
    }
  }

  void _drawStar(Canvas canvas, double x, double y, double size, Paint paint) {
    final path = Path();
    for (var i = 0; i < 5; i++) {
      final angle = (i * 4 * math.pi / 5) - math.pi / 2;
      final point = Offset(
        x + size * math.cos(angle),
        y + size * math.sin(angle),
      );
      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawSparkle(Canvas canvas, double x, double y, double size, Paint paint) {
    // Simple 4-point sparkle
    canvas.drawLine(Offset(x - size, y), Offset(x + size, y), paint..strokeWidth = 1.5);
    canvas.drawLine(Offset(x, y - size), Offset(x, y + size), paint);
  }

  @override
  bool shouldRepaint(covariant _GoalAchievedPainter oldDelegate) {
    return oldDelegate.isDark != isDark;
  }
}

/// Animated version with celebration effect
class AnimatedGoalAchievedIllustration extends StatefulWidget {
  final double size;
  final bool isDark;

  const AnimatedGoalAchievedIllustration({
    super.key,
    this.size = 200,
    required this.isDark,
  });

  @override
  State<AnimatedGoalAchievedIllustration> createState() =>
      _AnimatedGoalAchievedIllustrationState();
}

class _AnimatedGoalAchievedIllustrationState
    extends State<AnimatedGoalAchievedIllustration>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _rotateController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    
    _rotateController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_pulseController, _rotateController]),
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            // Rotating glow behind
            Transform.rotate(
              angle: _rotateController.value * 2 * math.pi,
              child: Container(
                width: widget.size * 0.8,
                height: widget.size * 0.8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppTheme.amber500.withValues(alpha: 0.1 + (_pulseController.value * 0.1)),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            // Main illustration with pulse
            Transform.scale(
              scale: 1.0 + (_pulseController.value * 0.03),
              child: GoalAchievedIllustration(
                size: widget.size,
                isDark: widget.isDark,
              ),
            ),
          ],
        );
      },
    );
  }
}
