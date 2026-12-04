import 'package:flutter/foundation.dart';

import '../models/rental_car.dart';

enum RentalScreen { hero, discover, details }

enum RentalTab { cars, saved, bookings, profile }

class CarRentalViewModel extends ChangeNotifier {
  RentalScreen _screen = RentalScreen.hero;
  RentalPeriod _period = RentalPeriod.daily;
  RentalTab _tab = RentalTab.cars;
  RentalCar _selectedCar = featuredCar;
  final Set<String> _favorites = <String>{};
  String _query = '';
  String _filter = 'Daily';
  bool _bookingConfirmed = false;
  bool _filtersOpen = false;

  RentalScreen get screen => _screen;
  RentalPeriod get period => _period;
  RentalTab get tab => _tab;
  RentalCar get selectedCar => _selectedCar;
  String get query => _query;
  String get filter => _filter;
  bool get bookingConfirmed => _bookingConfirmed;
  bool get filtersOpen => _filtersOpen;

  bool isFavorite(RentalCar car) => _favorites.contains(car.name);

  List<RentalCar> get visibleCars {
    final source = _tab == RentalTab.saved
        ? rentalCars.where((car) => _favorites.contains(car.name)).toList()
        : rentalCars;
    if (_query.trim().isEmpty) return source;
    final normalized = _query.trim().toLowerCase();
    return source
        .where((car) => car.name.toLowerCase().contains(normalized))
        .toList();
  }

  void openDiscover() {
    _screen = RentalScreen.discover;
    _tab = RentalTab.cars;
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
    if (tab == RentalTab.cars || tab == RentalTab.saved) {
      _screen = RentalScreen.discover;
    }
    notifyListeners();
  }

  void setQuery(String query) {
    _query = query;
    notifyListeners();
  }

  void toggleFavorite(RentalCar car) {
    if (!_favorites.add(car.name)) _favorites.remove(car.name);
    notifyListeners();
  }

  void updateFilter(String filter) {
    _filter = filter;
    _filtersOpen = false;
    notifyListeners();
  }

  void toggleFilters() {
    _filtersOpen = !_filtersOpen;
    notifyListeners();
  }

  void bookSelectedCar() {
    _bookingConfirmed = true;
    notifyListeners();
  }

  void closeBooking() {
    _bookingConfirmed = false;
    _screen = RentalScreen.discover;
    notifyListeners();
  }
}
