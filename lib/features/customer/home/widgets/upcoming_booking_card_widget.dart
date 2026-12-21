import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/core/widgets/app_confirm_dialog.dart';
import 'package:cubit_template/core/widgets/app_status_badge.dart';
import 'package:cubit_template/features/customer/home/model/upcoming_booking_model.dart';
import 'package:material_ui/material_ui.dart';

class UpcomingBookingCardWidget extends StatelessWidget {
  final UpcomingBookingModel booking;
  final VoidCallback onCancelBooking;

  const UpcomingBookingCardWidget({
    super.key,
    required this.booking,
    required this.onCancelBooking,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AppCard(
      backgroundColor: colors.pRIMARY_brandClr,
      borderColor: Colors.transparent,
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      color: Colors.white,
                      size: 12.w,
                    ),
                    6.width,
                    CkText(
                      text: '${booking.date} • ${booking.time}',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      textColor: Colors.white,
                    ),
                  ],
                ),
              ),
              AppStatusBadge(
                type: booking.status,
                customLabel: 'নিশ্চিত করা হয়েছে',
              ),
            ],
          ),
          14.height,
          CkText(
            text: booking.serviceName,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            textColor: Colors.white,
          ),
          12.height,
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: CkImage(
                  src: booking.barberAvatar,
                  size: 32,
                  fill: BoxFit.cover,
                ),
              ),
              10.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CkText(
                      text: 'বার্বার:',
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      textColor: Colors.white.withValues(alpha: 0.8),
                    ),
                    CkText(
                      text: booking.barberName,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      textColor: Colors.white,
                    ),
                  ],
                ),
              ),
              CkText(
                text: booking.formattedPrice,
                fontSize: 16,
                fontWeight: FontWeight.w800,
                textColor: colors.ratingPremiumTags_goldAccent,
              ),
            ],
          ),
          14.height,
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.white.withValues(alpha: 0.4)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                  ),
                  onPressed: () {
                    AppConfirmDialog.show(
                      context,
                      title: 'বুকিং বাতিল করবেন?',
                      message: 'বুকিং বাতিল করলে সময় স্লটটি অন্য কারো জন্য উন্মুক্ত হয়ে যাবে।',
                      confirmText: 'হ্যাঁ, বাতিল করুন',
                      isDanger: true,
                      onConfirm: onCancelBooking,
                    );
                  },
                  child: const CkText(
                    text: 'বাতিল করুন',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    textColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
