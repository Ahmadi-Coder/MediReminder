import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class WaveHeader extends StatefulWidget {
  const WaveHeader({
    required this.height,
    required this.child,
    this.variant = 0,
    this.reveal = 1,
    this.animate = true,
    super.key,
  });

  final double height;
  final Widget child;
  final int variant;
  final double reveal;
  final bool animate;

  @override
  State<WaveHeader> createState() => _WaveHeaderState();
}

class _WaveHeaderState extends State<WaveHeader> with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final AnimationController _variantController;
  late double _variantStart;
  late double _variantTarget;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );
    _variantStart = widget.variant.toDouble();
    _variantTarget = _variantStart;
    _variantController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 560),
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
    if (oldWidget.variant != widget.variant) {
      final progress = Curves.easeInOutCubic.transform(
        _variantController.value,
      );
      _variantStart =
          _variantStart + (_variantTarget - _variantStart) * progress;
      _variantTarget = widget.variant.toDouble();
      final disabled = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
      if (disabled) {
        _variantStart = _variantTarget;
        _variantController.value = 1;
      } else {
        _variantController.forward(from: 0);
      }
    }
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
    _variantController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = dark
        ? const [Color(0xFF24123F), Color(0xFF4C1D95), Color(0xFF7E22CE)]
        : AppColors.authGradient;
    return SizedBox(
      height: widget.height,
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: Listenable.merge([_controller, _variantController]),
          builder: (context, _) {
            final variantProgress = Curves.easeInOutCubic.transform(
              _variantController.value,
            );
            final variant =
                _variantStart +
                (_variantTarget - _variantStart) * variantProgress;
            return CustomPaint(
              painter: _WavePainter(
                colors: colors,
                phase: _controller.value,
                variant: variant,
                reveal: widget.reveal,
              ),
              child: widget.child,
            );
          },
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
    required this.reveal,
  });

  final List<Color> colors;
  final double phase;
  final double variant;
  final double reveal;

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
      const Color(0xFFA78BFA).withValues(alpha: 0.46),
      const Color(0xFFC4B5FD).withValues(alpha: 0.4),
      const Color(0xFFE9D5FF).withValues(alpha: 0.32),
    ];
    for (var index = 0; index < waveColors.length; index++) {
      final rise = (1 - reveal) * size.height * 0.55;
      final path = Path()..moveTo(0, size.height * 0.72 + rise);
      final shift = phase * size.width + variant * 17.0 + index * 36.0;
      final variantShape = variant * 0.025;
      path.cubicTo(
        size.width * 0.24 + shift * 0.12,
        size.height * (0.50 + index * 0.035 - variantShape) + rise,
        size.width * 0.62 - shift * 0.08,
        size.height * (0.95 - index * 0.04 + variantShape) + rise,
        size.width,
        size.height * (0.66 + index * 0.04) + rise,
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
      oldDelegate.reveal != reveal ||
      !listEquals(oldDelegate.colors, colors);
}
