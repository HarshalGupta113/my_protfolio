import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Grand Line Navigator Design System Tokens
  static const oceanNavy = Color(0xFF0A192F);
  static const deepSea = Color(0xFF0F2A4A);
  static const deepSeaLow = Color(0xFF0D1C32);
  static const deepSeaLowest = Color(0xFF071120);
  static const deepSeaBright = Color(0xFF233148);
  static const parchment = Color(0xFFF4E6C8);
  static const parchmentEdge = Color(0xFFE6D9BB);
  static const parchmentHigh = Color(0xFFEFE1C3);
  static const parchmentLowest = Color(0xFFFFFFFF);
  static const onParchment = Color(0xFF211B08);
  static const parchmentInk = Color(0xFF37301B);
  static const parchmentMuted = Color(0xFF4F4630);
  static const parchmentOutlineVariant = Color(0xFFD2C5A9);
  static const strawHatCrimson = Color(0xFFC8102E);
  static const pirateGold = Color(0xFFD4AF37);
  static const treasureGold = Color(0xFFF5C518);
  static const onPirateGold = Color(0xFF241A00);
  static const ropeWood = Color(0xFF8C6239);
  static const hakiPurple = Color(0xFF533480);
  static const darkOutlineVariant = Color(0xFF39475F);

  // Semantic aliases for shared widgets
  static const bg = oceanNavy;
  static const bgAlt = deepSea;
  static const bgElevated = deepSea;
  static const bgSurface = deepSeaLow;
  static const card = deepSea;
  static const borderSubtle = Color(0x40D4AF37);
  static const borderHover = Color(0xAAD4AF37);
  static const accent = pirateGold;
  static const accentSecondary = strawHatCrimson;
  static const pirateRed = strawHatCrimson;
  static const textPrimary = parchment;
  static const textSecondary = Color(0xFFB9C7E4);
  static const textMuted = Color(0xFF8391AD);
}

class AppTypography {
  static TextStyle heading({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    double? letterSpacing,
  }) =>
      GoogleFonts.bioRhyme(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  static TextStyle sans({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    double? letterSpacing,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.duruSans(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
        fontStyle: fontStyle,
      );

  static TextStyle decorative({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    double? letterSpacing,
  }) =>
      GoogleFonts.bioRhyme(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  static TextStyle mono({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    double? letterSpacing,
  }) =>
      GoogleFonts.splineSansMono(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );
}

class AppBreakpoints {
  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 640;

  static bool isTablet(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return w >= 640 && w < 1024;
  }

  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 1024;

  static double horizontalPadding(BuildContext context) {
    if (isMobile(context)) return 20;
    if (isTablet(context)) return 32;
    return 48;
  }
}

class SectionContainer extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final bool topDivider;
  final EdgeInsetsGeometry? padding;

  const SectionContainer({
    super.key,
    required this.child,
    this.backgroundColor,
    this.topDivider = true,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final compact = AppBreakpoints.isCompact(context);
    final hPad = AppBreakpoints.horizontalPadding(context);
    final vPad = compact ? 64.0 : 96.0;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.transparent,
        border: topDivider
            ? const Border(
                top: BorderSide(color: AppColors.borderSubtle, width: 1),
              )
            : null,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1160),
          child: Padding(
            padding: padding ?? EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
            child: child,
          ),
        ),
      ),
    );
  }
}

class Motion {
  static const fast = Duration(milliseconds: 180);
  static const normal = Duration(milliseconds: 240);
  static const reveal = Duration(milliseconds: 520);
  static const hero = Duration(milliseconds: 700);
  static const curve = Curves.easeOutCubic;

  static bool reduce(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);

  static bool isFinePointer(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return kIsWeb && width >= 1024;
  }
}

enum RevealStyle { fadeUp, fadeLeft, fadeRight, scale, blurUp, clipUp }

