class StoreModel {
  final String id;
  final String name;
  final String description;
  final String address;
  final double rating;
  final int reviewCount;
  final double distanceKm;
  final bool isOpen;
  final String imageUrl;
  final double latitude;
  final double longitude;
  final Map<String, String> hours;
  final String about;

  const StoreModel({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.rating,
    required this.reviewCount,
    required this.distanceKm,
    required this.isOpen,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
    required this.hours,
    required this.about,
  });
}
