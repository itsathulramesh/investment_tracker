import 'dart:math';
import 'package:flutter/material.dart';
import 'package:investment_tracker/constants/colors.dart';

class GraphLoader extends StatefulWidget {
  const GraphLoader({super.key});

  @override
  State<GraphLoader> createState() => _GraphLoaderState();
}

class _GraphLoaderState extends State<GraphLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3), // match splash duration
    );

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    _controller.forward(); // play only once
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return CustomPaint(
          painter: GraphPainter(_animation.value),
          size: const Size(120, 80),
        );
      },
    );
  }
}

class GraphPainter extends CustomPainter {
  final double progress;
  GraphPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = BankingColors.accentTeal
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final points = [
      Offset(0, size.height * 0.8),
      Offset(size.width * 0.2, size.height * 0.6),
      Offset(size.width * 0.4, size.height * 0.7),
      Offset(size.width * 0.6, size.height * 0.4),
      Offset(size.width * 0.8, size.height * 0.5),
      Offset(size.width, size.height * 0.2),
    ];

    final currentLength = (points.length - 1) * progress;
    int lastIndex = currentLength.floor();
    double t = currentLength - lastIndex;

    Offset? nextPoint;
    Offset? prevPoint;

    if (lastIndex >= 0) {
      path.moveTo(points[0].dx, points[0].dy);
      for (int i = 1; i <= lastIndex; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }
      if (lastIndex < points.length - 1) {
        nextPoint = Offset(
          points[lastIndex].dx +
              (points[lastIndex + 1].dx - points[lastIndex].dx) * t,
          points[lastIndex].dy +
              (points[lastIndex + 1].dy - points[lastIndex].dy) * t,
        );
        prevPoint = points[lastIndex];
        path.lineTo(nextPoint.dx, nextPoint.dy);
      } else {
        // final end point
        nextPoint = points.last;
        prevPoint = points[points.length - 2];
      }
    }

    // Draw main line
    canvas.drawPath(path, paint);

    // --- Handle tip (circle while animating, arrow when complete) ---
    if (nextPoint != null && prevPoint != null) {
      if (progress < 1.0) {
        // Draw glowing circle while animating
        final circlePaint = Paint()
          ..color = BankingColors.accentTeal
          ..style = PaintingStyle.fill;
        canvas.drawCircle(nextPoint, 6, circlePaint);
      } else {
        // At end of animation → draw arrow at last point
        final arrowPaint = Paint()
          ..color = BankingColors.accentTeal
          ..style = PaintingStyle.fill;

        final dx = nextPoint.dx - prevPoint.dx;
        final dy = nextPoint.dy - prevPoint.dy;
        final angle = atan2(dy, dx);

        const arrowSize = 10.0;
        final pathArrow = Path();
        pathArrow.moveTo(nextPoint.dx, nextPoint.dy);
        pathArrow.lineTo(
          nextPoint.dx - arrowSize * cos(angle - 0.4),
          nextPoint.dy - arrowSize * sin(angle - 0.4),
        );
        pathArrow.lineTo(
          nextPoint.dx - arrowSize * cos(angle + 0.4),
          nextPoint.dy - arrowSize * sin(angle + 0.4),
        );
        pathArrow.close();

        canvas.drawPath(pathArrow, arrowPaint);
      }
    }
  }

  @override
  bool shouldRepaint(GraphPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
