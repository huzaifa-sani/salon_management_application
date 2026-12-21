import 'package:cubit_template/features/customer/home/model/barber_model.dart';
import 'package:cubit_template/features/customer/home/model/category_model.dart';
import 'package:cubit_template/features/customer/home/model/service_model.dart';
import 'package:cubit_template/features/customer/home/model/upcoming_booking_model.dart';

abstract class HomeState {
  const HomeState();
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final UpcomingBookingModel? upcomingBooking;
  final List<CategoryModel> categories;
  final List<ServiceModel> services;
  final List<BarberModel> barbers;
  final String selectedCategoryId;
  final String searchQuery;

  const HomeLoaded({
    this.upcomingBooking,
    required this.categories,
    required this.services,
    required this.barbers,
    this.selectedCategoryId = 'all',
    this.searchQuery = '',
  });

  HomeLoaded copyWith({
    UpcomingBookingModel? upcomingBooking,
    List<CategoryModel>? categories,
    List<ServiceModel>? services,
    List<BarberModel>? barbers,
    String? selectedCategoryId,
    String? searchQuery,
  }) {
    return HomeLoaded(
      upcomingBooking: upcomingBooking ?? this.upcomingBooking,
      categories: categories ?? this.categories,
      services: services ?? this.services,
      barbers: barbers ?? this.barbers,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class HomeEmpty extends HomeState {
  final String message;

  const HomeEmpty({required this.message});
}

class HomeError extends HomeState {
  final String errorMessage;

  const HomeError({required this.errorMessage});
}
