import 'package:cubit_template/config/bloc/safe_cubit.dart';
import 'package:cubit_template/features/customer/home/cubit/home_state.dart';
import 'package:cubit_template/features/customer/home/data/home_demo_data.dart';
import 'package:cubit_template/features/customer/home/model/service_model.dart';

class HomeCubit extends SafeCubit<HomeState> {
  HomeCubit() : super(const HomeInitial());

  Future<void> loadHomeData() async {
    emit(const HomeLoading());
    await Future.delayed(const Duration(milliseconds: 300));

    try {
      emit(
        HomeLoaded(
          upcomingBooking: HomeDemoData.upcomingBooking,
          categories: HomeDemoData.categories,
          services: HomeDemoData.popularServices,
          barbers: HomeDemoData.barbers,
          selectedCategoryId: 'all',
          searchQuery: '',
        ),
      );
    } catch (e) {
      emit(HomeError(errorMessage: 'হোম পেজের তথ্য লোড করতে সমস্যা হয়েছে: ${e.toString()}'));
    }
  }

  void selectCategory(String categoryId) {
    if (state is! HomeLoaded) return;
    final currentState = state as HomeLoaded;

    final updatedCategories = currentState.categories.map((c) {
      return c.copyWith(isSelected: c.id == categoryId);
    }).toList();

    List<ServiceModel> filteredServices = HomeDemoData.popularServices;
    if (categoryId != 'all') {
      filteredServices = HomeDemoData.popularServices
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
    if (state is! HomeLoaded) return;
    final currentState = state as HomeLoaded;

    List<ServiceModel> filteredServices = HomeDemoData.popularServices;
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

  void cancelBooking(String bookingId) {
    if (state is! HomeLoaded) return;
    final currentState = state as HomeLoaded;

    emit(
      HomeLoaded(
        upcomingBooking: null,
        categories: currentState.categories,
        services: currentState.services,
        barbers: currentState.barbers,
        selectedCategoryId: currentState.selectedCategoryId,
        searchQuery: currentState.searchQuery,
      ),
    );
  }
}
