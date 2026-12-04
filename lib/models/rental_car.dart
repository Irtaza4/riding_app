enum RentalPeriod { daily, weekly, monthly }

class RentalCar {
  const RentalCar({
    required this.id,
    required this.name,
    required this.make,
    required this.ctaName,
    required this.vehicleType,
    required this.pricePerDay,
    required this.rating,
    required this.transmission,
    required this.fuelType,
    required this.topSpeed,
    required this.seats,
    required this.distance,
    required this.available,
    required this.imageAsset,
    required this.hostName,
    required this.hostInitials,
    required this.isFeatured,
  });

  final String id;
  final String name;
  final String make;
  final String ctaName;
  final String vehicleType;
  final int pricePerDay;
  final double rating;
  final String transmission;
  final String fuelType;
  final String topSpeed;
  final int seats;
  final String distance;
  final bool available;
  final String imageAsset;
  final String hostName;
  final String hostInitials;
  final bool isFeatured;

  int numericPriceFor(RentalPeriod period) => switch (period) {
        RentalPeriod.daily => pricePerDay,
        RentalPeriod.weekly => (pricePerDay * 6.5).round(),
        RentalPeriod.monthly => (pricePerDay * 24).round(),
      };

  String priceFor(RentalPeriod period) => '\$${numericPriceFor(period)}';

  String periodSuffix(RentalPeriod period) => switch (period) {
        RentalPeriod.daily => '/day',
        RentalPeriod.weekly => '/week',
        RentalPeriod.monthly => '/month',
      };
}

const featuredCar = RentalCar(
  id: 'huracan-evo',
  name: 'Lamborghini Huracán',
  make: 'Lamborghini',
  ctaName: 'Lamborghini',
  vehicleType: 'Supercar',
  pricePerDay: 158,
  rating: 4.9,
  transmission: 'Automatic',
  fuelType: 'Petrol',
  topSpeed: '325 km/h',
  seats: 2,
  distance: '425m (15min)',
  available: false,
  imageAsset: 'assets/images/lamborghini_huracan.png',
  hostName: 'Marcus Vance',
  hostInitials: 'MV',
  isFeatured: true,
);

const rentalCars = <RentalCar>[
  featuredCar,
  RentalCar(
    id: 'porsche-911-gt3',
    name: 'Porsche 911 GT3',
    make: 'Porsche',
    ctaName: 'Porsche',
    vehicleType: 'Sports',
    pricePerDay: 142,
    rating: 4.9,
    transmission: 'Automatic',
    fuelType: 'Petrol',
    topSpeed: '318 km/h',
    seats: 2,
    distance: '610m (18min)',
    available: true,
    imageAsset: 'assets/images/porsche_911_gt3.png',
    hostName: 'Daniel Mercer',
    hostInitials: 'DM',
    isFeatured: false,
  ),
  RentalCar(
    id: 'maybach-s680',
    name: 'Mercedes-Maybach S 680',
    make: 'Mercedes-Maybach',
    ctaName: 'Maybach',
    vehicleType: 'Luxury',
    pricePerDay: 180,
    rating: 5.0,
    transmission: 'Automatic',
    fuelType: 'Hybrid',
    topSpeed: '250 km/h',
    seats: 4,
    distance: '850m (22min)',
    available: true,
    imageAsset: 'assets/images/maybach_card.png',
    hostName: 'Liam Sterling',
    hostInitials: 'LS',
    isFeatured: false,
  ),
];
