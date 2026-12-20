import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    this.size = 48,
    this.color = Colors.white,
    this.progress = 1,
    super.key,
  });

  final double size;
  final Color color;
  final double progress;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _AppLogoPainter(color, progress)),
  );
}

class _AppLogoPainter extends CustomPainter {
  const _AppLogoPainter(this.color, this.progress);

  final Color color;
  final double progress;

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
    final paint = Paint()..color = color.withValues(alpha: progress);
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-math.pi / 4);
    canvas.translate(-center.dx, -center.dy);
    canvas.drawRRect(pill, paint);
    if (progress > 0.2) {
      canvas.drawLine(
        Offset(center.dx, center.dy - size.height * 0.15),
        Offset(center.dx, center.dy + size.height * 0.15),
        Paint()
          ..color = AppLogoAccent.color
          ..strokeWidth = size.width * 0.06,
      );
    }
    canvas.restore();
    if (progress > 0.45) {
      canvas.drawCircle(
        Offset(size.width * 0.78, size.height * 0.22),
        size.width * 0.055,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_AppLogoPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.progress != progress;
}

class AppLogoAccent {
  static const color = AppColors.indigo;
}
