import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../design_system/app_theme.dart';

/// Reading In Progress Illustration
/// Style: Soft, editorial, bookish - shows an open book with reading glasses
/// Conveys calm focus and the joy of being mid-read

class ReadingProgressIllustration extends StatelessWidget {
  final double size;
  final bool isDark;

  const ReadingProgressIllustration({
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
        painter: _ReadingProgressPainter(isDark: isDark),
        size: Size(size, size),
      ),
    );
  }
}

class _ReadingProgressPainter extends CustomPainter {
  final bool isDark;

  _ReadingProgressPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final centerX = w / 2;
    final centerY = h / 2;

    // Colors
    final bookCover = AppTheme.primary;
    final bookCoverDark = AppTheme.primaryDark;
    final pageColor = isDark ? AppTheme.warmGray300 : AppTheme.cream;
    final pageLines = isDark ? AppTheme.warmGray500 : AppTheme.warmGray300;
    final glassesColor = isDark ? AppTheme.warmGray400 : AppTheme.warmGray600;
    final accentDots = AppTheme.accent.withValues(alpha: 0.4);

    // === OPEN BOOK ===
    final bookY = centerY + 10;
    
    // Left page (slightly curved for realism)
    final leftPagePaint = Paint()
      ..color = pageColor
      ..style = PaintingStyle.fill;

    final leftPage = Path();
    leftPage.moveTo(centerX - 5, bookY - 50);
    leftPage.quadraticBezierTo(centerX - 50, bookY - 48, centerX - 70, bookY - 40);
    leftPage.lineTo(centerX - 70, bookY + 30);
    leftPage.quadraticBezierTo(centerX - 50, bookY + 28, centerX - 5, bookY + 30);
    leftPage.close();
    
    canvas.drawPath(leftPage, leftPagePaint);

    // Right page
    final rightPage = Path();
    rightPage.moveTo(centerX + 5, bookY - 50);
    rightPage.quadraticBezierTo(centerX + 50, bookY - 48, centerX + 70, bookY - 40);
    rightPage.lineTo(centerX + 70, bookY + 30);
    rightPage.quadraticBezierTo(centerX + 50, bookY + 28, centerX + 5, bookY + 30);
    rightPage.close();
    
    canvas.drawPath(rightPage, leftPagePaint);

