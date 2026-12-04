import 'package:flutter/material.dart';

import '../viewmodels/car_rental_view_model.dart';
import 'screens/car_details_screen.dart';
import 'screens/discover_screen.dart';
import 'screens/hero_screen.dart';
import 'widgets/booking_confirmation_overlay.dart';
import 'widgets/filter_overlay.dart';

class CarRentalShell extends StatelessWidget {
  const CarRentalShell({super.key, required this.viewModel});

  final CarRentalViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: viewModel,
      builder: (context, _) {
        final child = switch (viewModel.screen) {
          RentalScreen.hero => HeroScreen(
              key: const ValueKey('hero'),
              onBrowse: viewModel.openDiscover,
            ),
          RentalScreen.discover => DiscoverScreen(
              key: const ValueKey('discover'),
              viewModel: viewModel,
            ),
          RentalScreen.details => CarDetailsScreen(
              key: ValueKey('details-${viewModel.selectedCar.id}'),
              car: viewModel.selectedCar,
              period: viewModel.period,
              isFavorite: viewModel.isFavorite(viewModel.selectedCar),
              onBack: viewModel.goBack,
              onFavorite: () => viewModel.toggleFavorite(viewModel.selectedCar),
              onBook: viewModel.bookSelectedCar,
            ),
        };

        return Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 420),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.05, 0),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                ),
                child: child,
              ),
              FilterOverlay(
                visible: viewModel.filtersOpen,
                selectedType: viewModel.vehicleTypeFilter,
                selectedTransmission: viewModel.transmissionFilter,
                onClose: viewModel.toggleFilters,
                onSelectType: viewModel.updateVehicleTypeFilter,
                onSelectTransmission: viewModel.updateTransmissionFilter,
                onReset: viewModel.resetFilters,
              ),
              BookingConfirmationOverlay(
                visible: viewModel.bookingConfirmed,
                car: viewModel.selectedCar,
                onViewBooking: viewModel.viewBookingAfterConfirm,
                onDismiss: viewModel.closeBookingModal,
              ),
            ],
          ),
        );
      },
    );
  }
}
