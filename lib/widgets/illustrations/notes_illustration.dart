import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../design_system/app_theme.dart';

/// Notes Section Illustration
/// Style: Editorial, bookish - notebook/journal with pen and coffee
/// Conveys thoughtful reflection and note-taking

class NotesIllustration extends StatelessWidget {
  final double size;
  final bool isDark;

  const NotesIllustration({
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
        painter: _NotesPainter(isDark: isDark),
        size: Size(size, size),
      ),
    );
  }
}

class _NotesPainter extends CustomPainter {
  final bool isDark;

  _NotesPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final centerX = w / 2;
    final centerY = h / 2;

    // Colors
    final notebookCover = AppTheme.primary;
    final notebookDark = AppTheme.primaryDark;
    final pageColor = isDark ? AppTheme.warmGray300 : AppTheme.cream;
    final lineColor = isDark ? AppTheme.warmGray500 : AppTheme.warmGray300;
    final penColor = isDark ? AppTheme.warmGray400 : AppTheme.warmGray700;
    final inkColor = AppTheme.secondary;
    final coffeeColor = isDark ? AppTheme.warmGray500 : AppTheme.warmGray400;

    // === NOTEBOOK ===
    final notebookX = centerX - 10;
    final notebookY = centerY + 5;
    final notebookW = 90.0;
    final notebookH = 110.0;

    // Notebook cover (slightly rotated for visual interest)
    canvas.save();
    canvas.translate(notebookX, notebookY);
    canvas.rotate(-0.05);

