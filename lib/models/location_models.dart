class PetSitter {
  final String id;
  final String name;
  final String serviceType;
  final int price;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final double distance;

  const PetSitter({
    required this.id,
    required this.name,
    required this.serviceType,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.distance,
  });
}

class Location {
  final String address;
  final double latitude;
  final double longitude;

  const Location({
    required this.address,
    required this.latitude,
    required this.longitude,
  });
}