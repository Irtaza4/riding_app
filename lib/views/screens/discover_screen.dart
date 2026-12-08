import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/rental_car.dart';
import '../../theme/carvia_theme.dart';
import '../../viewmodels/car_rental_view_model.dart';
import '../widgets/car_drive_in.dart';
import '../widgets/floating_navigation.dart';
import '../widgets/frosted_surface.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({
    super.key,
    required this.viewModel,
    required this.onOpenCarDetails,
    required this.onOpenDigitalKey,
  });

  final CarRentalViewModel viewModel;
  final ValueChanged<RentalCar> onOpenCarDetails;
  final ValueChanged<RentalCar> onOpenDigitalKey;

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  late final TextEditingController _searchController = TextEditingController(
    text: widget.viewModel.query,
  );

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;

    return Scaffold(
      backgroundColor: CarviaColors.canvas,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            switch (vm.tab) {
              RentalTab.cars => _buildBrowseBody(vm, isSavedView: false),
              RentalTab.saved => _buildBrowseBody(vm, isSavedView: true),
              RentalTab.bookings => _buildBookingsBody(vm),
              RentalTab.profile => _buildProfileBody(vm),
            },
            Positioned(
              left: 0,
              right: 0,
              bottom: 22,
              child: FloatingNavigation(
                selected: vm.tab,
                onSelect: vm.selectTab,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBrowseBody(
    CarRentalViewModel vm, {
    required bool isSavedView,
  }) {
    final cars = vm.visibleCars;
    final primaryCar = cars.isNotEmpty ? cars.first : null;
    final secondaryCars = cars.length > 1 ? cars.sublist(1) : <RentalCar>[];

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 112),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isSavedView ? 'Saved Cars' : 'Available Cars',
                    style: const TextStyle(
                      color: CarviaColors.ink,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.6,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isSavedView
                        ? '${cars.length} favorite ${cars.length == 1 ? 'vehicle' : 'vehicles'} saved'
                        : '56 vehicles available for rent',
                    style: const TextStyle(
                      color: CarviaColors.muted,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            if (!isSavedView)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: CarviaColors.ink,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: CarviaColors.champagne.withValues(alpha: 0.5),
                    width: 0.6,
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.auto_awesome_rounded,
                      size: 12,
                      color: CarviaColors.champagneLight,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'VIP',
                      style: TextStyle(
                        color: CarviaColors.champagneLight,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),

        // Search Bar + Filter Circle Button
        Row(
          children: [
            Expanded(
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: CarviaColors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: CarviaColors.hairlineLight,
                    width: 0.75,
                  ),
                  boxShadow: CarviaTheme.cardShadow,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.search_rounded,
                      size: 20,
                      color: CarviaColors.muted,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        onChanged: vm.setQuery,
                        style: const TextStyle(
                          color: CarviaColors.ink,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                        ),
                        textInputAction: TextInputAction.search,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Search your next drive',
                          hintStyle: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w400,
                            color: CarviaColors.subtle,
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    if (vm.query.isNotEmpty)
                      GestureDetector(
                        onTap: () {
                          _searchController.clear();
                          vm.setQuery('');
                        },
                        child: const Icon(
                          Icons.close_rounded,
                          size: 18,
                          color: CarviaColors.subtle,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                vm.toggleFilters();
              },
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: CarviaColors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: CarviaColors.hairlineLight,
                    width: 0.75,
                  ),
                  boxShadow: CarviaTheme.cardShadow,
                ),
                child: const Icon(
                  Icons.tune_rounded,
                  size: 20,
                  color: CarviaColors.ink,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // 3 Equal-Width Duration Pill Tabs (Daily / Weekly / Monthly)
        Row(
          children: RentalPeriod.values.map((period) {
            final active = vm.period == period;
            final label = switch (period) {
              RentalPeriod.daily => 'Daily',
              RentalPeriod.weekly => 'Weekly',
              RentalPeriod.monthly => 'Monthly',
            };
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: period == RentalPeriod.monthly ? 0 : 8,
                ),
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    vm.selectPeriod(period);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    curve: Curves.easeOutCubic,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: active ? CarviaColors.ink : CarviaColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: active
                            ? CarviaColors.champagne.withValues(alpha: 0.35)
                            : CarviaColors.hairlineLight,
                        width: 0.75,
                      ),
                    ),
                    child: Text(
                      label,
                      style: TextStyle(
                        color: active ? Colors.white : CarviaColors.muted,
                        fontSize: 13,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),

        // Dropdown Filter Chips Row
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _DropdownFilterChip(
                label: vm.priceFilter,
                onTap: vm.toggleFilters,
              ),
              const SizedBox(width: 8),
              _DropdownFilterChip(
                label: vm.transmissionFilter,
                onTap: vm.toggleFilters,
              ),
              const SizedBox(width: 8),
              _DropdownFilterChip(
                label: vm.vehicleTypeFilter,
                onTap: vm.toggleFilters,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        if (primaryCar == null)
          _EmptyStateCard(
            icon: isSavedView
                ? Icons.favorite_border_rounded
                : Icons.directions_car_outlined,
            title: isSavedView ? 'No saved cars yet' : 'No matching vehicles',
            subtitle: isSavedView
                ? 'Tap the heart on any vehicle to save it for later.'
                : 'Try clearing your search or adjusting the filters.',
            actionLabel: isSavedView ? 'Browse cars' : 'Reset filters',
            onAction: () {
              if (isSavedView) {
                vm.selectTab(RentalTab.cars);
              } else {
                _searchController.clear();
                vm.resetFilters();
              }
            },
          )
        else ...[
          // Featured Car Card
          _CarShowcaseCard(
            key: ValueKey('card-${primaryCar.id}'),
            car: primaryCar,
            period: vm.period,
            isFavorite: vm.isFavorite(primaryCar),
            driveDelay: Duration.zero,
            onFavorite: () {
              HapticFeedback.lightImpact();
              vm.toggleFavorite(primaryCar);
            },
            onOpen: () {
              HapticFeedback.selectionClick();
              widget.onOpenCarDetails(primaryCar);
            },
          ),

          if (secondaryCars.isNotEmpty) ...[
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'More To explore',
                        style: TextStyle(
                          color: CarviaColors.ink,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.2,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Other vehicles shown at nearby hourly-pricing rates',
                        style: TextStyle(
                          color: CarviaColors.subtle,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    vm.resetFilters();
                  },
                  child: const Text(
                    'View all',
                    style: TextStyle(
                      color: Color(0xFF555555),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ...secondaryCars.asMap().entries.map((entry) {
              final index = entry.key;
              final car = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _CarShowcaseCard(
                  key: ValueKey('card-${car.id}'),
                  car: car,
                  period: vm.period,
                  isFavorite: vm.isFavorite(car),
                  driveDelay: Duration(milliseconds: 140 * (index + 1)),
                  onFavorite: () {
                    HapticFeedback.lightImpact();
                    vm.toggleFavorite(car);
                  },
                  onOpen: () {
                    HapticFeedback.selectionClick();
                    widget.onOpenCarDetails(car);
                  },
                ),
              );
            }),
          ],
        ],
      ],
    );
  }

  Widget _buildBookingsBody(CarRentalViewModel vm) {
    final bookings = vm.bookings;
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 112),
      children: [
        const Text(
          'Your Bookings',
          style: TextStyle(
            color: CarviaColors.ink,
            fontSize: 26,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.6,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          bookings.isEmpty
              ? 'No upcoming reservations yet'
              : '${bookings.length} active ${bookings.length == 1 ? 'reservation' : 'reservations'}',
          style: const TextStyle(
            color: CarviaColors.muted,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 20),
        if (bookings.isEmpty)
          _EmptyStateCard(
            icon: Icons.calendar_today_outlined,
            title: 'No reservations yet',
            subtitle:
                'Choose a vehicle from the showroom to schedule your next pickup.',
            actionLabel: 'Explore vehicles',
            onAction: () => vm.selectTab(RentalTab.cars),
          )
        else
          ...bookings.map(
            (booking) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  widget.onOpenDigitalKey(booking.car);
                },
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: CarviaColors.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: CarviaColors.hairlineLight,
                      width: 0.5,
                    ),
                    boxShadow: CarviaTheme.cardShadow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          height: 155,
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            gradient: CarviaTheme.cardSpotlight,
                          ),
                          child: CarDriveIn(
                            assetPath: booking.car.imageAsset,
                            fit: BoxFit.contain,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 16,
                            ),
                            duration: const Duration(milliseconds: 800),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  booking.car.name,
                                  style: const TextStyle(
                                    color: CarviaColors.ink,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Pickup · ${booking.pickupLabel}',
                                  style: const TextStyle(
                                    color: CarviaColors.muted,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: CarviaColors.ink,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: CarviaColors.champagne.withValues(
                                  alpha: 0.45,
                                ),
                                width: 0.6,
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.key_rounded,
                                  size: 13,
                                  color: CarviaColors.champagneLight,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  'Digital Key',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProfileBody(CarRentalViewModel vm) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 112),
      children: [
        const Text(
          'Profile',
          style: TextStyle(
            color: CarviaColors.ink,
            fontSize: 26,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.6,
          ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: CarviaColors.obsidian,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: CarviaColors.champagne.withValues(alpha: 0.35),
              width: 0.8,
            ),
            boxShadow: CarviaTheme.navShadow,
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: CarviaColors.obsidianCard,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: CarviaColors.champagne.withValues(alpha: 0.55),
                    width: 1,
                  ),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'IK',
                  style: TextStyle(
                    color: CarviaColors.champagneLight,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Irtaza Khalid',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'CARVIA BLACK · VIP MEMBER',
                      style: TextStyle(
                        color: CarviaColors.champagne,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: vm.openHero,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: CarviaColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: CarviaColors.hairlineLight,
                width: 0.5,
              ),
              boxShadow: CarviaTheme.cardShadow,
            ),
            child: const Row(
              children: [
                Icon(Icons.play_circle_outline_rounded, color: CarviaColors.ink),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Replay Welcome Showroom',
                    style: TextStyle(
                      color: CarviaColors.ink,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: CarviaColors.subtle,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DropdownFilterChip extends StatelessWidget {
  const _DropdownFilterChip({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Container(
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: CarviaColors.surface,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: CarviaColors.hairlineLight, width: 0.75),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF555555),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 16,
              color: Color(0xFF555555),
            ),
          ],
        ),
      ),
    );
  }
}

class _CarShowcaseCard extends StatelessWidget {
  const _CarShowcaseCard({
    super.key,
    required this.car,
    required this.period,
    required this.isFavorite,
    required this.driveDelay,
    required this.onFavorite,
    required this.onOpen,
  });

  final RentalCar car;
  final RentalPeriod period;
  final bool isFavorite;
  final Duration driveDelay;
  final VoidCallback onFavorite;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onOpen,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: CarviaColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: CarviaColors.hairlineLight, width: 0.5),
          boxShadow: CarviaTheme.cardShadow,
        ),
        child: Column(
          children: [
            // Inner Spotlight Studio Box
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Container(
                height: 196,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: CarviaTheme.cardSpotlight,
                ),
                child: Stack(
                  children: [
                    // Subtle ghosted watermark inside card
                    Positioned(
                      top: 22,
                      left: 12,
                      right: 12,
                      child: IgnorePointer(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            car.watermark,
                            style: TextStyle(
                              color: CarviaColors.ink.withValues(alpha: 0.035),
                              fontSize: 64,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 6,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Hero-wrapped transparent car with drive-in entrance
                    Positioned.fill(
                      child: Hero(
                        tag: 'car-hero-${car.id}',
                        flightShuttleBuilder:
                            (
                              flightContext,
                              animation,
                              flightDirection,
                              fromHeroContext,
                              toHeroContext,
                            ) {
                              return Material(
                                color: Colors.transparent,
                                child: Image.asset(
                                  car.imageAsset,
                                  fit: BoxFit.contain,
                                  filterQuality: FilterQuality.high,
                                ),
                              );
                            },
                        child: CarDriveIn(
                          assetPath: car.imageAsset,
                          fit: BoxFit.contain,
                          padding: const EdgeInsets.fromLTRB(18, 38, 18, 12),
                          delay: driveDelay,
                          duration: const Duration(milliseconds: 920),
                          slideDistance: 0.65,
                        ),
                      ),
                    ),

                    // Top-left Frosted Glass Distance Pill
                    Positioned(
                      left: 12,
                      top: 12,
                      child: FrostedGlass(
                        borderRadius: BorderRadius.circular(14),
                        blurSigma: 12,
                        color: const Color(0xCCFFFFFF),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.directions_walk_rounded,
                              size: 14,
                              color: Color(0xFF444444),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              car.distance,
                              style: const TextStyle(
                                color: Color(0xFF444444),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Top-right Frosted Glass Favorite Button
                    Positioned(
                      right: 12,
                      top: 12,
                      child: GestureDetector(
                        onTap: onFavorite,
                        child: FrostedGlass(
                          width: 36,
                          height: 36,
                          borderRadius: BorderRadius.circular(18),
                          blurSigma: 12,
                          color: const Color(0xD9FFFFFF),
                          boxShadow: CarviaTheme.subtleButtonShadow,
                          child: Center(
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 220),
                              transitionBuilder: (child, anim) =>
                                  ScaleTransition(scale: anim, child: child),
                              child: Icon(
                                isFavorite
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                key: ValueKey(isFavorite),
                                size: 18,
                                color: isFavorite
                                    ? CarviaColors.heartActive
                                    : CarviaColors.subtle,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Bottom Info Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAE8E4),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: CarviaColors.champagne.withValues(alpha: 0.35),
                        width: 0.8,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      car.hostInitials,
                      style: const TextStyle(
                        color: CarviaColors.ink,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          car.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: CarviaColors.ink,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 2),
                        // Odometer rolling price + animated period suffix
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            TweenAnimationBuilder<int>(
                              tween: IntTween(
                                begin: car.numericPriceFor(period),
                                end: car.numericPriceFor(period),
                              ),
                              duration: const Duration(milliseconds: 360),
                              curve: Curves.easeOutCubic,
                              builder: (context, value, _) {
                                return Text(
                                  '\$$value',
                                  style: const TextStyle(
                                    color: CarviaColors.ink,
                                    fontSize: 18.5,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.4,
                                  ),
                                );
                              },
                            ),
                            const SizedBox(width: 3),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 220),
                              transitionBuilder: (child, anim) =>
                                  FadeTransition(
                                    opacity: anim,
                                    child: SlideTransition(
                                      position: Tween<Offset>(
                                        begin: const Offset(0, 0.35),
                                        end: Offset.zero,
                                      ).animate(anim),
                                      child: child,
                                    ),
                                  ),
                              child: Text(
                                car.periodSuffix(period),
                                key: ValueKey(period),
                                style: const TextStyle(
                                  color: CarviaColors.subtle,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: CarviaColors.ink,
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
          ],
        ),
      ),
    );
  }
}

class _EmptyStateCard extends StatelessWidget {
  const _EmptyStateCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 34),
      decoration: BoxDecoration(
        color: CarviaColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: CarviaColors.hairlineLight, width: 0.5),
        boxShadow: CarviaTheme.cardShadow,
      ),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
              color: CarviaColors.studioBg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: CarviaColors.ink, size: 24),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              color: CarviaColors.ink,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: CarviaColors.muted,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: onAction,
            style: FilledButton.styleFrom(
              backgroundColor: CarviaColors.ink,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: Text(actionLabel),
          ),
        ],
      ),
    );
  }
}
