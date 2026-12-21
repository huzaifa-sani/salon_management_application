import 'package:auto_route/annotations.dart';
import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_empty_state.dart';
import 'package:cubit_template/core/widgets/app_error_state.dart';
import 'package:cubit_template/core/widgets/app_loading_state.dart';
import 'package:cubit_template/core/widgets/app_section_header.dart';
import 'package:cubit_template/features/auth/widgets/app_screen_layout.dart';
import 'package:cubit_template/features/customer/home/cubit/home_cubit.dart';
import 'package:cubit_template/features/customer/home/cubit/home_state.dart';
import 'package:cubit_template/features/customer/home/widgets/home_barbers_widget.dart';
import 'package:cubit_template/features/customer/home/widgets/home_categories_widget.dart';
import 'package:cubit_template/features/customer/home/widgets/home_header_widget.dart';
import 'package:cubit_template/features/customer/home/widgets/home_popular_services_widget.dart';
import 'package:cubit_template/features/customer/home/widgets/home_search_widget.dart';
import 'package:cubit_template/features/customer/home/widgets/upcoming_booking_card_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..loadHomeData(),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AppScreenLayout(
      padding: EdgeInsets.zero,
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const AppLoadingState(message: 'হোম পেজ লোড হচ্ছে...');
          }

          if (state is HomeError) {
            return AppErrorState(
              errorMessage: state.errorMessage,
              onRetry: () => context.read<HomeCubit>().loadHomeData(),
            );
          }

          if (state is HomeEmpty) {
            return AppEmptyState(
              title: 'তথ্য খালি',
              message: state.message,
              buttonText: 'পুনরায় লোড করুন',
              onActionButtonTap: () => context.read<HomeCubit>().loadHomeData(),
            );
          }

          if (state is HomeLoaded) {
            final cubit = context.read<HomeCubit>();

            return RefreshIndicator(
              color: colors.pRIMARY_brandClr,
              onRefresh: () => cubit.loadHomeData(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HomeHeaderWidget(),
                    16.height,
                    HomeSearchWidget(
                      onChanged: (query) => cubit.searchServices(query),
                    ),
                    if (state.upcomingBooking != null) ...[
                      20.height,
                      AppSectionHeader(
                        title: 'আসন্ন বুকিং',
                        actionTitle: 'বিস্তারিত',
                        onActionTap: () {},
                      ),
                      12.height,
                      UpcomingBookingCardWidget(
                        booking: state.upcomingBooking!,
                        onCancelBooking: () {
                          cubit.cancelBooking(state.upcomingBooking!.id);
                        },
                      ),
                    ],
                    20.height,
                    AppSectionHeader(
                      title: 'ক্যাটাগরি',
                      onActionTap: () {},
                    ),
                    12.height,
                    HomeCategoriesWidget(
                      categories: state.categories,
                      onSelectCategory: (categoryId) {
                        cubit.selectCategory(categoryId);
                      },
                    ),
                    20.height,
                    AppSectionHeader(
                      title: 'জনপ্রিয় সার্ভিসসমূহ',
                      onActionTap: () {},
                    ),
                    12.height,
                    HomePopularServicesWidget(
                      services: state.services,
                      onBookTap: (service) {},
                    ),
                    20.height,
                    AppSectionHeader(
                      title: 'আমাদের বার্বারগণ',
                      onActionTap: () {},
                    ),
                    12.height,
                    HomeBarbersWidget(
                      barbers: state.barbers,
                      onBarberTap: (barber) {},
                    ),
                    24.height,
                  ],
                ),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