    // Page shadow in center (book spine)
    final spineShadow = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          pageLines.withValues(alpha: 0.3),
          Colors.transparent,
          pageLines.withValues(alpha: 0.3),
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromLTWH(centerX - 10, bookY - 50, 20, 80));

    canvas.drawRect(
      Rect.fromLTWH(centerX - 10, bookY - 50, 20, 80),
      spineShadow,
    );

    // Text lines on left page
    final linePaint = Paint()
      ..color = pageLines
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 6; i++) {
      final lineY = bookY - 35 + (i * 10);
      final lineStart = centerX - 60 + (i % 2 == 0 ? 0 : 5);
      final lineEnd = centerX - 15 - (i % 3 == 0 ? 10 : 0);
      canvas.drawLine(
        Offset(lineStart, lineY),
        Offset(lineEnd, lineY),
        linePaint,
      );
    }

    // Text lines on right page
    for (var i = 0; i < 6; i++) {
      final lineY = bookY - 35 + (i * 10);
      final lineStart = centerX + 15 + (i % 2 == 0 ? 0 : 5);
      final lineEnd = centerX + 60 - (i % 3 == 0 ? 10 : 0);
      canvas.drawLine(
        Offset(lineStart, lineY),
        Offset(lineEnd, lineY),
        linePaint,
      );
    }

    // Book covers (visible edges)
    final coverPaint = Paint()
      ..color = bookCover
      ..style = PaintingStyle.fill;

    // Left cover edge
    final leftCover = Path();
    leftCover.moveTo(centerX - 70, bookY - 40);
    leftCover.lineTo(centerX - 75, bookY - 38);
    leftCover.lineTo(centerX - 75, bookY + 35);
    leftCover.lineTo(centerX - 70, bookY + 33);
    leftCover.close();
    canvas.drawPath(leftCover, coverPaint);

    // Right cover edge
    final rightCover = Path();
    rightCover.moveTo(centerX + 70, bookY - 40);
    rightCover.lineTo(centerX + 75, bookY - 38);
    rightCover.lineTo(centerX + 75, bookY + 35);
    rightCover.lineTo(centerX + 70, bookY + 33);
    rightCover.close();
    canvas.drawPath(rightCover, coverPaint);

    // Bottom cover edges
    final bottomCoverPaint = Paint()
      ..color = bookCoverDark
      ..style = PaintingStyle.fill;

    final leftBottom = Path();
    leftBottom.moveTo(centerX - 70, bookY + 30);
    leftBottom.lineTo(centerX - 75, bookY + 35);
    leftBottom.lineTo(centerX - 5, bookY + 37);
    leftBottom.lineTo(centerX - 5, bookY + 30);
    leftBottom.close();
    canvas.drawPath(leftBottom, bottomCoverPaint);

    final rightBottom = Path();
    rightBottom.moveTo(centerX + 70, bookY + 30);
    rightBottom.lineTo(centerX + 75, bookY + 35);
    rightBottom.lineTo(centerX + 5, bookY + 37);
    rightBottom.lineTo(centerX + 5, bookY + 30);
    rightBottom.close();
    canvas.drawPath(rightBottom, bottomCoverPaint);

    // === READING GLASSES ===
    final glassesPaint = Paint()
      ..color = glassesColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final glassesY = bookY - 70;
    
    // Left lens (rounded rectangle)
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(centerX - 22, glassesY),
          width: 28,
          height: 20,
        ),
        const Radius.circular(10),
      ),
      glassesPaint,
    );

    // Right lens
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(centerX + 22, glassesY),
          width: 28,
          height: 20,
        ),
        const Radius.circular(10),
      ),
      glassesPaint,
    );

    // Bridge
    final bridge = Path();
    bridge.moveTo(centerX - 8, glassesY - 2);
    bridge.quadraticBezierTo(centerX, glassesY - 6, centerX + 8, glassesY - 2);
    canvas.drawPath(bridge, glassesPaint);

    // Temple arms (partial)
    canvas.drawLine(
      Offset(centerX - 36, glassesY),
      Offset(centerX - 50, glassesY - 5),
      glassesPaint,
    );
    canvas.drawLine(
      Offset(centerX + 36, glassesY),
      Offset(centerX + 50, glassesY - 5),
      glassesPaint,
    );

    // === BOOKMARK RIBBON ===
    final ribbonPaint = Paint()
      ..color = AppTheme.accent
      ..style = PaintingStyle.fill;

    final ribbon = Path();
    ribbon.moveTo(centerX + 55, bookY - 48);
    ribbon.lineTo(centerX + 60, bookY - 48);
    ribbon.lineTo(centerX + 60, bookY + 50);
    ribbon.lineTo(centerX + 57.5, bookY + 42);
    ribbon.lineTo(centerX + 55, bookY + 50);
    ribbon.close();
    canvas.drawPath(ribbon, ribbonPaint);

    // === DECORATIVE ELEMENTS ===
    final dotPaint = Paint()
      ..color = accentDots
      ..style = PaintingStyle.fill;

    // Floating dots suggesting reading atmosphere
    canvas.drawCircle(Offset(centerX - 60, centerY - 60), 3, dotPaint);
    canvas.drawCircle(Offset(centerX + 65, centerY - 55), 2.5, dotPaint);
    canvas.drawCircle(Offset(centerX - 45, centerY - 75), 2, dotPaint);
    canvas.drawCircle(Offset(centerX + 50, centerY - 80), 2, dotPaint);

    // Subtle reading progress indicator (arc)
    final progressPaint = Paint()
      ..color = AppTheme.primary.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCenter(center: Offset(centerX, bookY + 55), width: 60, height: 20),
      math.pi,
      math.pi * 0.6, // 60% progress
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ReadingProgressPainter oldDelegate) {
    return oldDelegate.isDark != isDark;
  }
}

/// Animated version with page-turning effect
class AnimatedReadingProgressIllustration extends StatefulWidget {
  final double size;
  final bool isDark;

  const AnimatedReadingProgressIllustration({
    super.key,
    this.size = 200,
    required this.isDark,
  });

  @override
  State<AnimatedReadingProgressIllustration> createState() =>
      _AnimatedReadingProgressIllustrationState();
}

class _AnimatedReadingProgressIllustrationState
    extends State<AnimatedReadingProgressIllustration>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: 1.0 + (math.sin(_controller.value * math.pi) * 0.02),
          child: ReadingProgressIllustration(
            size: widget.size,
            isDark: widget.isDark,
          ),
        );
      },
    );
  }
}
