import 'package:auto_route/annotations.dart';
import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_empty_state.dart';
import 'package:cubit_template/features/auth/widgets/app_screen_layout.dart';
import 'package:cubit_template/features/customer/booking/cubit/booking_cubit.dart';
import 'package:cubit_template/features/customer/booking/cubit/booking_state.dart';
import 'package:cubit_template/features/customer/booking/widgets/customer_bottom_nav_widget.dart';
import 'package:cubit_template/features/customer/booking/widgets/service_list_widget.dart';
import 'package:cubit_template/features/customer/home/screens/home_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class CustomerMainScreen extends StatefulWidget {
  const CustomerMainScreen({super.key});

  @override
  State<CustomerMainScreen> createState() => _CustomerMainScreenState();
}

class _CustomerMainScreenState extends State<CustomerMainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookingCubit()..initBooking(),
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: [
            const HomeScreen(),
            _buildServicesTab(context),
            _buildBookingsTab(context),
            _buildProfileTab(context),
          ],
        ),
        bottomNavigationBar: CustomerBottomNavWidget(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
      ),
    );
  }

  Widget _buildServicesTab(BuildContext context) {
    return AppScreenLayout(
      padding: EdgeInsets.zero,
      appBar: const CkAppBar(
        title: 'আমাদের সার্ভিসসমূহ',
        disableBack: true,
        hideBack: true,
      ),
      body: BlocBuilder<BookingCubit, BookingState>(
        builder: (context, state) {
          if (state is BookingFlowState) {
            final cubit = context.read<BookingCubit>();

            return ServiceListWidget(
              categories: state.categories,
              services: state.services,
              onCategorySelect: (id) => cubit.selectCategory(id),
              onSearch: (q) => cubit.searchServices(q),
              onSelectService: (service) {
                cubit.selectService(service);
                // Open booking wizard step
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildBookingsTab(BuildContext context) {
    return AppScreenLayout(
      appBar: const CkAppBar(
        title: 'আমার বুকিং ইতিহাস',
        disableBack: true,
        hideBack: true,
      ),
      body: AppEmptyState(
        icon: Icons.calendar_month_rounded,
        title: 'কোনো চলমান বুকিং নেই',
        message: 'আপনার বুকিং তালিকা এবং ইতিহাস এখানে দেখতে পাবেন।',
        buttonText: 'সার্ভিস খুঁজুন',
        onActionButtonTap: () {
          setState(() {
            _currentIndex = 1;
          });
        },
      ),
    );
  }

  Widget _buildProfileTab(BuildContext context) {
    return AppScreenLayout(
      appBar: const CkAppBar(
        title: 'প্রোফাইল ও সেটিংসে',
        disableBack: true,
        hideBack: true,
      ),
      body: AppEmptyState(
        icon: Icons.person_rounded,
        title: 'কাস্টমার প্রোফাইল',
        message: 'প্রোফাইল এডিট, ভাষা ও সেটিংস ফিচারটি শীঘ্রই আসছে।',
      ),
    );
  }
}
