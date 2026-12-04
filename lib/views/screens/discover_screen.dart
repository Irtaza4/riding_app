import 'package:flutter/material.dart';

import '../../models/rental_car.dart';
import '../../viewmodels/car_rental_view_model.dart';
import '../widgets/car_artwork.dart';
import '../widgets/floating_navigation.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key, required this.viewModel});

  final CarRentalViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(20, 11, 20, 108),
            children: [
              _brandHeader(),
              const SizedBox(height: 19),
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: Color(0xFF777777),
                  ),
                  const SizedBox(width: 5),
                  const Text(
                    'San Francisco, CA',
                    style: TextStyle(fontSize: 12, color: Color(0xFF777777)),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 17,
                    color: Color(0xFF777777),
                  ),
                  const Spacer(),
                  const Text(
                    'Map',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.map_outlined, size: 16),
                ],
              ),
              const SizedBox(height: 9),
              const Text(
                'Available Cars',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -1.1,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                '${viewModel.visibleCars.isEmpty ? 0 : 56} vehicles available for rent',
                style: const TextStyle(fontSize: 12, color: Color(0xFF777777)),
              ),
              const SizedBox(height: 18),
              _searchRow(viewModel),
              const SizedBox(height: 12),
              _periodPicker(viewModel),
              const SizedBox(height: 9),
              _filterRow(viewModel),
              const SizedBox(height: 15),
              if (viewModel.visibleCars.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 36),
                  child: Center(
                    child: Text(
                      'No saved cars yet',
                      style: TextStyle(color: Color(0xFF777777)),
                    ),
                  ),
                )
              else
                ...viewModel.visibleCars.map(
                  (car) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _VehicleCard(
                      car: car,
                      period: viewModel.period,
                      favorite: viewModel.isFavorite(car),
                      onFavorite: () => viewModel.toggleFavorite(car),
                      onOpen: () => viewModel.openDetails(car),
                    ),
                  ),
                ),
              Row(
                children: [
                  const Text(
                    'More To explore',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'View all',
                      style: TextStyle(
                        fontSize: 10,
                        decoration: TextDecoration.underline,
                        color: Color(0xFF777777),
                      ),
                    ),
                  ),
                ],
              ),
              const Text(
                'Other vehicles shown at their hourly catalog rates',
                style: TextStyle(fontSize: 10, color: Color(0xFF99918F)),
              ),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 13,
            child: FloatingNavigation(
              selected: viewModel.tab,
              onSelect: viewModel.selectTab,
            ),
          ),
        ],
      ),
    );
  }

  Widget _brandHeader() => Row(
    children: [
      Container(
        width: 35,
        height: 35,
        decoration: const BoxDecoration(
          color: Color(0xFFDB1E1B),
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.directions_car_filled_rounded,
          size: 19,
          color: Colors.white,
        ),
      ),
      const SizedBox(width: 8),
      const Text(
        'CarVia',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          letterSpacing: -.6,
        ),
      ),
      const Spacer(),
      _circleButton(Icons.notifications_none_rounded, () {}),
      const SizedBox(width: 8),
      const CircleAvatar(
        radius: 16,
        backgroundColor: Color(0xFFD9BAAD),
        child: Icon(Icons.person, size: 17, color: Color(0xFF592119)),
      ),
    ],
  );

  Widget _searchRow(CarRentalViewModel vm) => Row(
    children: [
      Expanded(
        child: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              const Icon(Icons.search_rounded, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  onChanged: vm.setQuery,
                  textInputAction: TextInputAction.search,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Search your next drive',
                    hintStyle: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF99918F),
                    ),
                    isDense: true,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(width: 8),
      _circleButton(Icons.tune_rounded, vm.toggleFilters, size: 44),
    ],
  );

  Widget _periodPicker(CarRentalViewModel vm) {
    final periods = [
      RentalPeriod.daily,
      RentalPeriod.weekly,
      RentalPeriod.monthly,
    ];
    return Container(
      height: 46,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .75),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: periods.map((period) {
          final active = vm.period == period;
          final label = switch (period) {
            RentalPeriod.daily => 'Daily',
            RentalPeriod.weekly => 'Weekly',
            RentalPeriod.monthly => 'Monthly',
          };
          return Expanded(
            child: GestureDetector(
              onTap: () => vm.selectPeriod(period),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 230),
                curve: Curves.easeOutCubic,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: active ? const Color(0xFF090707) : Colors.transparent,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    color: active ? Colors.white : const Color(0xFF242020),
                    fontSize: 12,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _filterRow(CarRentalViewModel vm) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: [
        _filterChip(
          '\$25–\$180 /day',
          Icons.keyboard_arrow_down_rounded,
          vm.toggleFilters,
        ),
        const SizedBox(width: 7),
        _filterChip(
          vm.filter == 'Daily' ? 'Automatic' : vm.filter,
          Icons.keyboard_arrow_down_rounded,
          vm.toggleFilters,
        ),
        const SizedBox(width: 7),
        _filterChip(
          'Vehicle type',
          Icons.keyboard_arrow_down_rounded,
          vm.toggleFilters,
        ),
      ],
    ),
  );

  Widget _filterChip(String text, IconData icon, VoidCallback onTap) =>
      Material(
        color: Colors.white.withValues(alpha: .7),
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
            child: Row(
              children: [
                Text(text, style: const TextStyle(fontSize: 10)),
                const SizedBox(width: 6),
                Icon(icon, size: 14),
              ],
            ),
          ),
        ),
      );
}

class _VehicleCard extends StatelessWidget {
  const _VehicleCard({
    required this.car,
    required this.period,
    required this.favorite,
    required this.onFavorite,
    required this.onOpen,
  });
  final RentalCar car;
  final RentalPeriod period;
  final bool favorite;
  final VoidCallback onFavorite;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF8F4F2),
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onOpen,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(11),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .85),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.directions_walk_rounded, size: 14),
                        const SizedBox(width: 5),
                        Text(
                          car.distance,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Material(
                    color: Colors.white,
                    shape: const CircleBorder(),
                    child: InkWell(
                      onTap: onFavorite,
                      customBorder: const CircleBorder(),
                      child: SizedBox(
                        width: 37,
                        height: 37,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 180),
                          transitionBuilder: (child, animation) =>
                              ScaleTransition(scale: animation, child: child),
                          child: Icon(
                            favorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            key: ValueKey(favorite),
                            color: favorite
                                ? const Color(0xFFE9695F)
                                : const Color(0xFF777777),
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 137,
                child: CarArtwork(color: Color(car.colorValue), onTap: onOpen),
              ),
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: const BoxDecoration(
                      color: Color(0xFFD9BAAD),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.directions_car_filled_rounded,
                      color: Color(0xFF592119),
                      size: 19,
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          car.name,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${car.priceFor(period)} /${_periodName(period)}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFF090707),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.north_east_rounded,
                      color: Colors.white,
                      size: 17,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _periodName(RentalPeriod period) => switch (period) {
  RentalPeriod.daily => 'day',
  RentalPeriod.weekly => 'week',
  RentalPeriod.monthly => 'month',
};

Widget _circleButton(IconData icon, VoidCallback onTap, {double size = 36}) =>
    Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(width: size, height: size, child: Icon(icon, size: 19)),
      ),
    );
