import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'visual_effects.dart';

/// A crisp vector nautical compass rose emblem.
class CompassRoseIcon extends StatelessWidget {
  final double size;
  final Color color;

  const CompassRoseIcon({
    super.key,
    this.size = 22,
    this.color = AppColors.accent,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _CompassRosePainter(color: color, strokeOnly: false),
    );
  }
}

/// Large, ultra-subtle Grand Line compass watermark for background texture.
class GrandLineCompassWatermark extends StatelessWidget {
  final double size;

  const GrandLineCompassWatermark({super.key, this.size = 320});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.square(size),
          painter: _CompassRosePainter(
            color: AppColors.accent.withValues(alpha: 0.055),
            strokeOnly: true,
          ),
        ),
      ),
    );
  }
}

class _CompassRosePainter extends CustomPainter {
  final Color color;
  final bool strokeOnly;

  _CompassRosePainter({required this.color, required this.strokeOnly});

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;

    final ringPaint = Paint()
      ..color = color.withValues(alpha: strokeOnly ? color.a : 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeOnly ? 1.2 : 1.1;

    canvas.drawCircle(c, r * 0.88, ringPaint);
    if (strokeOnly) {
      canvas.drawCircle(c, r * 0.62, ringPaint);
    }

    final starPaint = Paint()
      ..color = color
      ..style = strokeOnly ? PaintingStyle.stroke : PaintingStyle.fill
      ..strokeWidth = 1.0;

    // 4 primary cardinal points
    final path = Path();
    for (var i = 0; i < 4; i++) {
      final angle = i * math.pi / 2;
      final tip = Offset(
        c.dx + math.cos(angle) * r * 0.94,
        c.dy + math.sin(angle) * r * 0.94,
      );
      final left = Offset(
        c.dx + math.cos(angle - math.pi / 4) * r * 0.22,
        c.dy + math.sin(angle - math.pi / 4) * r * 0.22,
      );
      final right = Offset(
        c.dx + math.cos(angle + math.pi / 4) * r * 0.22,
        c.dy + math.sin(angle + math.pi / 4) * r * 0.22,
      );
      path.moveTo(c.dx, c.dy);
      path.lineTo(left.dx, left.dy);
      path.lineTo(tip.dx, tip.dy);
      path.lineTo(right.dx, right.dy);
      path.close();
    }
    canvas.drawPath(path, starPaint);

    // Center jewel
    canvas.drawCircle(
      c,
      r * 0.1,
      Paint()..color = strokeOnly ? color : AppColors.bg,
    );
  }

  @override
  bool shouldRepaint(covariant _CompassRosePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeOnly != strokeOnly;
}

/// Minimalist, tasteful Straw Hat crest with Pirate Red ribbon.
class StrawHatCrest extends StatelessWidget {
  final double size;

  const StrawHatCrest({super.key, this.size = 28});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size * 1.4, size),
      painter: _StrawHatPainter(),
    );
  }
}

class _StrawHatPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final goldFill = Paint()
      ..color = AppColors.accent
      ..style = PaintingStyle.fill;

    final redRibbon = Paint()
      ..color = AppColors.pirateRed
      ..style = PaintingStyle.fill;

    // Crown dome
    final crownRect = Rect.fromLTWH(w * 0.24, h * 0.14, w * 0.52, h * 0.56);
    canvas.drawArc(crownRect, math.pi, math.pi, true, goldFill);
    canvas.drawRect(
      Rect.fromLTWH(w * 0.24, h * 0.42, w * 0.52, h * 0.16),
      goldFill,
    );

    // Pirate Red band
    canvas.drawRect(
      Rect.fromLTWH(w * 0.23, h * 0.50, w * 0.54, h * 0.11),
      redRibbon,
    );

    // Wide brim
    final brim = Path()
      ..moveTo(w * 0.05, h * 0.66)
      ..quadraticBezierTo(w * 0.50, h * 0.56, w * 0.95, h * 0.66)
      ..quadraticBezierTo(w * 0.50, h * 0.78, w * 0.05, h * 0.66)
      ..close();
    canvas.drawPath(brim, goldFill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Animated ocean waves with a gently sailing pirate ship silhouette.
class OceanHorizonScene extends StatefulWidget {
  final bool enabled;
  final double height;
  final bool showShip;

  const OceanHorizonScene({
    super.key,
    required this.enabled,
    this.height = 110,
    this.showShip = true,
  });

  @override
  State<OceanHorizonScene> createState() => _OceanHorizonSceneState();
}

class _OceanHorizonSceneState extends State<OceanHorizonScene>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    );
    if (widget.enabled) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant OceanHorizonScene oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.enabled && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.enabled && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: IgnorePointer(
        child: SizedBox(
          height: widget.height,
          width: double.infinity,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final t = widget.enabled ? _controller.value : 0.0;
              return CustomPaint(
                painter: _OceanHorizonPainter(
                  phase: t * math.pi * 2,
                  showShip: widget.showShip,
                ),
                size: Size.infinite,
              );
            },
          ),
        ),
      ),
    );
  }
}

