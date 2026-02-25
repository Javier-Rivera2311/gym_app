import 'package:flutter/material.dart';

class ActivityIcon extends StatelessWidget {
  final Color color;
  const ActivityIcon({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(36, 24),
      painter: EcgPainter(color: color),
    );
  }
}

class EcgPainter extends CustomPainter {
  final Color color;
  const EcgPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    final w = size.width;
    final h = size.height;
    final mid = h / 2;

    path.moveTo(0, mid);
    path.lineTo(w * 0.25, mid);
    path.lineTo(w * 0.35, mid - h * 0.4);
    path.lineTo(w * 0.45, mid + h * 0.4);
    path.lineTo(w * 0.55, mid - h * 0.15);
    path.lineTo(w * 0.65, mid);
    path.lineTo(w, mid);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(EcgPainter old) => old.color != color;
}
