enum RentalPeriod { daily, weekly, monthly }

class RentalCar {
  const RentalCar({
    required this.name,
    required this.make,
    required this.pricePerDay,
    required this.rating,
    required this.transmission,
    required this.fuelType,
    required this.mileage,
    required this.seats,
    required this.distance,
    required this.available,
    required this.colorValue,
    required this.isFeatured,
  });

  final String name;
  final String make;
  final int pricePerDay;
  final double rating;
  final String transmission;
  final String fuelType;
  final String mileage;
  final int seats;
  final String distance;
  final bool available;
  final int colorValue;
  final bool isFeatured;

  String priceFor(RentalPeriod period) {
    final price = switch (period) {
      RentalPeriod.daily => pricePerDay,
      RentalPeriod.weekly => (pricePerDay * 6.5).round(),
      RentalPeriod.monthly => (pricePerDay * 24).round(),
    };
    return '\$$price';
  }
}

const featuredCar = RentalCar(
  name: 'Ferrari 488 GTB',
  make: 'Ferrari',
  pricePerDay: 158,
  rating: 5.0,
  transmission: 'Automatic',
  fuelType: 'Petrol',
  mileage: '14 km/l',
  seats: 2,
  distance: '425m (15min)',
  available: false,
  colorValue: 0xFFDB1E1B,
  isFeatured: true,
);

const rentalCars = <RentalCar>[
  featuredCar,
  RentalCar(
    name: 'Mercedes-Benz S-Class',
    make: 'Mercedes-Benz',
    pricePerDay: 125,
    rating: 4.9,
    transmission: 'Automatic',
    fuelType: 'Hybrid',
    mileage: '16 km/l',
    seats: 5,
    distance: '610m (18min)',
    available: true,
    colorValue: 0xFFD9BAAD,
    isFeatured: false,
  ),
  RentalCar(
    name: 'Porsche 911 Carrera',
    make: 'Porsche',
    pricePerDay: 142,
    rating: 4.9,
    transmission: 'Automatic',
    fuelType: 'Petrol',
    mileage: '12 km/l',
    seats: 2,
    distance: '850m (22min)',
    available: true,
    colorValue: 0xFF592119,
    isFeatured: false,
  ),
];