class _OceanHorizonPainter extends CustomPainter {
  final double phase;
  final bool showShip;

  _OceanHorizonPainter({required this.phase, required this.showShip});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Back wave
    _drawWave(
      canvas,
      size,
      amplitude: 8,
      frequency: 1.4,
      phaseShift: phase,
      baseY: h * 0.46,
      color: AppColors.bgElevated.withValues(alpha: 0.65),
    );

    // Subtle sailing ship silhouette riding the mid wave
    if (showShip) {
      final shipX = w * 0.80;
      final bobY = math.sin(phase + shipX * 0.01) * 4.0;
      final tilt = math.cos(phase + shipX * 0.01) * 0.035;
      canvas.save();
      canvas.translate(shipX, h * 0.44 + bobY);
      canvas.rotate(tilt);
      _drawShip(canvas);
      canvas.restore();
    }

    // Mid wave
    _drawWave(
      canvas,
      size,
      amplitude: 10,
      frequency: 1.9,
      phaseShift: -phase * 0.8 + 1.2,
      baseY: h * 0.58,
      color: AppColors.bgSurface.withValues(alpha: 0.85),
      goldCrest: true,
    );

    // Fore wave blending into next section
    _drawWave(
      canvas,
      size,
      amplitude: 7,
      frequency: 2.3,
      phaseShift: phase * 1.1 + 2.4,
      baseY: h * 0.74,
      color: AppColors.bgAlt,
    );
  }

  void _drawWave(
    Canvas canvas,
    Size size, {
    required double amplitude,
    required double frequency,
    required double phaseShift,
    required double baseY,
    required Color color,
    bool goldCrest = false,
  }) {
    final path = Path()..moveTo(0, size.height);
    final crest = Path();

    for (double x = 0; x <= size.width; x += 12) {
      final y =
          baseY +
          math.sin((x / size.width) * math.pi * 2 * frequency + phaseShift) *
              amplitude;
      if (x == 0) {
        path.lineTo(0, y);
        crest.moveTo(0, y);
      } else {
        path.lineTo(x, y);
        crest.lineTo(x, y);
      }
    }
    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, Paint()..color = color);

    if (goldCrest) {
      canvas.drawPath(
        crest,
        Paint()
          ..color = AppColors.accent.withValues(alpha: 0.22)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );
    }
  }

  void _drawShip(Canvas canvas) {
    final hullPaint = Paint()
      ..color = AppColors.accent.withValues(alpha: 0.28)
      ..style = PaintingStyle.fill;

    final sailPaint = Paint()
      ..color = AppColors.textPrimary.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill;

    final mastPaint = Paint()
      ..color = AppColors.accent.withValues(alpha: 0.35)
      ..strokeWidth = 1.6;

    // Hull
    final hull = Path()
      ..moveTo(-36, 0)
      ..lineTo(34, 0)
      ..lineTo(24, 14)
      ..lineTo(-26, 14)
      ..close();
    canvas.drawPath(hull, hullPaint);

    // Main & fore masts
    canvas.drawLine(const Offset(-4, 0), const Offset(-4, -46), mastPaint);
    canvas.drawLine(const Offset(16, 0), const Offset(16, -34), mastPaint);

    // Main billowing sail
    final mainSail = Path()
      ..moveTo(-4, -42)
      ..quadraticBezierTo(-22, -26, -4, -10)
      ..lineTo(10, -10)
      ..quadraticBezierTo(-6, -26, 10, -42)
      ..close();
    canvas.drawPath(mainSail, sailPaint);

    // Fore sail
    final foreSail = Path()
      ..moveTo(16, -30)
      ..quadraticBezierTo(4, -20, 16, -9)
      ..lineTo(26, -9)
      ..quadraticBezierTo(15, -20, 26, -30)
      ..close();
    canvas.drawPath(foreSail, sailPaint);

    // Pirate Red pennant at masthead
    final flag = Path()
      ..moveTo(-4, -46)
      ..lineTo(-16, -43)
      ..lineTo(-4, -40)
      ..close();
    canvas.drawPath(
      flag,
      Paint()..color = AppColors.pirateRed.withValues(alpha: 0.7),
    );
  }

  @override
  bool shouldRepaint(covariant _OceanHorizonPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.showShip != showShip;
}
