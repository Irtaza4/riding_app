import 'package:flutter/foundation.dart';

import '../models/rental_car.dart';

enum RentalScreen { hero, discover, details }

enum RentalTab { cars, saved, bookings, profile }

class BookedRide {
  const BookedRide({
    required this.car,
    required this.period,
    required this.pickupLabel,
  });

  final RentalCar car;
  final RentalPeriod period;
  final String pickupLabel;
}

class CarRentalViewModel extends ChangeNotifier {
  RentalScreen _screen = RentalScreen.hero;
  RentalPeriod _period = RentalPeriod.daily;
  RentalTab _tab = RentalTab.cars;
  RentalCar _selectedCar = featuredCar;
  final Set<String> _favorites = <String>{featuredCar.id};
  final List<BookedRide> _bookings = <BookedRide>[];
  String _query = '';
  String _priceFilter = '\$25–\$180 /day';
  String _transmissionFilter = 'Automatic';
  String _vehicleTypeFilter = 'Vehicle type';
  bool _bookingConfirmed = false;
  bool _filtersOpen = false;

  RentalScreen get screen => _screen;
  RentalPeriod get period => _period;
  RentalTab get tab => _tab;
  RentalCar get selectedCar => _selectedCar;
  String get query => _query;
  String get priceFilter => _priceFilter;
  String get transmissionFilter => _transmissionFilter;
  String get vehicleTypeFilter => _vehicleTypeFilter;
  bool get bookingConfirmed => _bookingConfirmed;
  bool get filtersOpen => _filtersOpen;
  List<BookedRide> get bookings => List.unmodifiable(_bookings);

  bool isFavorite(RentalCar car) => _favorites.contains(car.id);

  List<RentalCar> get visibleCars {
    Iterable<RentalCar> source = _tab == RentalTab.saved
        ? rentalCars.where((car) => _favorites.contains(car.id))
        : rentalCars;

    if (_vehicleTypeFilter != 'Vehicle type' && _vehicleTypeFilter != 'All') {
      source = source.where(
        (car) =>
            car.vehicleType.toLowerCase() == _vehicleTypeFilter.toLowerCase(),
      );
    }

    if (_query.trim().isNotEmpty) {
      final normalized = _query.trim().toLowerCase();
      source = source.where(
        (car) =>
            car.name.toLowerCase().contains(normalized) ||
            car.make.toLowerCase().contains(normalized) ||
            car.vehicleType.toLowerCase().contains(normalized),
      );
    }

    return source.toList();
  }

  void openDiscover() {
    _screen = RentalScreen.discover;
    _tab = RentalTab.cars;
    notifyListeners();
  }

  void openHero() {
    _screen = RentalScreen.hero;
    notifyListeners();
  }

  void openDetails(RentalCar car) {
    _selectedCar = car;
    _screen = RentalScreen.details;
    notifyListeners();
  }

  void goBack() {
    if (_screen == RentalScreen.details) {
      _screen = RentalScreen.discover;
    } else {
      _screen = RentalScreen.hero;
    }
    notifyListeners();
  }

  void selectPeriod(RentalPeriod period) {
    _period = period;
    notifyListeners();
  }

  void selectTab(RentalTab tab) {
    _tab = tab;
    _screen = RentalScreen.discover;
    notifyListeners();
  }

  void setQuery(String query) {
    _query = query;
    notifyListeners();
  }

  void toggleFavorite(RentalCar car) {
    if (!_favorites.add(car.id)) {
      _favorites.remove(car.id);
    }
    notifyListeners();
  }

  void updateVehicleTypeFilter(String type) {
    _vehicleTypeFilter = type;
    _filtersOpen = false;
    notifyListeners();
  }

  void updateTransmissionFilter(String transmission) {
    _transmissionFilter = transmission;
    _filtersOpen = false;
    notifyListeners();
  }

  void updatePriceFilter(String price) {
    _priceFilter = price;
    _filtersOpen = false;
    notifyListeners();
  }

  void resetFilters() {
    _priceFilter = '\$25–\$180 /day';
    _transmissionFilter = 'Automatic';
    _vehicleTypeFilter = 'Vehicle type';
    _query = '';
    _filtersOpen = false;
    notifyListeners();
  }

  void toggleFilters() {
    _filtersOpen = !_filtersOpen;
    notifyListeners();
  }

  void bookSelectedCar() {
    final alreadyBooked = _bookings.any((b) => b.car.id == _selectedCar.id);
    if (!alreadyBooked) {
      _bookings.insert(
        0,
        BookedRide(
          car: _selectedCar,
          period: _period,
          pickupLabel: 'Nov 28, 10:00 AM',
        ),
      );
    }
    _bookingConfirmed = true;
    notifyListeners();
  }

  void viewBookingAfterConfirm() {
    _bookingConfirmed = false;
    _tab = RentalTab.bookings;
    _screen = RentalScreen.discover;
    notifyListeners();
  }

  void closeBookingModal() {
    _bookingConfirmed = false;
    notifyListeners();
  }
}
