import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/rental_car.dart';
import '../../theme/carvia_theme.dart';
import '../widgets/frosted_surface.dart';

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
  late final ScrollController _scrollController = ScrollController();
  late final AnimationController _specsController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 850),
  )..forward();

  int _currentSlide = 0;
  double _scrollOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() => _scrollOffset = _scrollController.offset);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.dispose();
    _specsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final car = widget.car;
    final period = widget.period;
    final parallaxWatermark = (_scrollOffset * 0.28).clamp(-26.0, 40.0);
    final parallaxCar = (_scrollOffset * 0.12).clamp(-14.0, 20.0);

    return Scaffold(
      backgroundColor: CarviaColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                children: [
                  // Top Hero Showroom Stage with Scroll Parallax & Ghosted Watermark
                  Container(
                    height: 274,
                    decoration: BoxDecoration(
                      gradient: CarviaTheme.cardSpotlight,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: CarviaColors.hairlineLight,
                        width: 0.5,
                      ),
                      boxShadow: CarviaTheme.cardShadow,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      children: [
                        // Giant ghosted model watermark with parallax offset
                        Positioned(
                          top: 28 + parallaxWatermark,
                          left: 14,
                          right: 14,
                          child: IgnorePointer(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                car.watermark,
                                style: TextStyle(
                                  color: CarviaColors.ink.withValues(
                                    alpha: 0.045,
                                  ),
                                  fontSize: 82,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 7,
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Swipeable 3-angle studio carousel with Hero car flight
                        Positioned.fill(
                          child: Transform.translate(
                            offset: Offset(0, -parallaxCar),
                            child: PageView(
                              controller: _pageController,
                              onPageChanged: (index) {
                                HapticFeedback.selectionClick();
                                setState(() => _currentSlide = index);
                              },
                              children: [
                                // Slide 1: Hero landing stage + soft tire ground shadow
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    18,
                                    44,
                                    18,
                                    28,
                                  ),
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Positioned(
                                        left: 24,
                                        right: 24,
                                        bottom: 4,
                                        child: Container(
                                          height: 18,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              100,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withValues(
                                                  alpha: 0.16,
                                                ),
                                                blurRadius: 22,
                                                spreadRadius: 2,
                                                offset: const Offset(0, 4),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Hero(
                                        tag: 'car-hero-${car.id}',
                                        child: Image.asset(
                                          car.imageAsset,
                                          fit: BoxFit.contain,
                                          filterQuality: FilterQuality.high,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Slide 2: Dramatic front fascia & wheel detail zoom
                                ClipRect(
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
                                // Slide 3: Rear quarter & silhouette highlight
                                ClipRect(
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
                              ],
                            ),
                          ),
                        ),

                        // Top-left Frosted Glass Back Button
                        Positioned(
                          left: 14,
                          top: 14,
                          child: GestureDetector(
                            onTap: () {
                              HapticFeedback.selectionClick();
                              widget.onBack();
                            },
                            child: const FrostedGlass(
                              width: 40,
                              height: 40,
                              borderRadius: BorderRadius.all(
                                Radius.circular(20),
                              ),
                              blurSigma: 14,
                              color: Color(0xD9FFFFFF),
                              boxShadow: CarviaTheme.subtleButtonShadow,
                              child: Center(
                                child: Icon(
                                  Icons.chevron_left_rounded,
                                  size: 22,
                                  color: CarviaColors.ink,
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Top-right Frosted Glass Favorite Button
                        Positioned(
                          right: 14,
                          top: 14,
                          child: GestureDetector(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              widget.onFavorite();
                            },
                            child: FrostedGlass(
                              width: 40,
                              height: 40,
                              borderRadius: const BorderRadius.all(
                                Radius.circular(20),
                              ),
                              blurSigma: 14,
                              color: const Color(0xD9FFFFFF),
                              boxShadow: CarviaTheme.subtleButtonShadow,
                              child: Center(
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 220),
                                  transitionBuilder: (child, anim) =>
                                      ScaleTransition(
                                        scale: anim,
                                        child: child,
                                      ),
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
                        ),

                        // Bottom-center Carousel Indicator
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
                                width: active ? 20 : 5,
                                height: 4.5,
                                decoration: BoxDecoration(
                                  color: active
                                      ? CarviaColors.ink
                                      : const Color(0xFFCCCCCC),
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
                            Flexible(
                              child: Text(
                                car.available
                                    ? 'Available now'
                                    : 'Currently rented',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: CarviaColors.muted,
                                  fontSize: 12.5,
                                ),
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

                  // 2x2 Specifications Grid with 60ms Stagger & Odometer Count-Up
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.1,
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
                        intervalStart: 0.08,
                        icon: Icons.local_gas_station_outlined,
                        label: 'Fuel type',
                        value: car.fuelType,
                      ),
                      _AnimatedSpecCard(
                        controller: _specsController,
                        intervalStart: 0.16,
                        icon: Icons.speed_rounded,
                        label: 'Top Speed',
                        countTarget: car.topSpeedKmh,
                        countSuffix: ' km/h',
                      ),
                      _AnimatedSpecCard(
                        controller: _specsController,
                        intervalStart: 0.24,
                        icon: Icons.event_seat_outlined,
                        label: 'Seats',
                        countTarget: car.seats,
                        countSuffix: ' Seats',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Sticky Bottom CTA Button (#111111 with champagne rim accent)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: _BookPillButton(
                label: 'Book this ${car.ctaName}',
                onTap: () {
                  HapticFeedback.heavyImpact();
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
    this.value,
    this.countTarget,
    this.countSuffix = '',
  });

  final AnimationController controller;
  final double intervalStart;
  final IconData icon;
  final String label;
  final String? value;
  final int? countTarget;
  final String countSuffix;

  @override
  Widget build(BuildContext context) {
    final anim = CurvedAnimation(
      parent: controller,
      curve: Interval(
        intervalStart,
        (intervalStart + 0.6).clamp(0.0, 1.0),
        curve: Curves.easeOutCubic,
      ),
    );

    return FadeTransition(
      opacity: anim,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.18),
          end: Offset.zero,
        ).animate(anim),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: CarviaColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: CarviaColors.hairlineLight, width: 0.5),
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
                  color: const Color(0xFF444444),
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
              if (countTarget != null)
                AnimatedBuilder(
                  animation: anim,
                  builder: (context, _) {
                    final current = (countTarget! * anim.value).round();
                    return Text(
                      '$current$countSuffix',
                      style: const TextStyle(
                        color: CarviaColors.ink,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.2,
                      ),
                    );
                  },
                )
              else
                Text(
                  value ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: CarviaColors.ink,
                    fontSize: 16.5,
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
            border: Border.all(
              color: CarviaColors.champagne.withValues(alpha: 0.3),
              width: 0.6,
            ),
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
                decoration: BoxDecoration(
                  color: CarviaColors.inkAccent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: CarviaColors.champagne.withValues(alpha: 0.45),
                    width: 0.7,
                  ),
                ),
                child: const Icon(
                  Icons.north_east_rounded,
                  color: CarviaColors.champagneLight,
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
