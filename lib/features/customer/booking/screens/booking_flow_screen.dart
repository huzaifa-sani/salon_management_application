import 'package:auto_route/annotations.dart';
import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_loading_state.dart';
import 'package:cubit_template/features/auth/widgets/app_screen_layout.dart';
import 'package:cubit_template/features/customer/booking/cubit/booking_cubit.dart';
import 'package:cubit_template/features/customer/booking/cubit/booking_state.dart';
import 'package:cubit_template/features/customer/booking/data/booking_demo_data.dart';
import 'package:cubit_template/features/customer/booking/screens/booking_success_screen.dart';
import 'package:cubit_template/features/customer/booking/widgets/barber_select_widget.dart';
import 'package:cubit_template/features/customer/booking/widgets/booking_summary_widget.dart';
import 'package:cubit_template/features/customer/booking/widgets/service_list_widget.dart';
import 'package:cubit_template/features/customer/booking/widgets/slot_select_widget.dart';
import 'package:cubit_template/features/customer/home/model/service_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class BookingFlowScreen extends StatelessWidget {
  final ServiceModel? initialService;

  const BookingFlowScreen({
    super.key,
    this.initialService,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookingCubit()..initBooking(initialService),
      child: const BookingFlowView(),
    );
  }
}

class BookingFlowView extends StatelessWidget {
  const BookingFlowView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BookingCubit, BookingState>(
      listener: (context, state) {
        if (state is BookingSuccessState) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => BookingSuccessScreen(
                bookingId: state.bookingId,
                bookingModel: state.bookingModel,
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        if (state is BookingSubmittingState) {
          return const Scaffold(
            body: AppLoadingState(message: 'বুকিং জমা দেওয়া হচ্ছে...'),
          );
        }

        if (state is BookingFlowState) {
          final cubit = context.read<BookingCubit>();

          return AppScreenLayout(
            padding: EdgeInsets.zero,
            appBar: CkAppBar(
              title: _getStepTitle(state.currentStep),
              onBackPress: () {
                if (state.currentStep > 0) {
                  cubit.previousStep();
                } else {
                  Navigator.of(context).pop();
                }
              },
            ),
            body: Column(
              children: [
                _buildStepProgressHeader(context, state.currentStep),
                Expanded(
                  child: _buildStepBody(context, cubit, state),
                ),
                if (state.currentStep > 0 && state.currentStep < 3)
                  _buildBottomNextBar(context, cubit, state),
              ],
            ),
          );
        }

        return const Scaffold(
          body: AppLoadingState(message: 'বুকিং সেটআপ হচ্ছে...'),
        );
      },
    );
  }

  Widget _buildStepProgressHeader(BuildContext context, int currentStep) {
    final colors = context.colors;
    final stepTitles = ['সার্ভিস', 'বার্বার', 'তারিখ/সময়', 'সমারি'];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: colors.bACKGROUND_card,
        border: Border(
          bottom: BorderSide(
            color: colors.bACKGROUND_darkCardBoarder,
            width: 1.w,
          ),
        ),
      ),
      child: Row(
        children: List.generate(4, (index) {
          final isActive = index == currentStep;
          final isCompleted = index < currentStep;

          return Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        height: 4.h,
                        decoration: BoxDecoration(
                          color: isCompleted || isActive
                              ? colors.pRIMARY_brandClr
                              : colors.bACKGROUND_darkCardBoarder,
                          borderRadius: BorderRadius.circular(2.r),
                        ),
                      ),
                      6.height,
                      CkText(
                        text: stepTitles[index],
                        fontSize: 10,
                        fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                        textColor: isActive || isCompleted
                            ? colors.pRIMARY_brandClr
                            : colors.tEXT_sub,
                      ),
                    ],
                  ),
                ),
                if (index < 3) 6.width,
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildStepBody(
    BuildContext context,
    BookingCubit cubit,
    BookingFlowState state,
  ) {
    switch (state.currentStep) {
      case 0:
        return ServiceListWidget(
          categories: state.categories,
          services: state.services,
          onCategorySelect: (id) => cubit.selectCategory(id),
          onSearch: (q) => cubit.searchServices(q),
          onSelectService: (service) => cubit.selectService(service),
        );
      case 1:
        return BarberSelectWidget(
          barbers: BookingDemoData.barbers,
          selectedBarber: state.bookingModel.selectedBarber,
          onSelectBarber: (barber) => cubit.selectBarber(barber),
        );
      case 2:
        return SlotSelectWidget(
          selectedDate: state.bookingModel.selectedDate ?? DateTime.now(),
          selectedTimeSlot: state.bookingModel.selectedTimeSlot,
          onSelectDate: (date) => cubit.selectDate(date),
          onSelectTimeSlot: (slot) => cubit.selectTimeSlot(slot),
        );
      case 3:
        return BookingSummaryWidget(
          bookingModel: state.bookingModel,
          onSelectPaymentMethod: (m) => cubit.selectPaymentMethod(m),
          onConfirmBooking: () => cubit.confirmBooking(),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildBottomNextBar(
    BuildContext context,
    BookingCubit cubit,
    BookingFlowState state,
  ) {
    final colors = context.colors;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: colors.bACKGROUND_card,
        border: Border(
          top: BorderSide(
            color: colors.bACKGROUND_darkCardBoarder,
            width: 1.w,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CkText(
                  text: 'সর্বমোট:',
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  textColor: colors.tEXT_sub,
                ),
                CkText(
                  text: state.bookingModel.formattedTotal,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  textColor: colors.pRIMARY_brandClr,
                ),
              ],
            ),
          ),
          16.width,
          CkButton(
            titleText: 'পরবর্তী ধাপ ➔',
            buttonColor: colors.pRIMARY_brandClr,
            titleColor: Colors.white,
            buttonRadius: 10.r,
            onTap: () => cubit.nextStep(),
          ),
        ],
      ),
    );
  }

  String _getStepTitle(int step) {
    switch (step) {
      case 0:
        return 'সার্ভিস সিলেক্ট';
      case 1:
        return 'বার্বার পছন্দ';
      case 2:
        return 'তারিখ ও সময়';
      case 3:
        return 'বুকিং সমারি';
      default:
        return 'বুকিং';
    }
  }
}
