class BarberModel {
  final String id;
  final String name;
  final String role;
  final double rating;
  final int completedJobs;
  final bool isFree;
  final String avatarUrl;

  const BarberModel({
    required this.id,
    required this.name,
    required this.role,
    required this.rating,
    required this.completedJobs,
    required this.isFree,
    required this.avatarUrl,
  });
}
