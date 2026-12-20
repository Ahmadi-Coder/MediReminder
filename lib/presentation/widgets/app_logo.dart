import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({this.size = 48, this.color = Colors.white, super.key});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _AppLogoPainter(color)),
  );
}

class _AppLogoPainter extends CustomPainter {
  const _AppLogoPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final pill = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: center,
        width: size.width * 0.66,
        height: size.height * 0.32,
      ),
      Radius.circular(size.height * 0.16),
    );
    final paint = Paint()..color = color;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-math.pi / 4);
    canvas.translate(-center.dx, -center.dy);
    canvas.drawRRect(pill, paint);
    canvas.drawLine(
      Offset(center.dx, center.dy - size.height * 0.15),
      Offset(center.dx, center.dy + size.height * 0.15),
      Paint()
        ..color = AppLogoAccent.color
        ..strokeWidth = size.width * 0.06,
    );
    canvas.restore();
    canvas.drawCircle(
      Offset(size.width * 0.78, size.height * 0.22),
      size.width * 0.055,
      paint,
    );
  }

  @override
  bool shouldRepaint(_AppLogoPainter oldDelegate) => oldDelegate.color != color;
}

class AppLogoAccent {
  static const color = Color(0xFF4F46E5);
}