class ScrollReveal extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Duration delay;
  final double dy;
  final int staggerIndex;
  final RevealStyle style;

  const ScrollReveal({
    super.key,
    required this.child,
    this.duration = Motion.reveal,
    this.delay = Duration.zero,
    this.dy = 28,
    this.staggerIndex = 0,
    this.style = RevealStyle.fadeUp,
  });

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _t;
  ScrollPosition? _position;
  bool _started = false;
  int _retries = 0;

  Duration get _totalDelay =>
      widget.delay + Duration(milliseconds: 80 * widget.staggerIndex);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _t = CurvedAnimation(parent: _controller, curve: Motion.curve);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final position = Scrollable.maybeOf(context)?.position;
    if (position != _position) {
      _position?.removeListener(_check);
      _position = position;
      _position?.addListener(_check);
    }
  }

  void _check() {
    if (!mounted || _started) return;
    if (Motion.reduce(context)) {
      _started = true;
      _controller.value = 1;
      return;
    }
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      if (_retries++ < 12) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _check());
      }
      return;
    }
    final offset = box.localToGlobal(Offset.zero);
    final viewHeight = MediaQuery.sizeOf(context).height;
    if (offset.dy < viewHeight * 0.9) {
      _started = true;
      Future.delayed(_totalDelay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _t,
      builder: (context, child) {
        final t = _t.value;
        final childWidget = child!;
        return switch (widget.style) {
          RevealStyle.fadeLeft => Transform.translate(
              offset: Offset(-24 * (1 - t), 0),
              child: Opacity(opacity: t, child: childWidget),
            ),
          RevealStyle.fadeRight => Transform.translate(
              offset: Offset(24 * (1 - t), 0),
              child: Opacity(opacity: t, child: childWidget),
            ),
          RevealStyle.scale => Opacity(
              opacity: t,
              child: Transform.scale(
                scale: 0.95 + 0.05 * t,
                alignment: Alignment.centerLeft,
                child: childWidget,
              ),
            ),
          RevealStyle.blurUp => Transform.translate(
              offset: Offset(0, 22 * (1 - t)),
              child: Opacity(
                opacity: t,
                child: childWidget,
              ),
            ),
          RevealStyle.clipUp => ClipRect(
              child: Align(
                alignment: Alignment.topCenter,
                heightFactor: t.clamp(0.0, 1.0),
                child: Opacity(
                  opacity: t,
                  child: Transform.translate(
                    offset: Offset(0, 24 * (1 - t)),
                    child: childWidget,
                  ),
                ),
              ),
            ),
          RevealStyle.fadeUp => Opacity(
              opacity: t,
              child: Transform.translate(
                offset: Offset(0, widget.dy * (1 - t)),
                child: childWidget,
              ),
            ),
        };
      },
      child: widget.child,
    );
  }
}

class HoverCard extends StatefulWidget {
  final Widget child;
  final BorderRadius borderRadius;
  final EdgeInsets? padding;
  final Color? color;

