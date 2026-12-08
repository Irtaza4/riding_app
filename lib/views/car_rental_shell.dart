import 'package:flutter/material.dart';

import '../models/rental_car.dart';
import '../viewmodels/car_rental_view_model.dart';
import 'screens/car_details_screen.dart';
import 'screens/digital_key_screen.dart';
import 'screens/discover_screen.dart';
import 'screens/hero_screen.dart';
import 'widgets/booking_confirmation_overlay.dart';
import 'widgets/filter_overlay.dart';

class CarRentalShell extends StatelessWidget {
  const CarRentalShell({super.key, required this.viewModel});

  final CarRentalViewModel viewModel;

  void _pushCarDetails(BuildContext context, RentalCar car) {
    viewModel.openDetails(car);
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 520),
        reverseTransitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (routeContext, animation, secondaryAnimation) {
          return AnimatedBuilder(
            animation: viewModel,
            builder: (context, _) {
              return Stack(
                fit: StackFit.expand,
                children: [
                  CarDetailsScreen(
                    car: viewModel.selectedCar,
                    period: viewModel.period,
                    isFavorite: viewModel.isFavorite(viewModel.selectedCar),
                    onBack: () {
                      viewModel.goBack();
                      Navigator.of(routeContext).pop();
                    },
                    onFavorite: () =>
                        viewModel.toggleFavorite(viewModel.selectedCar),
                    onBook: viewModel.bookSelectedCar,
                  ),
                  BookingConfirmationOverlay(
                    visible: viewModel.bookingConfirmed,
                    car: viewModel.selectedCar,
                    onViewDigitalKey: () {
                      final bookedCar = viewModel.selectedCar;
                      viewModel.viewBookingAfterConfirm();
                      Navigator.of(routeContext).pushReplacement(
                        _buildDigitalKeyRoute(bookedCar),
                      );
                    },
                    onDismiss: viewModel.closeBookingModal,
                  ),
                ],
              );
            },
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final fade = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(opacity: fade, child: child);
        },
      ),
    );
  }

  PageRouteBuilder<void> _buildDigitalKeyRoute(RentalCar car) {
    return PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 480),
      reverseTransitionDuration: const Duration(milliseconds: 360),
      pageBuilder: (routeContext, animation, secondaryAnimation) {
        return DigitalKeyScreen(
          car: car,
          onClose: () => Navigator.of(routeContext).pop(),
        );
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curve = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutExpo,
        );
        return FadeTransition(
          opacity: curve,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.08),
              end: Offset.zero,
            ).animate(curve),
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: viewModel,
      builder: (context, _) {
        final showHero = viewModel.screen == RentalScreen.hero;

        return Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 460),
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
                child: showHero
                    ? HeroScreen(
                        key: const ValueKey('hero'),
                        onBrowse: viewModel.openDiscover,
                      )
                    : DiscoverScreen(
                        key: const ValueKey('discover'),
                        viewModel: viewModel,
                        onOpenCarDetails: (car) =>
                            _pushCarDetails(context, car),
                        onOpenDigitalKey: (car) => Navigator.of(
                          context,
                        ).push(_buildDigitalKeyRoute(car)),
                      ),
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
            ],
          ),
        );
      },
    );
  }
}
