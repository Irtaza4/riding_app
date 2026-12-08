import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/rental_car.dart';
import '../../theme/carvia_theme.dart';

class BookingConfirmationOverlay extends StatefulWidget {
  const BookingConfirmationOverlay({
    super.key,
    required this.visible,
    required this.car,
    required this.onViewDigitalKey,
    required this.onDismiss,
  });

  final bool visible;
  final RentalCar car;
  final VoidCallback onViewDigitalKey;
  final VoidCallback onDismiss;

  @override
  State<BookingConfirmationOverlay> createState() =>
      _BookingConfirmationOverlayState();
}

class _BookingConfirmationOverlayState extends State<BookingConfirmationOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _checkController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 680),
  );

  @override
  void didUpdateWidget(covariant BookingConfirmationOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.visible && !oldWidget.visible) {
      _checkController.forward(from: 0);
    } else if (!widget.visible && oldWidget.visible) {
      _checkController.reset();
    }
  }

  @override
  void dispose() {
    _checkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final checkDraw = CurvedAnimation(
      parent: _checkController,
      curve: const Interval(0.25, 1.0, curve: Curves.easeOutCubic),
    );
    final circleScale = CurvedAnimation(
      parent: _checkController,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
    );

    return IgnorePointer(
      ignoring: !widget.visible,
      child: AnimatedOpacity(
        opacity: widget.visible ? 1 : 0,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
        child: Stack(
          children: [
            GestureDetector(
              onTap: widget.onDismiss,
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: widget.visible ? 8 : 0,
                  sigmaY: widget.visible ? 8 : 0,
                ),
                child: Container(color: CarviaColors.modalScrim),
              ),
            ),
            Center(
              child: AnimatedScale(
                scale: widget.visible ? 1.0 : 0.88,
                duration: const Duration(milliseconds: 340),
                curve: Curves.easeOutBack,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(24, 30, 24, 24),
                    decoration: BoxDecoration(
                      color: CarviaColors.surface,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(
                        color: CarviaColors.hairlineLight,
                        width: 0.5,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x30000000),
                          blurRadius: 36,
                          offset: Offset(0, 16),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Self-drawing checkmark inside obsidian badge with champagne halo
                        AnimatedBuilder(
                          animation: _checkController,
                          builder: (context, _) {
                            return Transform.scale(
                              scale: 0.65 + 0.35 * circleScale.value,
                              child: Container(
                                width: 62,
                                height: 62,
                                decoration: BoxDecoration(
                                  color: CarviaColors.ink,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: CarviaColors.champagne.withValues(
                                      alpha: 0.65,
                                    ),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: CarviaColors.champagne.withValues(
                                        alpha: 0.25 * checkDraw.value,
                                      ),
                                      blurRadius: 18,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: CustomPaint(
                                  painter: _AnimatedCheckPainter(
                                    progress: checkDraw.value,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Booking Confirmed',
                          style: TextStyle(
                            color: CarviaColors.ink,
                            fontSize: 21,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Your ${widget.car.name} is reserved.\nPickup: Nov 28, 10:00 AM',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: CarviaColors.muted,
                            fontSize: 13.5,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: FilledButton(
                            onPressed: () {
                              HapticFeedback.mediumImpact();
                              widget.onViewDigitalKey();
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: CarviaColors.ink,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(26),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.key_rounded,
                                  size: 18,
                                  color: CarviaColors.champagneLight,
                                ),
                                SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    'View Digital Key',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedCheckPainter extends CustomPainter {
  const _AnimatedCheckPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;

    final path = Path()
      ..moveTo(size.width * 0.28, size.height * 0.52)
      ..lineTo(size.width * 0.44, size.height * 0.67)
      ..lineTo(size.width * 0.73, size.height * 0.36);

    final metric = path.computeMetrics().first;
    final extracted = metric.extractPath(0, metric.length * progress);

    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(extracted, paint);
  }

  @override
  bool shouldRepaint(covariant _AnimatedCheckPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
