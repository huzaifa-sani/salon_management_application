import 'package:cubit_template/features/customer/booking/model/booking_flow_model.dart';
import 'package:cubit_template/features/customer/home/model/category_model.dart';
import 'package:cubit_template/features/customer/home/model/service_model.dart';

abstract class BookingState {
  const BookingState();
}

class BookingInitial extends BookingState {
  const BookingInitial();
}

class BookingLoading extends BookingState {
  const BookingLoading();
}

class BookingFlowState extends BookingState {
  final int currentStep; // 0: Services, 1: Barber, 2: Date & Slot, 3: Summary
  final BookingFlowModel bookingModel;
  final List<CategoryModel> categories;
  final List<ServiceModel> services;
  final String selectedCategoryId;
  final String searchQuery;

  const BookingFlowState({
    required this.currentStep,
    required this.bookingModel,
    required this.categories,
    required this.services,
    this.selectedCategoryId = 'all',
    this.searchQuery = '',
  });

  BookingFlowState copyWith({
    int? currentStep,
    BookingFlowModel? bookingModel,
    List<CategoryModel>? categories,
    List<ServiceModel>? services,
    String? selectedCategoryId,
    String? searchQuery,
  }) {
    return BookingFlowState(
      currentStep: currentStep ?? this.currentStep,
      bookingModel: bookingModel ?? this.bookingModel,
      categories: categories ?? this.categories,
      services: services ?? this.services,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class BookingSubmittingState extends BookingState {
  const BookingSubmittingState();
}

class BookingSuccessState extends BookingState {
  final String bookingId;
  final BookingFlowModel bookingModel;

  const BookingSuccessState({
    required this.bookingId,
    required this.bookingModel,
  });
}

class BookingErrorState extends BookingState {
  final String errorMessage;

  const BookingErrorState({required this.errorMessage});
}
