import 'package:cubit_template/core/widgets/app_status_badge.dart';

class UpcomingBookingModel {
  final String id;
  final String serviceName;
  final String barberName;
  final String barberAvatar;
  final String date;
  final String time;
  final double price;
  final AppBadgeType status;

  const UpcomingBookingModel({
    required this.id,
    required this.serviceName,
    required this.barberName,
    required this.barberAvatar,
    required this.date,
    required this.time,
    required this.price,
    required this.status,
  });

  String get formattedPrice => '৳${price.toStringAsFixed(0)}';
}
