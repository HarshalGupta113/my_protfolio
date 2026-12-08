import 'package:flutter/material.dart';
import 'visual_effects.dart';

/// Tactile aged-parchment card with rope-wood border, subtle dot grain,
/// optional brass corner rivets, and smooth hover lift matching the
/// Grand Line Navigator design system.
class ParchmentCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderWidth;
  final bool showRivets;
  final bool enableHoverLift;

  const ParchmentCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.borderWidth = 2,
    this.showRivets = false,
    this.enableHoverLift = false,
  });

  @override
  State<ParchmentCard> createState() => _ParchmentCardState();
}

class _ParchmentCardState extends State<ParchmentCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final reduce = Motion.reduce(context);
    final translateY = widget.enableHoverLift && _hovered && !reduce ? -4.0 : 0.0;

    return MouseRegion(
      onEnter: widget.enableHoverLift
          ? (_) => setState(() => _hovered = true)
          : null,
      onExit: widget.enableHoverLift
          ? (_) => setState(() => _hovered = false)
          : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: const Cubic(0.2, 0, 0, 1),
        transform: Matrix4.translationValues(0, translateY, 0),
        decoration: BoxDecoration(
          color: AppColors.parchment,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: AppColors.ropeWood,
            width: widget.borderWidth,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.deepSeaLowest.withValues(alpha: 0.55),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: CustomPaint(
            painter: _ParchmentGrainPainter(),
            child: Stack(
              children: [
                Padding(padding: widget.padding, child: widget.child),
                if (widget.showRivets) ...[
                  const Positioned(top: 8, left: 8, child: _BrassRivet()),
                  const Positioned(top: 8, right: 8, child: _BrassRivet()),
                  const Positioned(bottom: 8, left: 8, child: _BrassRivet()),
                  const Positioned(bottom: 8, right: 8, child: _BrassRivet()),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BrassRivet extends StatelessWidget {
  const _BrassRivet();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: const BoxDecoration(
        color: AppColors.ropeWood,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _ParchmentGrainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.ropeWood.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;
    const step = 16.0;
    for (double y = 8; y < size.height; y += step) {
      for (double x = 8; x < size.width; x += step) {
        canvas.drawCircle(Offset(x, y), 0.9, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Chapter-style section header from the Grand Line Navigator Stitch design.
class StitchSectionHeader extends StatelessWidget {
  final IconData icon;
  final String chapterLabel;
  final String title;
  final bool isMobile;

  const StitchSectionHeader({
    super.key,
    required this.icon,
    required this.chapterLabel,
    required this.title,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return ScrollReveal(
      style: RevealStyle.fadeUp,
      dy: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: AppColors.treasureGold, size: 18),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  chapterLabel.toUpperCase(),
                  style: AppTypography.mono(
                    color: AppColors.treasureGold,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.6,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: AppTypography.heading(
              color: AppColors.parchment,
              fontSize: isMobile ? 28 : 40,
              fontWeight: FontWeight.w700,
              height: isMobile ? 1.21 : 1.2,
              letterSpacing: isMobile ? 0 : -0.25,
            ),
          ),
        ],
      ),
    );
  }
}

/// Primary & secondary Stitch CTA buttons.
class StitchButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onPressed;
  final bool primary;
  final bool expand;

  const StitchButton({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
    this.primary = true,
    this.expand = false,
  });

  @override
  State<StitchButton> createState() => _StitchButtonState();
}

class _StitchButtonState extends State<StitchButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.primary
        ? (_hovered ? AppColors.pirateGold : AppColors.strawHatCrimson)
        : (_hovered ? AppColors.pirateGold : AppColors.parchment);
    final fg = widget.primary
        ? (_hovered ? AppColors.onPirateGold : Colors.white)
        : (_hovered ? AppColors.onPirateGold : AppColors.onParchment);
    final border = widget.primary ? AppColors.pirateGold : AppColors.ropeWood;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, _hovered ? -2 : 0, 0),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: border, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, color: fg, size: 18),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  widget.label.toUpperCase(),
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.mono(
                    color: fg,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Circular Straw Hat Jolly Roger emblem matching the Stitch navbar icon.
class JollyRogerStrawHatEmblem extends StatelessWidget {
  final double size;

  const JollyRogerStrawHatEmblem({super.key, this.size = 44});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.deepSea,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.pirateGold, width: 2),
      ),
      child: CustomPaint(painter: _JollyRogerPainter()),
    );
  }
}

class _JollyRogerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final scale = w / 40.0;

    final bonePaint = Paint()
      ..color = AppColors.parchment
      ..strokeWidth = 2.5 * scale
      ..strokeCap = StrokeCap.round;

    // Crossed cutlasses / bones
    canvas.drawLine(
      Offset(8 * scale, 32 * scale),
      Offset(32 * scale, 10 * scale),
      bonePaint,
    );
    canvas.drawLine(
      Offset(32 * scale, 32 * scale),
      Offset(8 * scale, 10 * scale),
      bonePaint,
    );

    // Skull
    canvas.drawCircle(
      Offset(20 * scale, 21 * scale),
      7 * scale,
      Paint()..color = AppColors.parchment,
    );
    final eyePaint = Paint()..color = AppColors.oceanNavy;
    canvas.drawCircle(
      Offset(17.5 * scale, 20.5 * scale),
      1.4 * scale,
      eyePaint,
    );
    canvas.drawCircle(
      Offset(22.5 * scale, 20.5 * scale),
      1.4 * scale,
      eyePaint,
    );

    // Straw Hat Dome
    final dome = Path()
      ..moveTo(11 * scale, 16 * scale)
      ..cubicTo(
        13 * scale,
        9 * scale,
        27 * scale,
        9 * scale,
        29 * scale,
        16 * scale,
      )
      ..close();
    canvas.drawPath(dome, Paint()..color = AppColors.treasureGold);
    canvas.drawPath(
      dome,
      Paint()
        ..color = AppColors.ropeWood
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1 * scale,
    );

    // Crimson Ribbon
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(11 * scale, 14.2 * scale, 18 * scale, 2.4 * scale),
        Radius.circular(1 * scale),
      ),
      Paint()..color = AppColors.strawHatCrimson,
    );

    // Straw Hat Brim
    final brimRect = Rect.fromCenter(
      center: Offset(20 * scale, 16.5 * scale),
      width: 26 * scale,
      height: 4.4 * scale,
    );
    canvas.drawOval(brimRect, Paint()..color = AppColors.pirateGold);
    canvas.drawOval(
      brimRect,
      Paint()
        ..color = AppColors.ropeWood
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1 * scale,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Custom vector artwork for the Wanted Poster portrait frame:
/// a Straw Hat Navigator silhouette against the Grand Line moon & sea,
/// with a golden Log Pose compass motif.
class CaptainWantedArtwork extends StatelessWidget {
  const CaptainWantedArtwork({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CaptainWantedPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _CaptainWantedPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Deep night sea sky gradient
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF0A192F), Color(0xFF0F2A4A), Color(0xFF1B3657)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

    // Golden moon / sun halo behind captain
    final moonCenter = Offset(w * 0.5, h * 0.42);
    canvas.drawCircle(
      moonCenter,
      h * 0.34,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.treasureGold.withValues(alpha: 0.35),
            AppColors.pirateGold.withValues(alpha: 0.08),
            Colors.transparent,
          ],
        ).createShader(Rect.fromCircle(center: moonCenter, radius: h * 0.34)),
    );
    canvas.drawCircle(
      moonCenter,
      h * 0.22,
      Paint()
        ..color = AppColors.parchment.withValues(alpha: 0.14)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    // Subtle ocean waves at bottom
    final wavePath = Path()
      ..moveTo(0, h * 0.80)
      ..quadraticBezierTo(w * 0.25, h * 0.72, w * 0.5, h * 0.80)
      ..quadraticBezierTo(w * 0.75, h * 0.88, w, h * 0.78)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      wavePath,
      Paint()..color = AppColors.oceanNavy.withValues(alpha: 0.85),
    );

    // Captain coat & shoulders silhouette
    final bodyPath = Path()
      ..moveTo(w * 0.24, h)
      ..quadraticBezierTo(w * 0.28, h * 0.62, w * 0.5, h * 0.60)
      ..quadraticBezierTo(w * 0.72, h * 0.62, w * 0.76, h)
      ..close();
    canvas.drawPath(bodyPath, Paint()..color = AppColors.strawHatCrimson);

    // Coat collar trim
    canvas.drawPath(
      bodyPath,
      Paint()
        ..color = AppColors.pirateGold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Head silhouette
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.44),
      h * 0.13,
      Paint()..color = const Color(0xFF1E2D42),
    );

    // Iconic Straw Hat
    final hatCenter = Offset(w * 0.5, h * 0.33);
    final domePath = Path()
      ..moveTo(w * 0.36, h * 0.34)
      ..cubicTo(w * 0.39, h * 0.19, w * 0.61, h * 0.19, w * 0.64, h * 0.34)
      ..close();
    canvas.drawPath(domePath, Paint()..color = AppColors.treasureGold);
    canvas.drawPath(
      domePath,
      Paint()
        ..color = AppColors.ropeWood
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    // Hat crimson ribbon
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(w * 0.5, h * 0.325),
          width: w * 0.28,
          height: h * 0.032,
        ),
        const Radius.circular(2),
      ),
      Paint()..color = AppColors.strawHatCrimson,
    );

    // Hat brim
    final brim = Rect.fromCenter(
      center: Offset(hatCenter.dx, h * 0.35),
      width: w * 0.44,
      height: h * 0.065,
    );
    canvas.drawOval(brim, Paint()..color = AppColors.pirateGold);
    canvas.drawOval(
      brim,
      Paint()
        ..color = AppColors.ropeWood
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    // Floating Log Pose Compass badge on bottom-left
    final compassCenter = Offset(w * 0.17, h * 0.78);
    canvas.drawCircle(
      compassCenter,
      h * 0.085,
      Paint()..color = AppColors.deepSea,
    );
    canvas.drawCircle(
      compassCenter,
      h * 0.085,
      Paint()
        ..color = AppColors.pirateGold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    canvas.drawLine(
      Offset(compassCenter.dx - h * 0.04, compassCenter.dy + h * 0.02),
      Offset(compassCenter.dx + h * 0.04, compassCenter.dy - h * 0.03),
      Paint()
        ..color = AppColors.strawHatCrimson
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Custom vector illustration for the Den Den Mushi transponder snail
/// next to a brass compass in the Contact section.
class DenDenMushiArtwork extends StatelessWidget {
  const DenDenMushiArtwork({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DenDenMushiPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _DenDenMushiPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Background chart
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0A192F), Color(0xFF142E4F)],
        ).createShader(Rect.fromLTWH(0, 0, w, h)),
    );

    // Subtle radio signal rings
    final signalOrigin = Offset(w * 0.62, h * 0.34);
    for (int i = 1; i <= 3; i++) {
      canvas.drawCircle(
        signalOrigin,
        h * 0.11 * i,
        Paint()
          ..color = AppColors.treasureGold.withValues(alpha: 0.22 - i * 0.05)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    }

    // Snail body
    final bodyPath = Path()
      ..moveTo(w * 0.22, h * 0.72)
      ..quadraticBezierTo(w * 0.45, h * 0.76, w * 0.68, h * 0.72)
      ..quadraticBezierTo(w * 0.74, h * 0.64, w * 0.64, h * 0.56)
      ..quadraticBezierTo(w * 0.54, h * 0.52, w * 0.48, h * 0.62)
      ..quadraticBezierTo(w * 0.34, h * 0.60, w * 0.22, h * 0.72)
      ..close();
    canvas.drawPath(bodyPath, Paint()..color = AppColors.parchment);

    // Snail shell (golden spiral)
    final shellCenter = Offset(w * 0.39, h * 0.52);
    canvas.drawCircle(
      shellCenter,
      h * 0.19,
      Paint()..color = AppColors.strawHatCrimson,
    );
    canvas.drawCircle(
      shellCenter,
      h * 0.19,
      Paint()
        ..color = AppColors.pirateGold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
    canvas.drawCircle(
      shellCenter,
      h * 0.10,
      Paint()
        ..color = AppColors.pirateGold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Eye stalks
    final stalkPaint = Paint()
      ..color = AppColors.parchment
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.58, h * 0.56),
      Offset(w * 0.56, h * 0.38),
      stalkPaint,
    );
    canvas.drawLine(
      Offset(w * 0.64, h * 0.57),
      Offset(w * 0.66, h * 0.39),
      stalkPaint,
    );

    // Eyes
    canvas.drawCircle(
      Offset(w * 0.56, h * 0.37),
      6,
      Paint()..color = Colors.white,
    );
    canvas.drawCircle(
      Offset(w * 0.66, h * 0.38),
      6,
      Paint()..color = Colors.white,
    );
    canvas.drawCircle(
      Offset(w * 0.56, h * 0.37),
      2.5,
      Paint()..color = AppColors.oceanNavy,
    );
    canvas.drawCircle(
      Offset(w * 0.66, h * 0.38),
      2.5,
      Paint()..color = AppColors.oceanNavy,
    );

    // Transponder receiver handset on shell
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(w * 0.39, h * 0.31),
          width: w * 0.16,
          height: h * 0.06,
        ),
        const Radius.circular(6),
      ),
      Paint()..color = AppColors.treasureGold,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
