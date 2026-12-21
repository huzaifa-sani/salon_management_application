import 'package:auto_route/annotations.dart';
import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/features/auth/widgets/app_screen_layout.dart';
import 'package:cubit_template/features/customer/booking/model/booking_flow_model.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class BookingSuccessScreen extends StatelessWidget {
  final String bookingId;
  final BookingFlowModel bookingModel;

  const BookingSuccessScreen({
    super.key,
    required this.bookingId,
    required this.bookingModel,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final service = bookingModel.selectedService;
    final barber = bookingModel.selectedBarber;

    return AppScreenLayout(
      useSafeArea: true,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: colors.sTATUS_success.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_rounded,
                  size: 64.w,
                  color: colors.sTATUS_success,
                ),
              ),
              20.height,
              CkText(
                text: 'বুকিং সফল হয়েছে!',
                fontSize: 22,
                fontWeight: FontWeight.w800,
                textColor: colors.tEXT_dark,
              ),
              8.height,
              CkText(
                text: 'আপনার বুকিং সফলভাবে গ্রহণ করা হয়েছে। কনফার্মেশন বিস্তারিত নিচে দেওয়া হলো।',
                fontSize: 13,
                fontWeight: FontWeight.w400,
                textColor: colors.tEXT_sub,
                textAlign: TextAlign.center,
              ),
              24.height,
              AppCard(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CkText(
                          text: 'বুকিং আইডি:',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          textColor: colors.tEXT_sub,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: colors.pRIMARY_brandClr.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: CkText(
                            text: bookingId,
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            textColor: colors.pRIMARY_brandClr,
                          ),
                        ),
                      ],
                    ),
                    12.height,
                    Divider(color: colors.bACKGROUND_darkCardBoarder, height: 1),
                    12.height,
                    _buildRow(context, 'সার্ভিস:', service?.name ?? '-'),
                    8.height,
                    _buildRow(context, 'বার্বার:', barber?.name ?? '-'),
                    8.height,
                    _buildRow(context, 'সময়:', '${_formatDate(bookingModel.selectedDate)} • ${bookingModel.selectedTimeSlot?.timeLabel ?? '-'}'),
                    8.height,
                    _buildRow(context, 'মোট পরিশোধিত:', bookingModel.formattedTotal, isPrice: true),
                  ],
                ),
              ),
              28.height,
              CkButton(
                titleText: 'হোম পেজে ফিরে যান',
                buttonColor: colors.pRIMARY_brandClr,
                titleColor: Colors.white,
                buttonRadius: 12.r,
                onTap: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(BuildContext context, String label, String value, {bool isPrice = false}) {
    final colors = context.colors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CkText(
          text: label,
          fontSize: 12,
          fontWeight: FontWeight.w400,
          textColor: colors.tEXT_sub,
        ),
        CkText(
          text: value,
          fontSize: isPrice ? 15 : 13,
          fontWeight: isPrice ? FontWeight.w800 : FontWeight.w600,
          textColor: isPrice ? colors.pRIMARY_brandClr : colors.tEXT_dark,
        ),
      ],
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    return '${date.day}/${date.month}/${date.year}';
  }
}
