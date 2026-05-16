import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class IntricateGauge extends StatelessWidget {
  final double progress;
  final double size;
  final String label;
  final String subLabel;

  const IntricateGauge({
    super.key,
    required this.progress,
    required this.size,
    required this.label,
    required this.subLabel,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: progress),
      duration: const Duration(milliseconds: 2000),
      curve: Curves.easeInOutQuart,
      builder: (context, value, child) {
        return CustomPaint(
          size: Size(size, size),
          painter: _GaugePainter(
            progress: value,
            primaryColor: AppColors.secondary,
            secondaryColor: AppColors.primary,
          ),
          child: SizedBox(
            width: size,
            height: size,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: (size * 0.18),
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: -1,
                  ),
                ),
                Text(
                  subLabel,
                  style: TextStyle(
                    fontSize: (size * 0.08),
                    color: Colors.white.withValues(alpha: 0.6),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double progress;
  final Color primaryColor;
  final Color secondaryColor;

  _GaugePainter({
    required this.progress,
    required this.primaryColor,
    required this.secondaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    final strokeWidth = size.width * 0.12;

    // Background track
    final trackPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
      -math.pi * 0.8,
      math.pi * 1.6,
      false,
      trackPaint,
    );

    // Progress track
    final progressPaint = Paint()
      ..shader = LinearGradient(
        colors: [primaryColor, primaryColor.withValues(alpha: 0.5)],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
      -math.pi * 0.8,
      math.pi * 1.6 * progress,
      false,
      progressPaint,
    );

    // Ticks
    final tickPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..strokeWidth = 2;

    for (var i = 0; i <= 20; i++) {
      final angle = -math.pi * 0.8 + (math.pi * 1.6 * (i / 20));
      final innerRadius = radius - strokeWidth - 10;
      final outerRadius = radius - strokeWidth - 2;

      canvas.drawLine(
        Offset(center.dx + innerRadius * math.cos(angle), center.dy + innerRadius * math.sin(angle)),
        Offset(center.dx + outerRadius * math.cos(angle), center.dy + outerRadius * math.sin(angle)),
        tickPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GaugePainter oldDelegate) => oldDelegate.progress != progress;
}
