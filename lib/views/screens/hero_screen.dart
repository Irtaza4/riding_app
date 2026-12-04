import 'package:flutter/material.dart';

import '../../models/rental_car.dart';
import '../widgets/car_artwork.dart';

class HeroScreen extends StatelessWidget {
  const HeroScreen({super.key, required this.onBrowse});

  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 12, 22, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDB1E1B),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.directions_car_filled_rounded,
                    color: Colors.white,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  'CarVia',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -.7,
                  ),
                ),
                const Spacer(),
                _roundAction(Icons.notifications_none_rounded),
                const SizedBox(width: 9),
                const CircleAvatar(
                  radius: 19,
                  backgroundColor: Color(0xFFD9BAAD),
                  child: Icon(Icons.person, size: 20, color: Color(0xFF592119)),
                ),
              ],
            ),
            const SizedBox(height: 28),
            const Text(
              'PREMIUM CAR RENTALS',
              style: TextStyle(
                color: Color(0xFF777777),
                fontSize: 10,
                letterSpacing: 1.45,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Perfect Ride',
              style: TextStyle(
                fontSize: 37,
                height: 1.04,
                fontWeight: FontWeight.w600,
                letterSpacing: -1.4,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Find the perfect car for every journey — fast, easy, and reliable.',
              style: TextStyle(
                fontSize: 13,
                height: 1.45,
                color: Color(0xFF777777),
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F5F3),
                  borderRadius: BorderRadius.circular(25),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 0,
                      bottom: 78,
                      child: CarArtwork(
                        color: const Color(0xFFE9E5E1),
                        hero: true,
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 15,
                      child: _SwipeBookingControl(onComplete: onBrowse),
                    ),
                    Positioned(
                      left: 17,
                      top: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: .85),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.star_rounded,
                              color: Color(0xFFDB1E1B),
                              size: 14,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Premium collection',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      right: 17,
                      top: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: .85),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'From ${featuredCar.pricePerDay} /day',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _PageDot(active: true),
                SizedBox(width: 5),
                _PageDot(active: false),
                SizedBox(width: 5),
                _PageDot(active: false),
              ],
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }

  Widget _roundAction(IconData icon) => Container(
    width: 38,
    height: 38,
    decoration: const BoxDecoration(
      color: Colors.white,
      shape: BoxShape.circle,
    ),
    child: Icon(icon, size: 19),
  );
}

class _PageDot extends StatelessWidget {
  const _PageDot({required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 240),
    width: active ? 20 : 5,
    height: 5,
    decoration: BoxDecoration(
      color: active ? const Color(0xFF090707) : const Color(0xFFCDC4C0),
      borderRadius: BorderRadius.circular(8),
    ),
  );
}

class _SwipeBookingControl extends StatefulWidget {
  const _SwipeBookingControl({required this.onComplete});
  final VoidCallback onComplete;

  @override
  State<_SwipeBookingControl> createState() => _SwipeBookingControlState();
}

class _SwipeBookingControlState extends State<_SwipeBookingControl> {
  double _drag = 0;
  bool _completed = false;

  void _finish() {
    if (_completed) return;
    setState(() {
      _completed = true;
      _drag = 1;
    });
    Future<void>.delayed(const Duration(milliseconds: 170), widget.onComplete);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const inset = 5.0;
        const knob = 48.0;
        final maxDrag = constraints.maxWidth - knob - inset * 2;
        final drag = _drag * maxDrag;
        return GestureDetector(
          onTap: _finish,
          onHorizontalDragUpdate: (details) => setState(
            () => _drag = (_drag + details.delta.dx / maxDrag).clamp(0, 1),
          ),
          onHorizontalDragEnd: (_) =>
              _drag > .62 ? _finish() : setState(() => _drag = 0),
          child: Container(
            height: 58,
            decoration: BoxDecoration(
              color: const Color(0xFF090707),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Center(
                  child: Text(
                    'Book this Ferrari',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Positioned(
                  left: inset + drag,
                  top: inset,
                  bottom: inset,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    width: knob,
                    decoration: BoxDecoration(
                      color: const Color(0xFF686B73),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Icon(
                      Icons.chevron_right_rounded,
                      color: Colors.white,
                      size: 25,
                    ),
                  ),
                ),
                Positioned(
                  right: 18,
                  child: Opacity(
                    opacity: (1 - _drag).clamp(0, 1),
                    child: const Icon(
                      Icons.keyboard_double_arrow_right_rounded,
                      size: 21,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
