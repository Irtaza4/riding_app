import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/rental_car.dart';
import '../../theme/carvia_theme.dart';
import '../widgets/car_drive_in.dart';

class CarDetailsScreen extends StatefulWidget {
  const CarDetailsScreen({
    super.key,
    required this.car,
    required this.period,
    required this.isFavorite,
    required this.onBack,
    required this.onFavorite,
    required this.onBook,
  });

  final RentalCar car;
  final RentalPeriod period;
  final bool isFavorite;
  final VoidCallback onBack;
  final VoidCallback onFavorite;
  final VoidCallback onBook;

  @override
  State<CarDetailsScreen> createState() => _CarDetailsScreenState();
}

class _CarDetailsScreenState extends State<CarDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final PageController _pageController = PageController();
  late final AnimationController _specsController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  )..forward();

  int _currentSlide = 0;

  @override
  void dispose() {
    _pageController.dispose();
    _specsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final car = widget.car;
    final period = widget.period;

    return Scaffold(
      backgroundColor: CarviaColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                children: [
                  // Top Hero Image Card (#FFFFFF, borderRadius 24)
                  Container(
                    height: 268,
                    decoration: BoxDecoration(
                      color: CarviaColors.surface,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: CarviaTheme.cardShadow,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      children: [
                        // Swipeable 3-angle studio carousel
                        Positioned.fill(
                          child: PageView(
                            controller: _pageController,
                            onPageChanged: (index) {
                              HapticFeedback.selectionClick();
                              setState(() => _currentSlide = index);
                            },
                            children: [
                              // Slide 1: Full studio 3/4 view with car drive-in entrance
                              Container(
                                color: CarviaColors.studioBg,
                                child: CarDriveIn(
                                  assetPath: car.imageAsset,
                                  fit: BoxFit.contain,
                                  padding: const EdgeInsets.fromLTRB(
                                    18,
                                    44,
                                    18,
                                    28,
                                  ),
                                  duration: const Duration(milliseconds: 950),
                                  slideDistance: 0.78,
                                ),
                              ),
                              // Slide 2: Dramatic front fascia & wheel detail zoom
                              Container(
                                color: CarviaColors.studioBg,
                                child: ClipRect(
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      18,
                                      44,
                                      18,
                                      28,
                                    ),
                                    child: Transform.scale(
                                      scale: 1.48,
                                      alignment: const Alignment(-0.55, 0.25),
                                      child: Image.asset(
                                        car.imageAsset,
                                        fit: BoxFit.contain,
                                        filterQuality: FilterQuality.high,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // Slide 3: Rear quarter & silhouette highlight
                              Container(
                                color: CarviaColors.studioBg,
                                child: ClipRect(
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      18,
                                      44,
                                      18,
                                      28,
                                    ),
                                    child: Transform.scale(
                                      scale: 1.38,
                                      alignment: const Alignment(0.6, 0.15),
                                      child: Image.asset(
                                        car.imageAsset,
                                        fit: BoxFit.contain,
                                        filterQuality: FilterQuality.high,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Top-left Back Circle Button
                        Positioned(
                          left: 14,
                          top: 14,
                          child: _OverlayCircleButton(
                            icon: Icons.chevron_left_rounded,
                            iconSize: 22,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              widget.onBack();
                            },
                          ),
                        ),

                        // Top-right Favorite Circle Button
                        Positioned(
                          right: 14,
                          top: 14,
                          child: GestureDetector(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              widget.onFavorite();
                            },
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(
                                color: CarviaColors.surface,
                                shape: BoxShape.circle,
                                boxShadow: CarviaTheme.subtleButtonShadow,
                              ),
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 200),
                                transitionBuilder: (child, anim) =>
                                    ScaleTransition(scale: anim, child: child),
                                child: Icon(
                                  widget.isFavorite
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  key: ValueKey(widget.isFavorite),
                                  size: 19,
                                  color: widget.isFavorite
                                      ? CarviaColors.heartActive
                                      : CarviaColors.ink,
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Bottom-center Carousel Indicator (black pill + grey dots)
                        Positioned(
                          bottom: 14,
                          left: 0,
                          right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(3, (index) {
                              final active = _currentSlide == index;
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 240),
                                curve: Curves.easeOutCubic,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 3,
                                ),
                                width: active ? 18 : 5,
                                height: 4.5,
                                decoration: BoxDecoration(
                                  color: active
                                      ? CarviaColors.ink
                                      : const Color(0xFFD0D0D0),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Vehicle Title, Status, Rating & Price
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          car.name,
                          style: const TextStyle(
                            color: CarviaColors.ink,
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: car.available
                                    ? const Color(0xFF34A853)
                                    : CarviaColors.subtle,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              car.available
                                  ? 'Available now'
                                  : 'Currently rented',
                              style: const TextStyle(
                                color: CarviaColors.muted,
                                fontSize: 12.5,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Icon(
                              Icons.star_rounded,
                              size: 16,
                              color: CarviaColors.starGold,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              car.rating.toStringAsFixed(1),
                              style: const TextStyle(
                                color: CarviaColors.ink,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: car.priceFor(period),
                                    style: const TextStyle(
                                      color: CarviaColors.ink,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -0.4,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' ${car.periodSuffix(period)}',
                                    style: const TextStyle(
                                      color: CarviaColors.subtle,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Plan a future rental. Availability is checked for your selected dates.',
                          style: TextStyle(
                            color: CarviaColors.muted,
                            fontSize: 13,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 2x2 Specifications Grid with staggered spring entrance
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.24,
                    children: [
                      _AnimatedSpecCard(
                        controller: _specsController,
                        intervalStart: 0.0,
                        icon: Icons.settings_outlined,
                        label: 'Transmission',
                        value: car.transmission,
                      ),
                      _AnimatedSpecCard(
                        controller: _specsController,
                        intervalStart: 0.12,
                        icon: Icons.local_gas_station_outlined,
                        label: 'Fuel type',
                        value: car.fuelType,
                      ),
                      _AnimatedSpecCard(
                        controller: _specsController,
                        intervalStart: 0.24,
                        icon: Icons.speed_rounded,
                        label: 'Top Speed',
                        value: car.topSpeed,
                      ),
                      _AnimatedSpecCard(
                        controller: _specsController,
                        intervalStart: 0.36,
                        icon: Icons.event_seat_outlined,
                        label: 'Seats',
                        value: '${car.seats} Seats',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Sticky Bottom CTA Button (#111111, height 58, borderRadius 30)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: _BookPillButton(
                label: 'Book this ${car.ctaName}',
                onTap: () {
                  HapticFeedback.mediumImpact();
                  widget.onBook();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedSpecCard extends StatelessWidget {
  const _AnimatedSpecCard({
    required this.controller,
    required this.intervalStart,
    required this.icon,
    required this.label,
    required this.value,
  });

  final AnimationController controller;
  final double intervalStart;
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final anim = CurvedAnimation(
      parent: controller,
      curve: Interval(
        intervalStart,
        (intervalStart + 0.55).clamp(0.0, 1.0),
        curve: Curves.easeOutCubic,
      ),
    );

    return FadeTransition(
      opacity: anim,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.14),
          end: Offset.zero,
        ).animate(anim),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: CarviaColors.surface,
            borderRadius: BorderRadius.circular(20),
            boxShadow: CarviaTheme.cardShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: CarviaColors.studioBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: const Color(0xFF555555),
                ),
              ),
              const Spacer(),
              Text(
                label,
                style: const TextStyle(
                  color: CarviaColors.subtle,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  color: CarviaColors.ink,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OverlayCircleButton extends StatelessWidget {
  const _OverlayCircleButton({
    required this.icon,
    required this.onTap,
    this.iconSize = 20,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          color: CarviaColors.surface,
          shape: BoxShape.circle,
          boxShadow: CarviaTheme.subtleButtonShadow,
        ),
        child: Icon(icon, size: iconSize, color: CarviaColors.ink),
      ),
    );
  }
}

class _BookPillButton extends StatefulWidget {
  const _BookPillButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_BookPillButton> createState() => _BookPillButtonState();
}

class _BookPillButtonState extends State<_BookPillButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.975 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: Container(
          height: 58,
          padding: const EdgeInsets.only(left: 24, right: 7),
          decoration: BoxDecoration(
            color: CarviaColors.ink,
            borderRadius: BorderRadius.circular(30),
            boxShadow: CarviaTheme.navShadow,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.1,
                  ),
                ),
              ),
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: CarviaColors.inkAccent,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.north_east_rounded,
                  color: Colors.white,
                  size: 19,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
