class ServiceModel {
  final String id;
  final String name;
  final String categoryId;
  final double price;
  final int durationMinutes;
  final double rating;
  final int reviewCount;
  final String imageUrl;

  const ServiceModel({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.price,
    required this.durationMinutes,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
  });

  String get formattedPrice => '৳${price.toStringAsFixed(0)}';
  String get formattedDuration => '$durationMinutes মিনিট';
}
