import 'package:flutter/material.dart';

import '../../models/rental_car.dart';

class BookingConfirmationOverlay extends StatelessWidget {
  const BookingConfirmationOverlay({
    super.key,
    required this.visible,
    required this.car,
    required this.onClose,
  });

  final bool visible;
  final RentalCar car;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        child: Stack(
          children: [
            const ModalBarrier(color: Color(0x88090707)),
            Center(
              child: AnimatedScale(
                scale: visible ? 1 : .88,
                duration: const Duration(milliseconds: 360),
                curve: Curves.easeOutBack,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(22, 25, 22, 20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F5F3),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x35000000),
                          blurRadius: 30,
                          offset: Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: .4, end: visible ? 1 : .4),
                          duration: const Duration(milliseconds: 460),
                          curve: Curves.elasticOut,
                          builder: (context, value, child) =>
                              Transform.scale(scale: value, child: child),
                          child: Container(
                            width: 51,
                            height: 51,
                            decoration: const BoxDecoration(
                              color: Color(0xFF090707),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 27,
                            ),
                          ),
                        ),
                        const SizedBox(height: 17),
                        const Text(
                          'Booking Confirmed',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Your ${car.name} is reserved.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF777777),
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Pickup · Nov 28, 10:00 AM',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF777777),
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: FilledButton(
                            onPressed: onClose,
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFF090707),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                            child: const Text(
                              'View booking',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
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
