class TimeSlotModel {
  final String id;
  final String timeLabel;
  final String period;
  final bool isAvailable;

  const TimeSlotModel({
    required this.id,
    required this.timeLabel,
    required this.period,
    this.isAvailable = true,
  });
}
