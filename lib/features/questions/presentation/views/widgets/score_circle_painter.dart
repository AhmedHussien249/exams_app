import 'dart:math';

import 'package:flutter/material.dart';

class ScoreCirclePainter extends CustomPainter {
  final int scorePercentage;
  final Color correctColor;
  final Color incorrectColor;
  final Color trackColor;
  final double strokeWidth;

  ScoreCirclePainter({
    required this.scorePercentage,
    required this.correctColor,
    required this.incorrectColor,
    required this.trackColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final correctPaint = Paint()
      ..color = correctColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final incorrectPaint = Paint()
      ..color = incorrectColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final double startAngle = -pi / 2;
    final double correctSweep = 2 * pi * (scorePercentage / 100);
    final double incorrectSweep = 2 * pi * ((100 - scorePercentage) / 100);

    canvas.drawCircle(center, radius, trackPaint);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      correctSweep,
      false,
      correctPaint,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle + correctSweep,
      incorrectSweep,
      false,
      incorrectPaint,
    );
  }

  @override
  bool shouldRepaint(covariant ScoreCirclePainter oldDelegate) {
    return oldDelegate.scorePercentage != scorePercentage ||
        oldDelegate.correctColor != correctColor ||
        oldDelegate.incorrectColor != incorrectColor ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