    // Cover shadow
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.1)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: const Offset(3, 5), width: notebookW, height: notebookH),
        const Radius.circular(4),
      ),
      shadowPaint,
    );

    // Cover
    final coverPaint = Paint()
      ..color = notebookCover
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: notebookW, height: notebookH),
        const Radius.circular(4),
      ),
      coverPaint,
    );

    // Cover spine detail
    final spinePaint = Paint()
      ..color = notebookDark
      ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(-notebookW / 2, -notebookH / 2, 8, notebookH),
      spinePaint,
    );

    // Pages (visible from side)
    final pageSidePaint = Paint()
      ..color = pageColor
      ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(-notebookW / 2 + 8, -notebookH / 2 + 3, 3, notebookH - 6),
      pageSidePaint,
    );

    // Open page on top
    final pagePaint = Paint()
      ..color = pageColor
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(-notebookW / 2 + 12, -notebookH / 2 + 5, notebookW - 18, notebookH - 10),
        const Radius.circular(2),
      ),
      pagePaint,
    );

    // Page lines
    final linePaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    for (var i = 0; i < 8; i++) {
      final lineY = -notebookH / 2 + 20 + (i * 11);
      canvas.drawLine(
        Offset(-notebookW / 2 + 18, lineY),
        Offset(notebookW / 2 - 10, lineY),
        linePaint,
      );
    }

    // Handwritten text simulation (wavy lines)
    final textPaint = Paint()
      ..color = inkColor.withValues(alpha: 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 5; i++) {
      final textY = -notebookH / 2 + 18 + (i * 11);
      final textPath = Path();
      textPath.moveTo(-notebookW / 2 + 18, textY);
      
      // Wavy line to simulate handwriting
      var x = -notebookW / 2 + 18;
      final endX = notebookW / 2 - 15 - (i % 3 == 0 ? 20 : 0);
      while (x < endX) {
        final nextX = x + 8;
        final midY = textY + (math.sin(x * 0.3) * 1.5);
        textPath.quadraticBezierTo(x + 4, midY, nextX, textY);
        x = nextX;
      }
      canvas.drawPath(textPath, textPaint);
    }

    // Bookmark ribbon
    final ribbonPaint = Paint()
      ..color = AppTheme.accent
      ..style = PaintingStyle.fill;
    final ribbon = Path();
    ribbon.moveTo(notebookW / 2 - 20, -notebookH / 2);
    ribbon.lineTo(notebookW / 2 - 15, -notebookH / 2);
    ribbon.lineTo(notebookW / 2 - 15, -notebookH / 2 - 25);
    ribbon.lineTo(notebookW / 2 - 17.5, -notebookH / 2 - 18);
    ribbon.lineTo(notebookW / 2 - 20, -notebookH / 2 - 25);
    ribbon.close();
    canvas.drawPath(ribbon, ribbonPaint);

    canvas.restore();

    // === FOUNTAIN PEN ===
    canvas.save();
    canvas.translate(centerX + 45, centerY - 20);
    canvas.rotate(0.7);

    // Pen body
    final penBodyPaint = Paint()
      ..color = penColor
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: 10, height: 70),
        const Radius.circular(3),
      ),
      penBodyPaint,
    );

    // Pen clip
    final clipPaint = Paint()
      ..color = AppTheme.amber500
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(3, -30, 3, 25),
        const Radius.circular(1),
      ),
      clipPaint,
    );

    // Pen nib
    final nibPaint = Paint()
      ..color = AppTheme.amber600
      ..style = PaintingStyle.fill;
    final nib = Path();
    nib.moveTo(-3, 35);
    nib.lineTo(3, 35);
    nib.lineTo(0, 50);
    nib.close();
    canvas.drawPath(nib, nibPaint);

    // Pen band
    canvas.drawRect(
      Rect.fromLTWH(-5, -5, 10, 4),
      clipPaint,
    );

    canvas.restore();

    // === COFFEE CUP ===
    final cupX = centerX - 55;
    final cupY = centerY - 35;

    // Cup shadow
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cupX + 2, cupY + 22), width: 35, height: 8),
      Paint()..color = Colors.black.withValues(alpha: 0.08),
    );

    // Cup body
    final cupPaint = Paint()
      ..color = coffeeColor
      ..style = PaintingStyle.fill;
    
    final cupPath = Path();
    cupPath.moveTo(cupX - 15, cupY - 15);
    cupPath.lineTo(cupX + 15, cupY - 15);
    cupPath.quadraticBezierTo(cupX + 17, cupY + 5, cupX + 12, cupY + 18);
    cupPath.lineTo(cupX - 12, cupY + 18);
    cupPath.quadraticBezierTo(cupX - 17, cupY + 5, cupX - 15, cupY - 15);
    cupPath.close();
    canvas.drawPath(cupPath, cupPaint);

    // Cup rim
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cupX, cupY - 15), width: 32, height: 8),
      cupPaint,
    );

    // Coffee surface
    final coffeePaint = Paint()
      ..color = isDark ? AppTheme.warmGray700 : AppTheme.warmGray600
      ..style = PaintingStyle.fill;
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cupX, cupY - 13), width: 26, height: 6),
      coffeePaint,
    );

    // Cup handle
    final handlePaint = Paint()
      ..color = coffeeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    
    final handlePath = Path();
    handlePath.moveTo(cupX + 15, cupY - 8);
    handlePath.quadraticBezierTo(cupX + 28, cupY - 5, cupX + 28, cupY + 5);
    handlePath.quadraticBezierTo(cupX + 28, cupY + 12, cupX + 15, cupY + 10);
    canvas.drawPath(handlePath, handlePaint);

    // Steam wisps
    final steamPaint = Paint()
      ..color = (isDark ? AppTheme.warmGray500 : AppTheme.warmGray300).withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 3; i++) {
      final steamPath = Path();
      final startX = cupX - 5 + (i * 5);
      steamPath.moveTo(startX, cupY - 20);
      steamPath.quadraticBezierTo(
        startX + 3,
        cupY - 28,
        startX - 2,
        cupY - 35,
      );
      canvas.drawPath(steamPath, steamPaint);
    }

    // === DECORATIVE ELEMENTS ===
    final dotPaint = Paint()
      ..color = AppTheme.primary.withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(centerX + 60, centerY + 40), 2.5, dotPaint);
    canvas.drawCircle(Offset(centerX - 70, centerY + 30), 2, dotPaint);
    canvas.drawCircle(Offset(centerX + 55, centerY - 55), 2, dotPaint);

    // Quote marks (editorial touch)
    final quotePaint = Paint()
      ..color = AppTheme.accent.withValues(alpha: 0.4)
      ..style = PaintingStyle.fill;

    _drawQuoteMark(canvas, centerX - 65, centerY - 50, 12, quotePaint);
  }

  void _drawQuoteMark(Canvas canvas, double x, double y, double size, Paint paint) {
    // Elegant curly quote
    final path = Path();
    path.moveTo(x, y);
    path.quadraticBezierTo(x - size * 0.3, y + size * 0.5, x, y + size);
    path.quadraticBezierTo(x + size * 0.5, y + size * 0.7, x + size * 0.3, y + size * 0.3);
    
    canvas.drawPath(path, paint..style = PaintingStyle.stroke..strokeWidth = 2);
    
    // Second quote mark
    path.reset();
    path.moveTo(x + size * 0.5, y);
    path.quadraticBezierTo(x + size * 0.2, y + size * 0.5, x + size * 0.5, y + size);
    path.quadraticBezierTo(x + size, y + size * 0.7, x + size * 0.8, y + size * 0.3);
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _NotesPainter oldDelegate) {
    return oldDelegate.isDark != isDark;
  }
}

/// Animated version with subtle writing effect
class AnimatedNotesIllustration extends StatefulWidget {
  final double size;
  final bool isDark;

  const AnimatedNotesIllustration({
    super.key,
    this.size = 200,
    required this.isDark,
  });

  @override
  State<AnimatedNotesIllustration> createState() => _AnimatedNotesIllustrationState();
}

class _AnimatedNotesIllustrationState extends State<AnimatedNotesIllustration>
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
          offset: Offset(
            math.sin(_controller.value * math.pi * 2) * 2,
            math.cos(_controller.value * math.pi) * 3,
          ),
          child: NotesIllustration(
            size: widget.size,
            isDark: widget.isDark,
          ),
        );
      },
    );
  }
}
