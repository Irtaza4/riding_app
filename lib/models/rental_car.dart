enum RentalPeriod { daily, weekly, monthly }

class RentalCar {
  const RentalCar({
    required this.id,
    required this.name,
    required this.make,
    required this.ctaName,
    required this.watermark,
    required this.vehicleType,
    required this.pricePerDay,
    required this.rating,
    required this.transmission,
    required this.fuelType,
    required this.topSpeedKmh,
    required this.zeroToHundred,
    required this.seats,
    required this.distance,
    required this.available,
    required this.imageAsset,
    required this.hostName,
    required this.hostInitials,
    required this.licensePlate,
    required this.isFeatured,
  });

  final String id;
  final String name;
  final String make;
  final String ctaName;
  final String watermark;
  final String vehicleType;
  final int pricePerDay;
  final double rating;
  final String transmission;
  final String fuelType;
  final int topSpeedKmh;
  final String zeroToHundred;
  final int seats;
  final String distance;
  final bool available;
  final String imageAsset;
  final String hostName;
  final String hostInitials;
  final String licensePlate;
  final bool isFeatured;

  String get topSpeed => '$topSpeedKmh km/h';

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
  watermark: 'HURACÁN',
  vehicleType: 'Supercar',
  pricePerDay: 158,
  rating: 4.9,
  transmission: 'Automatic',
  fuelType: 'Petrol',
  topSpeedKmh: 325,
  zeroToHundred: '2.9s',
  seats: 2,
  distance: '425m (15min)',
  available: false,
  imageAsset: 'assets/images/lamborghini_huracan.png',
  hostName: 'Marcus Vance',
  hostInitials: 'MV',
  licensePlate: 'CRV · 488',
  isFeatured: true,
);

const rentalCars = <RentalCar>[
  featuredCar,
  RentalCar(
    id: 'porsche-911-gt3',
    name: 'Porsche 911 GT3',
    make: 'Porsche',
    ctaName: 'Porsche',
    watermark: '911 GT3',
    vehicleType: 'Sports',
    pricePerDay: 142,
    rating: 4.9,
    transmission: 'Automatic',
    fuelType: 'Petrol',
    topSpeedKmh: 318,
    zeroToHundred: '3.4s',
    seats: 2,
    distance: '610m (18min)',
    available: true,
    imageAsset: 'assets/images/porsche_911_gt3.png',
    hostName: 'Daniel Mercer',
    hostInitials: 'DM',
    licensePlate: 'CRV · 911',
    isFeatured: false,
  ),
  RentalCar(
    id: 'maybach-s680',
    name: 'Mercedes-Maybach S 680',
    make: 'Mercedes-Maybach',
    ctaName: 'Maybach',
    watermark: 'MAYBACH',
    vehicleType: 'Luxury',
    pricePerDay: 180,
    rating: 5.0,
    transmission: 'Automatic',
    fuelType: 'Hybrid',
    topSpeedKmh: 250,
    zeroToHundred: '4.5s',
    seats: 4,
    distance: '850m (22min)',
    available: true,
    imageAsset: 'assets/images/maybach_card.png',
    hostName: 'Liam Sterling',
    hostInitials: 'LS',
    licensePlate: 'CRV · 680',
    isFeatured: false,
  ),
];
