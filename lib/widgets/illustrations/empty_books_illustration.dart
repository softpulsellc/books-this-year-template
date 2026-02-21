import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../design_system/app_theme.dart';

/// Empty State Illustration - No Books
/// Style: Soft, editorial, bookish - minimal lines with warm tones
/// Shows an elegant empty bookshelf with subtle decorative elements

class EmptyBooksIllustration extends StatelessWidget {
  final double size;
  final bool isDark;

  const EmptyBooksIllustration({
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
        painter: _EmptyBooksPainter(isDark: isDark),
        size: Size(size, size),
      ),
    );
  }
}

class _EmptyBooksPainter extends CustomPainter {
  final bool isDark;

  _EmptyBooksPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final centerX = w / 2;
    final centerY = h / 2;

    // Colors
    final shelfColor = isDark ? AppTheme.warmGray600 : AppTheme.warmGray300;
    final shelfShadow = isDark ? AppTheme.warmGray700 : AppTheme.warmGray200;
    final accentColor = AppTheme.primary.withValues(alpha: 0.6);
    final plantColor = isDark ? AppTheme.secondaryLight : AppTheme.secondary;
    final potColor = isDark ? AppTheme.warmGray500 : AppTheme.warmGray400;

    // === BOOKSHELF ===
    // Main shelf board
    final shelfPaint = Paint()
      ..color = shelfColor
      ..style = PaintingStyle.fill;

    final shelfPath = Path();
    final shelfY = centerY + h * 0.15;
    final shelfWidth = w * 0.7;
    final shelfHeight = h * 0.03;
    
    shelfPath.moveTo(centerX - shelfWidth / 2, shelfY);
    shelfPath.lineTo(centerX + shelfWidth / 2, shelfY);
    shelfPath.lineTo(centerX + shelfWidth / 2, shelfY + shelfHeight);
    shelfPath.lineTo(centerX - shelfWidth / 2, shelfY + shelfHeight);
    shelfPath.close();
    
    canvas.drawPath(shelfPath, shelfPaint);

    // Shelf shadow/depth
    final shadowPaint = Paint()
      ..color = shelfShadow
      ..style = PaintingStyle.fill;

    final shadowPath = Path();
    shadowPath.moveTo(centerX - shelfWidth / 2, shelfY + shelfHeight);
    shadowPath.lineTo(centerX + shelfWidth / 2, shelfY + shelfHeight);
    shadowPath.lineTo(centerX + shelfWidth / 2 - 4, shelfY + shelfHeight + 6);
    shadowPath.lineTo(centerX - shelfWidth / 2 + 4, shelfY + shelfHeight + 6);
    shadowPath.close();
    
    canvas.drawPath(shadowPath, shadowPaint);

    // Shelf brackets (minimal L-shapes)
    final bracketPaint = Paint()
      ..color = shelfColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    // Left bracket
    canvas.drawLine(
      Offset(centerX - shelfWidth / 2 + 15, shelfY + shelfHeight + 6),
      Offset(centerX - shelfWidth / 2 + 15, shelfY + shelfHeight + 20),
      bracketPaint,
    );
    canvas.drawLine(
      Offset(centerX - shelfWidth / 2 + 15, shelfY + shelfHeight + 20),
      Offset(centerX - shelfWidth / 2 + 25, shelfY + shelfHeight + 20),
      bracketPaint,
    );

    // Right bracket
    canvas.drawLine(
      Offset(centerX + shelfWidth / 2 - 15, shelfY + shelfHeight + 6),
      Offset(centerX + shelfWidth / 2 - 15, shelfY + shelfHeight + 20),
      bracketPaint,
    );
    canvas.drawLine(
      Offset(centerX + shelfWidth / 2 - 15, shelfY + shelfHeight + 20),
      Offset(centerX + shelfWidth / 2 - 25, shelfY + shelfHeight + 20),
      bracketPaint,
    );

    // === SINGLE LEANING BOOK (to show emptiness) ===
    final bookPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill;

    canvas.save();
    canvas.translate(centerX - shelfWidth / 4, shelfY);
    canvas.rotate(-0.15); // Slight lean
    
