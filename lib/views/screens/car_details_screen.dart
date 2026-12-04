import 'package:flutter/material.dart';

import '../../models/rental_car.dart';
import '../widgets/car_artwork.dart';

class CarDetailsScreen extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(17, 10, 17, 18),
              children: [
                Row(
                  children: [
                    _roundButton(Icons.arrow_back_rounded, onBack),
                    const Spacer(),
                    const Text(
                      'Car details',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    _roundButton(Icons.share_outlined, () {}),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  height: 240,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F4F2),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 320),
                          child: CarArtwork(
                            key: ValueKey(car.name),
                            color: Color(car.colorValue),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 10,
                        top: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: .9),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.directions_walk_rounded,
                                size: 14,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                car.distance,
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        right: 10,
                        top: 10,
                        child: Material(
                          color: Colors.white,
                          shape: const CircleBorder(),
                          child: InkWell(
                            onTap: onFavorite,
                            customBorder: const CircleBorder(),
                            child: SizedBox(
                              width: 38,
                              height: 38,
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 180),
                                child: Icon(
                                  isFavorite
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  key: ValueKey(isFavorite),
                                  color: isFavorite
                                      ? const Color(0xFFE9695F)
                                      : const Color(0xFF777777),
                                  size: 19,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Positioned(
                        bottom: 10,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _GalleryDot(active: true),
                            SizedBox(width: 4),
                            _GalleryDot(active: false),
                            SizedBox(width: 4),
                            _GalleryDot(active: false),
                          ],
                        ),
                      ),
                      Positioned(
                        right: 10,
                        bottom: 10,
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.fullscreen_rounded, size: 17),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            car.name,
                            style: const TextStyle(
                              fontSize: 23,
                              height: 1.05,
                              letterSpacing: -.65,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 9),
                          Row(
                            children: [
                              Icon(
                                car.available
                                    ? Icons.check_circle_rounded
                                    : Icons.circle,
                                size: 7,
                                color: car.available
                                    ? const Color(0xFF557D52)
                                    : const Color(0xFF777777),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                car.available
                                    ? 'Available now'
                                    : 'Currently rented',
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF777777),
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Icon(
                                Icons.star_rounded,
                                size: 14,
                                color: Color(0xFFE0A64B),
                              ),
                              const SizedBox(width: 2),
                              Text(
                                car.rating.toStringAsFixed(1),
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${car.priceFor(period)} /${_periodName(period)}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _periodHint(period),
                          style: const TextStyle(
                            fontSize: 9,
                            color: Color(0xFF777777),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Plan a future rental. Availability is checked for your selected dates.',
                  style: TextStyle(
                    fontSize: 10,
                    height: 1.4,
                    color: Color(0xFF777777),
                  ),
                ),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 9,
                  crossAxisSpacing: 9,
                  childAspectRatio: 1.35,
                  children: [
                    _SpecCard(
                      icon: Icons.settings_outlined,
                      label: 'Transmission',
                      value: car.transmission,
                    ),
                    _SpecCard(
                      icon: Icons.local_gas_station_outlined,
                      label: 'Fuel type',
                      value: car.fuelType,
                    ),
                    _SpecCard(
                      icon: Icons.speed_outlined,
                      label: 'Mileage',
                      value: car.mileage,
                    ),
                    _SpecCard(
                      icon: Icons.event_seat_outlined,
                      label: 'Seats',
                      value: '${car.seats} passengers',
                    ),
                  ],
                ),
                const SizedBox(height: 17),
                const Text(
                  'About this car',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Experience exceptional performance and refined comfort. Your rental includes flexible pickup and support throughout your trip.',
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.55,
                    color: Color(0xFF777777),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(17, 8, 17, 15),
            child: _BookButton(label: 'Book this ${car.make}', onTap: onBook),
          ),
        ],
      ),
    );
  }
}

class _SpecCard extends StatelessWidget {
  const _SpecCard({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFFF8F4F2),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 31,
          height: 31,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 16),
        ),
        const Spacer(),
        Text(
          label,
          style: const TextStyle(fontSize: 10, color: Color(0xFF777777)),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ],
    ),
  );
}

class _GalleryDot extends StatelessWidget {
  const _GalleryDot({required this.active});
  final bool active;
  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 180),
    width: active ? 13 : 4,
    height: 4,
    decoration: BoxDecoration(
      color: active ? const Color(0xFF090707) : const Color(0xFFB9B1AD),
      borderRadius: BorderRadius.circular(6),
    ),
  );
}

class _BookButton extends StatefulWidget {
  const _BookButton({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  State<_BookButton> createState() => _BookButtonState();
}

class _BookButtonState extends State<_BookButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTapDown: (_) => setState(() => _pressed = true),
    onTapCancel: () => setState(() => _pressed = false),
    onTapUp: (_) {
      setState(() => _pressed = false);
      widget.onTap();
    },
    child: AnimatedScale(
      scale: _pressed ? .98 : 1,
      duration: const Duration(milliseconds: 130),
      child: Container(
        height: 58,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF090707),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                widget.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            CircleAvatar(
              radius: 22,
              backgroundColor: Color(0xFF35363B),
              child: Icon(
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

Widget _roundButton(IconData icon, VoidCallback onTap) => Material(
  color: Colors.white,
  shape: const CircleBorder(),
  child: InkWell(
    onTap: onTap,
    customBorder: const CircleBorder(),
    child: SizedBox(width: 36, height: 36, child: Icon(icon, size: 18)),
  ),
);

String _periodName(RentalPeriod period) => switch (period) {
  RentalPeriod.daily => 'day',
  RentalPeriod.weekly => 'week',
  RentalPeriod.monthly => 'month',
};
String _periodHint(RentalPeriod period) => switch (period) {
  RentalPeriod.daily => 'per day',
  RentalPeriod.weekly => 'per week',
  RentalPeriod.monthly => 'per month',
};
