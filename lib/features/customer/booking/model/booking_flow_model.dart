import 'package:cubit_template/features/customer/booking/model/time_slot_model.dart';
import 'package:cubit_template/features/customer/home/model/barber_model.dart';
import 'package:cubit_template/features/customer/home/model/service_model.dart';

enum PaymentMethod {
  payAtSalon,
  bkash,
  nagad,
}

class BookingFlowModel {
  final ServiceModel? selectedService;
  final BarberModel? selectedBarber;
  final DateTime? selectedDate;
  final TimeSlotModel? selectedTimeSlot;
  final PaymentMethod paymentMethod;
  final double vatPercentage;

  const BookingFlowModel({
    this.selectedService,
    this.selectedBarber,
    this.selectedDate,
    this.selectedTimeSlot,
    this.paymentMethod = PaymentMethod.payAtSalon,
    this.vatPercentage = 5.0,
  });

  double get subtotal => selectedService?.price ?? 0.0;
  double get vatAmount => (subtotal * vatPercentage) / 100.0;
  double get totalAmount => subtotal + vatAmount;

  String get formattedSubtotal => '৳${subtotal.toStringAsFixed(0)}';
  String get formattedVat => '৳${vatAmount.toStringAsFixed(0)}';
  String get formattedTotal => '৳${totalAmount.toStringAsFixed(0)}';

  BookingFlowModel copyWith({
    ServiceModel? selectedService,
    BarberModel? selectedBarber,
    DateTime? selectedDate,
    TimeSlotModel? selectedTimeSlot,
    PaymentMethod? paymentMethod,
    double? vatPercentage,
  }) {
    return BookingFlowModel(
      selectedService: selectedService ?? this.selectedService,
      selectedBarber: selectedBarber ?? this.selectedBarber,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedTimeSlot: selectedTimeSlot ?? this.selectedTimeSlot,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      vatPercentage: vatPercentage ?? this.vatPercentage,
    );
  }
}
