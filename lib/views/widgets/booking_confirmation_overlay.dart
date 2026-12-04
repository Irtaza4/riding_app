import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/rental_car.dart';
import '../../theme/carvia_theme.dart';

class BookingConfirmationOverlay extends StatelessWidget {
  const BookingConfirmationOverlay({
    super.key,
    required this.visible,
    required this.car,
    required this.onViewBooking,
    required this.onDismiss,
  });

  final bool visible;
  final RentalCar car;
  final VoidCallback onViewBooking;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
        child: Stack(
          children: [
            GestureDetector(
              onTap: onDismiss,
              child: Container(color: CarviaColors.modalScrim),
            ),
            Center(
              child: AnimatedScale(
                scale: visible ? 1.0 : 0.88,
                duration: const Duration(milliseconds: 340),
                curve: Curves.easeOutBack,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                    decoration: BoxDecoration(
                      color: CarviaColors.surface,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x28000000),
                          blurRadius: 34,
                          offset: Offset(0, 14),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.45, end: visible ? 1.0 : 0.45),
                          duration: const Duration(milliseconds: 480),
                          curve: Curves.elasticOut,
                          builder: (context, value, child) =>
                              Transform.scale(scale: value, child: child),
                          child: Container(
                            width: 56,
                            height: 56,
                            decoration: const BoxDecoration(
                              color: CarviaColors.ink,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Booking Confirmed',
                          style: TextStyle(
                            color: CarviaColors.ink,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Your ${car.name} is reserved.\nPickup: Nov 28, 10:00 AM',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: CarviaColors.muted,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: FilledButton(
                            onPressed: () {
                              HapticFeedback.lightImpact();
                              onViewBooking();
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: CarviaColors.ink,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: const Text(
                              'View booking',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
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