    // Book spine
    final bookPath = Path();
    bookPath.addRRect(RRect.fromRectAndRadius(
      Rect.fromLTWH(-8, -45, 16, 45),
      const Radius.circular(2),
    ));
    canvas.drawPath(bookPath, bookPaint);
    
    // Book pages edge (lighter)
    final pagesPaint = Paint()
      ..color = isDark ? AppTheme.warmGray400 : AppTheme.cream
      ..style = PaintingStyle.fill;
    
    canvas.drawRect(Rect.fromLTWH(-6, -43, 2, 41), pagesPaint);
    
    canvas.restore();

    // === SMALL PLANT/SUCCULENT ===
    // Pot
    final potPaint = Paint()
      ..color = potColor
      ..style = PaintingStyle.fill;

    final potPath = Path();
    final potX = centerX + shelfWidth / 4;
    final potY = shelfY;
    
    potPath.moveTo(potX - 12, potY - 20);
    potPath.lineTo(potX + 12, potY - 20);
    potPath.lineTo(potX + 10, potY);
    potPath.lineTo(potX - 10, potY);
    potPath.close();
    
    canvas.drawPath(potPath, potPaint);

    // Pot rim
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(potX - 14, potY - 24, 28, 6),
        const Radius.circular(2),
      ),
      potPaint,
    );

    // Plant leaves (simple elegant curves)
    final plantPaint = Paint()
      ..color = plantColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    // Center leaf
    final leaf1 = Path();
    leaf1.moveTo(potX, potY - 24);
    leaf1.quadraticBezierTo(potX, potY - 45, potX, potY - 50);
    canvas.drawPath(leaf1, plantPaint);

    // Left leaf
    final leaf2 = Path();
    leaf2.moveTo(potX - 2, potY - 24);
    leaf2.quadraticBezierTo(potX - 15, potY - 38, potX - 12, potY - 48);
    canvas.drawPath(leaf2, plantPaint);

    // Right leaf
    final leaf3 = Path();
    leaf3.moveTo(potX + 2, potY - 24);
    leaf3.quadraticBezierTo(potX + 15, potY - 38, potX + 12, potY - 48);
    canvas.drawPath(leaf3, plantPaint);

    // === DECORATIVE DOTS (subtle) ===
    final dotPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;

    // Scattered dots above shelf
    canvas.drawCircle(Offset(centerX - 50, centerY - 30), 3, dotPaint);
    canvas.drawCircle(Offset(centerX + 40, centerY - 45), 2, dotPaint);
    canvas.drawCircle(Offset(centerX - 30, centerY - 55), 2.5, dotPaint);
    canvas.drawCircle(Offset(centerX + 55, centerY - 25), 2, dotPaint);

    // === SUBTLE CURVED LINE (editorial flourish) ===
    final flourishPaint = Paint()
      ..color = isDark 
          ? AppTheme.warmGray600.withValues(alpha: 0.5)
          : AppTheme.warmGray300.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    final flourish = Path();
    flourish.moveTo(centerX - 60, centerY - 70);
    flourish.quadraticBezierTo(centerX, centerY - 85, centerX + 60, centerY - 70);
    canvas.drawPath(flourish, flourishPaint);
  }

  @override
  bool shouldRepaint(covariant _EmptyBooksPainter oldDelegate) {
    return oldDelegate.isDark != isDark;
  }
}

/// Animated version with subtle floating effect
class AnimatedEmptyBooksIllustration extends StatefulWidget {
  final double size;
  final bool isDark;

  const AnimatedEmptyBooksIllustration({
    super.key,
    this.size = 200,
    required this.isDark,
  });

  @override
  State<AnimatedEmptyBooksIllustration> createState() => 
      _AnimatedEmptyBooksIllustrationState();
}

class _AnimatedEmptyBooksIllustrationState 
    extends State<AnimatedEmptyBooksIllustration>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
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
        return Transform.translate(
          offset: Offset(0, math.sin(_controller.value * math.pi) * 4),
          child: EmptyBooksIllustration(
            size: widget.size,
            isDark: widget.isDark,
          ),
        );
      },
    );
  }
}