  const HoverCard({
    super.key,
    required this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
    this.padding,
    this.color,
  });

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final reduce = Motion.reduce(context);
    final fine = Motion.isFinePointer(context);
    return MouseRegion(
      onEnter: fine && !reduce ? (_) => setState(() => _hover = true) : null,
      onExit: fine && !reduce ? (_) => setState(() => _hover = false) : null,
      child: AnimatedScale(
        scale: _hover ? 1.012 : 1,
        duration: reduce ? Duration.zero : Motion.normal,
        curve: Motion.curve,
        child: AnimatedContainer(
          duration: reduce ? Duration.zero : Motion.normal,
          curve: Motion.curve,
          transform: Matrix4.identity()
            ..translateByDouble(0, _hover ? -4 : 0, 0, 1),
          transformAlignment: Alignment.center,
          padding: widget.padding,
          decoration: BoxDecoration(
            color: widget.color ?? AppColors.bgElevated,
            borderRadius: widget.borderRadius,
            border: Border.all(
              color: _hover
                  ? AppColors.borderHover
                  : AppColors.borderSubtle,
              width: 1,
            ),
            boxShadow: _hover
                ? [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ]
                : const [],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

class GlowButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final bool filled;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final bool magnetic;

  const GlowButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.filled = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
    this.borderRadius = const BorderRadius.all(Radius.circular(30)),
    this.magnetic = false,
  });

  @override
  State<GlowButton> createState() => _GlowButtonState();
}

class _GlowButtonState extends State<GlowButton> {
  bool _hover = false;
  bool _down = false;
  Offset _magnet = Offset.zero;

  void _onHover(PointerEvent event) {
    if (!widget.magnetic) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null) return;
    final local = box.globalToLocal(event.position);
    final center = box.size.center(Offset.zero);
    final delta = local - center;
    setState(() {
      _magnet = Offset(
        (delta.dx / box.size.width) * 8,
        (delta.dy / box.size.height) * 6,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final reduce = Motion.reduce(context);
    final fine = Motion.isFinePointer(context);
    final lift = _down ? 0.97 : (_hover ? 1.03 : 1.0);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: fine && !reduce ? (_) => setState(() => _hover = true) : null,
      onExit: fine && !reduce
          ? (_) => setState(() {
              _hover = false;
              _magnet = Offset.zero;
            })
          : null,
      onHover: fine && !reduce && widget.magnetic ? _onHover : null,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _down = true),
        onTapUp: (_) => setState(() => _down = false),
        onTapCancel: () => setState(() => _down = false),
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: reduce ? Duration.zero : Motion.fast,
          curve: Motion.curve,
          transform: Matrix4.identity()
            ..translateByDouble(
              _magnet.dx,
              (_hover ? -2 : 0) + _magnet.dy,
              0,
              1,
            )
            ..scaleByDouble(lift, lift, 1, 1),
          transformAlignment: Alignment.center,
          padding: widget.padding,
          decoration: BoxDecoration(
            color: widget.filled
                ? AppColors.accent
                : (_hover ? AppColors.accent.withValues(alpha: 0.12) : AppColors.bgSurface),
            borderRadius: widget.borderRadius,
            border: widget.filled
                ? null
                : Border.all(
                    color: _hover ? AppColors.accent : AppColors.borderSubtle,
                    width: 1.2,
                  ),
            boxShadow: _hover
                ? [
                    BoxShadow(
                      color: AppColors.accent.withValues(
                        alpha: widget.filled ? 0.28 : 0.16,
                      ),
                      blurRadius: 20,
                      spreadRadius: 0,
                    ),
                  ]
                : const [],
          ),
          child: DefaultTextStyle.merge(
            style: AppTypography.sans(
              color: widget.filled ? AppColors.bg : AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
            child: IconTheme(
              data: IconThemeData(
                color: widget.filled ? AppColors.bg : AppColors.accent,
              ),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

class SectionHeading extends StatelessWidget {
  final String title;
  final String? eyebrow;
  final bool isMobile;

  const SectionHeading({
    super.key,
    required this.title,
    this.eyebrow,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (eyebrow != null) ...[
          ScrollReveal(
            style: RevealStyle.fadeUp,
            dy: 12,
            child: Text(
              eyebrow!,
              style: AppTypography.decorative(
                color: AppColors.accent,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 2.2,
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
        ScrollReveal(
          style: RevealStyle.fadeUp,
          dy: 18,
          child: Text(
            title,
            style: AppTypography.heading(
              color: AppColors.textPrimary,
              fontSize: isMobile ? 28 : 40,
              fontWeight: FontWeight.w700,
              height: 1.15,
              letterSpacing: -0.6,
            ),
          ),
        ),
        const SizedBox(height: 14),
        ScrollReveal(
          style: RevealStyle.clipUp,
          child: Row(
            children: [
              Container(
                width: 44,
                height: 3,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.accent, AppColors.pirateRed],
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(2)),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class AmbientBackground extends StatefulWidget {
  final ValueNotifier<Offset> pointer;
  final ValueNotifier<double> scrollOffset;
  final bool enabled;

  const AmbientBackground({
    super.key,
    required this.pointer,
    required this.scrollOffset,
    required this.enabled,
  });

  @override
  State<AmbientBackground> createState() => _AmbientBackgroundState();
}

class _AmbientBackgroundState extends State<AmbientBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    );
    if (widget.enabled) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant AmbientBackground oldWidget) {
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
        child: AnimatedBuilder(
          animation: Listenable.merge([
            _controller,
            widget.pointer,
            widget.scrollOffset,
          ]),
          builder: (context, _) {
            final t = widget.enabled ? _controller.value : 0.0;
            final pointer = widget.pointer.value;
            final size = MediaQuery.sizeOf(context);
            final nx = size.width == 0 ? 0.0 : (pointer.dx / size.width * 2 - 1);
            final ny = size.height == 0 ? 0.0 : (pointer.dy / size.height * 2 - 1);
            final scroll = widget.scrollOffset.value;
            return Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(painter: _GridPainter(scroll: scroll)),
                ),
                _blob(
                  alignment: Alignment(
                    -0.85 + math.sin(t * math.pi * 2) * 0.08 + nx * 0.04,
                    -0.7 + math.cos(t * math.pi * 2) * 0.06 + ny * 0.04,
                  ),
                  color: AppColors.accent.withValues(alpha: 0.055),
                  size: 460,
                ),
                _blob(
                  alignment: Alignment(
                    0.9 + math.cos(t * math.pi * 2) * 0.06 - nx * 0.03,
                    0.35 + math.sin(t * math.pi * 2) * 0.08 - ny * 0.03,
                  ),
                  color: AppColors.accentSecondary.withValues(alpha: 0.05),
                  size: 420,
                ),
                _blob(
                  alignment: Alignment(
                    0.1 + math.sin(t * math.pi * 2 + 1) * 0.1,
                    1.05,
                  ),
                  color: AppColors.accent.withValues(alpha: 0.035),
                  size: 520,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _blob({
    required Alignment alignment,
    required Color color,
    required double size,
  }) {
    return Align(
      alignment: alignment,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  final double scroll;
  _GridPainter({required this.scroll});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.accent.withValues(alpha: 0.035)
      ..strokeWidth = 1;
    const gap = 72.0;
    final shift = (scroll * 0.06) % gap;
    for (double x = 0; x < size.width; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = -shift; y < size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    // Subtle Grand Line chart arcs
    final arcPaint = Paint()
      ..color = AppColors.accent.withValues(alpha: 0.04)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final center = Offset(size.width * 0.85, size.height * 0.28 - (scroll * 0.04));
    canvas.drawCircle(center, 180, arcPaint);
    canvas.drawCircle(center, 280, arcPaint);
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) =>
      oldDelegate.scroll != scroll;
}

class CursorLight extends StatelessWidget {
  final ValueNotifier<Offset> pointer;
  final bool enabled;

  const CursorLight({
    super.key,
    required this.pointer,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    if (!enabled) return const SizedBox.shrink();
    return RepaintBoundary(
      child: IgnorePointer(
        child: ValueListenableBuilder<Offset>(
          valueListenable: pointer,
          builder: (context, offset, _) {
            if (offset == Offset.zero) return const SizedBox.shrink();
            return CustomPaint(
              painter: _CursorLightPainter(offset),
              size: Size.infinite,
            );
          },
        ),
      ),
    );
  }
}

class _CursorLightPainter extends CustomPainter {
  final Offset offset;
  _CursorLightPainter(this.offset);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.accent.withValues(alpha: 0.09),
          AppColors.accent.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: offset, radius: 220));
    canvas.drawCircle(offset, 220, paint);
  }

  @override
  bool shouldRepaint(covariant _CursorLightPainter oldDelegate) =>
      oldDelegate.offset != offset;
}

class ScrollProgressBar extends StatelessWidget {
  final ValueNotifier<double> progress;

  const ScrollProgressBar({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: progress,
      builder: (context, value, _) {
        return Align(
          alignment: Alignment.topLeft,
          child: FractionallySizedBox(
            widthFactor: value.clamp(0.0, 1.0),
            child: Container(
              height: 2,
              decoration: BoxDecoration(
                color: AppColors.accent,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent.withValues(alpha: 0.5),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class HeroParticles extends StatefulWidget {
  final bool enabled;
  final ValueNotifier<Offset> pointer;

  const HeroParticles({
    super.key,
    required this.enabled,
    required this.pointer,
  });

  @override
  State<HeroParticles> createState() => _HeroParticlesState();
}

class _HeroParticlesState extends State<HeroParticles>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_Particle> _particles;

  @override
  void initState() {
    super.initState();
    final random = math.Random(7);
    _particles = List.generate(22, (i) {
      return _Particle(
        dx: random.nextDouble(),
        dy: random.nextDouble(),
        r: 1.0 + random.nextDouble() * 1.8,
        speed: 0.15 + random.nextDouble() * 0.35,
        phase: random.nextDouble() * math.pi * 2,
      );
    });
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16),
    );
    if (widget.enabled) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant HeroParticles oldWidget) {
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
      child: AnimatedBuilder(
        animation: Listenable.merge([_controller, widget.pointer]),
        builder: (context, _) {
          return CustomPaint(
            painter: _HeroParticlePainter(
              particles: _particles,
              t: widget.enabled ? _controller.value : 0,
              pointer: widget.pointer.value,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _Particle {
  final double dx;
  final double dy;
  final double r;
  final double speed;
  final double phase;
  _Particle({
    required this.dx,
    required this.dy,
    required this.r,
    required this.speed,
    required this.phase,
  });
}

class _HeroParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final double t;
  final Offset pointer;

  _HeroParticlePainter({
    required this.particles,
    required this.t,
    required this.pointer,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    for (final p in particles) {
      final nx = size.width == 0 ? 0.0 : (pointer.dx / size.width - 0.5);
      final ny = size.height == 0 ? 0.0 : (pointer.dy / size.height - 0.5);
      final x =
          (p.dx * size.width) +
          math.sin((t * math.pi * 2 * p.speed) + p.phase) * 18 +
          nx * 24;
      final y =
          (p.dy * size.height) +
          math.cos((t * math.pi * 2 * p.speed) + p.phase) * 14 +
          ny * 18;
      paint.color = AppColors.accent.withValues(alpha: 0.18);
      canvas.drawCircle(Offset(x, y), p.r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _HeroParticlePainter oldDelegate) =>
      oldDelegate.t != t || oldDelegate.pointer != pointer;
}

class HeroEntrance extends StatelessWidget {
  final Widget child;
  final int index;
  final bool reduce;

  const HeroEntrance({
    super.key,
    required this.child,
    required this.index,
    required this.reduce,
  });

  @override
  Widget build(BuildContext context) {
    if (reduce) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 700 + index * 90),
      curve: Motion.curve,
      builder: (context, value, child) {
        final clamped = value.clamp(0.0, 1.0);
        return Opacity(
          opacity: clamped,
          child: Transform.translate(
            offset: Offset(0, 22 * (1 - clamped)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

class HoverIconButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final EdgeInsets padding;

  const HoverIconButton({
    super.key,
    required this.child,
    required this.onTap,
    this.padding = const EdgeInsets.all(12),
  });

  @override
  State<HoverIconButton> createState() => _HoverIconButtonState();
}

class _HoverIconButtonState extends State<HoverIconButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final reduce = Motion.reduce(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: reduce ? Duration.zero : Motion.fast,
          padding: widget.padding,
          transform: Matrix4.identity()
            ..translateByDouble(0, _hover ? -3 : 0, 0, 1)
            ..scaleByDouble(_hover ? 1.06 : 1, _hover ? 1.06 : 1, 1, 1),
          transformAlignment: Alignment.center,
          decoration: BoxDecoration(
            color: _hover
                ? AppColors.accent.withValues(alpha: 0.12)
                : Colors.transparent,
            border: Border.all(
              color: _hover
                  ? AppColors.accent.withValues(alpha: 0.5)
                  : Colors.white.withValues(alpha: 0.2),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: _hover
                ? [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.18),
                      blurRadius: 16,
                    ),
                  ]
                : const [],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

class SkillHoverTile extends StatefulWidget {
  final Widget child;
  const SkillHoverTile({super.key, required this.child});

  @override
  State<SkillHoverTile> createState() => _SkillHoverTileState();
}

class _SkillHoverTileState extends State<SkillHoverTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final reduce = Motion.reduce(context);
    final fine = Motion.isFinePointer(context);
    return MouseRegion(
      onEnter: fine ? (_) => setState(() => _hover = true) : null,
      onExit: fine ? (_) => setState(() => _hover = false) : null,
      child: AnimatedContainer(
        duration: reduce ? Duration.zero : Motion.normal,
        curve: Motion.curve,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        transform: Matrix4.identity()
          ..translateByDouble(0, _hover ? -2 : 0, 0, 1),
        decoration: BoxDecoration(
          color: AppColors.bgSurface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _hover
                ? AppColors.borderHover
                : AppColors.borderSubtle,
            width: 1,
          ),
          boxShadow: _hover
              ? [
                  BoxShadow(
                    color: AppColors.accent.withValues(alpha: 0.08),
                    blurRadius: 16,
                  ),
                ]
              : const [],
        ),
        child: widget.child,
      ),
    );
  }
}

class AnimatedSkillBar extends StatelessWidget {
  final double progress;
  const AnimatedSkillBar({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: progress),
        duration: Motion.reduce(context)
            ? Duration.zero
            : const Duration(milliseconds: 900),
        curve: Motion.curve,
        builder: (context, value, _) {
          return Container(
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(2),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: value.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(2),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.45),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
  }
}

class StickyViewport extends StatefulWidget {
  final int pages;
  final Widget Function(BuildContext context, double progress) builder;

  const StickyViewport({
    super.key,
    required this.pages,
    required this.builder,
  });

  @override
  State<StickyViewport> createState() => _StickyViewportState();
}

class _StickyViewportState extends State<StickyViewport> {
  ScrollPosition? _position;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = Scrollable.maybeOf(context)?.position;
    if (next != _position) {
      _position?.removeListener(_tick);
      _position = next;
      _position?.addListener(_tick);
    }
  }

  void _tick() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _position?.removeListener(_tick);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vh = MediaQuery.sizeOf(context).height;
    final pages = widget.pages.clamp(1, 20);
    final height = vh * pages;

    double stick = 0;
    double progress = 0;
    final box = context.findRenderObject();
    if (box is RenderBox && box.hasSize) {
      final top = box.localToGlobal(Offset.zero).dy;
      final maxStick = (height - vh).clamp(0.0, double.infinity);
      stick = (-top).clamp(0.0, maxStick);
      progress = maxStick <= 0 ? 0 : (stick / maxStick).clamp(0.0, 1.0);
    }

    return SizedBox(
      height: height,
      child: Stack(
        children: [
          Positioned(
            top: stick,
            left: 0,
            right: 0,
            height: vh,
            child: widget.builder(context, progress),
          ),
        ],
      ),
    );
  }
}
