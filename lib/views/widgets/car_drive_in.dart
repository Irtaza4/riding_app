import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Drives a transparent-background car cutout smoothly into frame from the
/// right with deceleration, subtle brake-settle pitch, and a soft ground shadow.
class CarDriveIn extends StatefulWidget {
  const CarDriveIn({
    super.key,
    required this.assetPath,
    this.fit = BoxFit.contain,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 950),
    this.slideDistance = 0.72,
    this.dragProgress = 0.0,
    this.alignment = Alignment.center,
    this.showGroundShadow = true,
    this.padding = EdgeInsets.zero,
  });

  final String assetPath;
  final BoxFit fit;
  final Duration delay;
  final Duration duration;
  final double slideDistance;
  final double dragProgress;
  final Alignment alignment;
  final bool showGroundShadow;
  final EdgeInsetsGeometry padding;

  @override
  State<CarDriveIn> createState() => _CarDriveInState();
}

class _CarDriveInState extends State<CarDriveIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  late final Animation<double> _driveProgress = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutExpo,
  );

  late final Animation<double> _fadeProgress = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.0, 0.35, curve: Curves.easeOut),
  );

  @override
  void initState() {
    super.initState();
    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future<void>.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _driveProgress.value;
        // Subtle suspension nose-dip as the car smoothly brakes to a stop
        final settleWave = math.sin(t * math.pi) * (1 - t);
        final tiltRadians = -0.016 * settleWave;
        final scale = 0.94 + (0.06 * t) + (widget.dragProgress * 0.03);
        final dragShiftX = -widget.dragProgress * 0.14;
        final dx = (1 - t) * widget.slideDistance + dragShiftX;

        return Opacity(
          opacity: _fadeProgress.value.clamp(0.0, 1.0),
          child: FractionalTranslation(
            translation: Offset(dx, 0),
            child: Padding(
              padding: widget.padding,
              child: Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  if (widget.showGroundShadow)
                    Positioned(
                      left: 14,
                      right: 14,
                      bottom: 4,
                      child: Transform.scale(
                        scaleX: 0.85 + 0.15 * t,
                        child: Container(
                          height: 20,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(
                                  alpha: 0.16 * t,
                                ),
                                blurRadius: 22,
                                spreadRadius: 2,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  Transform.rotate(
                    angle: tiltRadians,
                    child: Transform.scale(
                      scale: scale,
                      child: child,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      child: Image.asset(
        widget.assetPath,
        fit: widget.fit,
        alignment: widget.alignment,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
