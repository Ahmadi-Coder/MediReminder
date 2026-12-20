import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class WaveHeader extends StatefulWidget {
  const WaveHeader({
    required this.height,
    required this.child,
    this.variant = 0,
    this.animate = true,
    super.key,
  });

  final double height;
  final Widget child;
  final int variant;
  final bool animate;

  @override
  State<WaveHeader> createState() => _WaveHeaderState();
}

class _WaveHeaderState extends State<WaveHeader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimation();
  }

  @override
  void didUpdateWidget(covariant WaveHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animate != widget.animate) _syncAnimation();
  }

  void _syncAnimation() {
    final disabled = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (widget.animate && !disabled) {
      _controller.repeat();
    } else {
      _controller.stop();
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = dark
        ? const [Color(0xFF12164F), Color(0xFF28388C), Color(0xFF7545A7)]
        : AppColors.authGradient;
    return SizedBox(
      height: widget.height,
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            painter: _WavePainter(
              colors: colors,
              phase: _controller.value,
              variant: widget.variant,
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  const _WavePainter({
    required this.colors,
    required this.phase,
    required this.variant,
  });

  final List<Color> colors;
  final double phase;
  final int variant;

  @override
  void paint(Canvas canvas, Size size) {
    final background = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: colors,
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, background);

    final waveColors = [
      const Color(0xFF6C9BFF).withValues(alpha: 0.46),
      const Color(0xFFA66BF0).withValues(alpha: 0.4),
      const Color(0xFFD58BE8).withValues(alpha: 0.32),
    ];
    for (var index = 0; index < waveColors.length; index++) {
      final path = Path()..moveTo(0, size.height * 0.72);
      final shift = phase * size.width + variant * 17.0 + index * 36.0;
      path.cubicTo(
        size.width * 0.24 + shift * 0.12,
        size.height * (0.50 + index * 0.035),
        size.width * 0.62 - shift * 0.08,
        size.height * (0.95 - index * 0.04),
        size.width,
        size.height * (0.66 + index * 0.04),
      );
      path
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height)
        ..close();
      canvas.drawPath(path, Paint()..color = waveColors[index]);
    }
  }

  @override
  bool shouldRepaint(_WavePainter oldDelegate) =>
      oldDelegate.phase != phase ||
      oldDelegate.variant != variant ||
      !listEquals(oldDelegate.colors, colors);
}
