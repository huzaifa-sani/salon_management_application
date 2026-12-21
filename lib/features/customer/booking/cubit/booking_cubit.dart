import 'package:cubit_template/config/bloc/safe_cubit.dart';
import 'package:cubit_template/features/customer/booking/cubit/booking_state.dart';
import 'package:cubit_template/features/customer/booking/data/booking_demo_data.dart';
import 'package:cubit_template/features/customer/booking/model/booking_flow_model.dart';
import 'package:cubit_template/features/customer/booking/model/time_slot_model.dart';
import 'package:cubit_template/features/customer/home/data/home_demo_data.dart';
import 'package:cubit_template/features/customer/home/model/barber_model.dart';
import 'package:cubit_template/features/customer/home/model/service_model.dart';

class BookingCubit extends SafeCubit<BookingState> {
  BookingCubit() : super(const BookingInitial());

  void initBooking([ServiceModel? initialService]) {
    emit(const BookingLoading());
    final defaultService = initialService ?? BookingDemoData.allServices.first;
    final defaultBarber = BookingDemoData.barbers.first;
    final defaultDate = DateTime.now();
    final defaultSlot = BookingDemoData.morningSlots.first;

    emit(
      BookingFlowState(
        currentStep: initialService != null ? 1 : 0,
        bookingModel: BookingFlowModel(
          selectedService: defaultService,
          selectedBarber: defaultBarber,
          selectedDate: defaultDate,
          selectedTimeSlot: defaultSlot,
        ),
        categories: HomeDemoData.categories,
        services: BookingDemoData.allServices,
        selectedCategoryId: 'all',
        searchQuery: '',
      ),
    );
  }

  void selectCategory(String categoryId) {
    if (state is! BookingFlowState) return;
    final currentState = state as BookingFlowState;

    final updatedCategories = currentState.categories.map((c) {
      return c.copyWith(isSelected: c.id == categoryId);
    }).toList();

    List<ServiceModel> filteredServices = BookingDemoData.allServices;
    if (categoryId != 'all') {
      filteredServices = BookingDemoData.allServices
          .where((s) => s.categoryId == categoryId)
          .toList();
    }

    if (currentState.searchQuery.isNotEmpty) {
      filteredServices = filteredServices
          .where((s) => s.name.toLowerCase().contains(currentState.searchQuery.toLowerCase()))
          .toList();
    }

    emit(
      currentState.copyWith(
        categories: updatedCategories,
        services: filteredServices,
        selectedCategoryId: categoryId,
      ),
    );
  }

  void searchServices(String query) {
    if (state is! BookingFlowState) return;
    final currentState = state as BookingFlowState;

    List<ServiceModel> filteredServices = BookingDemoData.allServices;
    if (currentState.selectedCategoryId != 'all') {
      filteredServices = filteredServices
          .where((s) => s.categoryId == currentState.selectedCategoryId)
          .toList();
    }

    if (query.trim().isNotEmpty) {
      filteredServices = filteredServices
          .where((s) => s.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }

    emit(
      currentState.copyWith(
        services: filteredServices,
        searchQuery: query,
      ),
    );
  }

  void selectService(ServiceModel service) {
    if (state is! BookingFlowState) return;
    final currentState = state as BookingFlowState;

    emit(
      currentState.copyWith(
        bookingModel: currentState.bookingModel.copyWith(selectedService: service),
        currentStep: 1, // Move to Barber Select
      ),
    );
  }

  void selectBarber(BarberModel barber) {
    if (state is! BookingFlowState) return;
    final currentState = state as BookingFlowState;

    emit(
      currentState.copyWith(
        bookingModel: currentState.bookingModel.copyWith(selectedBarber: barber),
      ),
    );
  }

  void selectDate(DateTime date) {
    if (state is! BookingFlowState) return;
    final currentState = state as BookingFlowState;

    emit(
      currentState.copyWith(
        bookingModel: currentState.bookingModel.copyWith(selectedDate: date),
      ),
    );
  }

  void selectTimeSlot(TimeSlotModel slot) {
    if (state is! BookingFlowState) return;
    final currentState = state as BookingFlowState;

    emit(
      currentState.copyWith(
        bookingModel: currentState.bookingModel.copyWith(selectedTimeSlot: slot),
      ),
    );
  }

  void selectPaymentMethod(PaymentMethod method) {
    if (state is! BookingFlowState) return;
    final currentState = state as BookingFlowState;

    emit(
      currentState.copyWith(
        bookingModel: currentState.bookingModel.copyWith(paymentMethod: method),
      ),
    );
  }

  void goToStep(int step) {
    if (state is! BookingFlowState) return;
    final currentState = state as BookingFlowState;

    emit(currentState.copyWith(currentStep: step));
  }

  void nextStep() {
    if (state is! BookingFlowState) return;
    final currentState = state as BookingFlowState;

    if (currentState.currentStep < 3) {
      emit(currentState.copyWith(currentStep: currentState.currentStep + 1));
    }
  }

  void previousStep() {
    if (state is! BookingFlowState) return;
    final currentState = state as BookingFlowState;

    if (currentState.currentStep > 0) {
      emit(currentState.copyWith(currentStep: currentState.currentStep - 1));
    }
  }

  Future<void> confirmBooking() async {
    if (state is! BookingFlowState) return;
    final currentState = state as BookingFlowState;

    emit(const BookingSubmittingState());
    await Future.delayed(const Duration(milliseconds: 600));

    emit(
      BookingSuccessState(
        bookingId: 'B-1030',
        bookingModel: currentState.bookingModel,
      ),
    );
  }
}
