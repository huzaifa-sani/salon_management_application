import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/features/customer/booking/model/booking_flow_model.dart';
import 'package:material_ui/material_ui.dart';

class BookingSummaryWidget extends StatelessWidget {
  final BookingFlowModel bookingModel;
  final ValueChanged<PaymentMethod> onSelectPaymentMethod;
  final VoidCallback onConfirmBooking;

  const BookingSummaryWidget({
    super.key,
    required this.bookingModel,
    required this.onSelectPaymentMethod,
    required this.onConfirmBooking,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final service = bookingModel.selectedService;
    final barber = bookingModel.selectedBarber;

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CkText(
            text: 'বুকিং সমারি ও পেমেন্ট',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            textColor: colors.tEXT_dark,
          ),
          4.height,
          CkText(
            text: 'আপনার সার্ভিস ও সময় নিশ্চিত করে পেমেন্ট মেথড সিলেক্ট করুন',
            fontSize: 12,
            fontWeight: FontWeight.w400,
            textColor: colors.tEXT_sub,
          ),
          16.height,
          // Booking Details Card
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CkText(
                  text: 'সার্ভিস ও বার্বার তথ্য',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  textColor: colors.pRIMARY_brandClr,
                ),
                12.height,
                _buildSummaryRow(
                  context,
                  title: 'সার্ভিস:',
                  value: service?.name ?? '-',
                  isBold: true,
                ),
                8.height,
                _buildSummaryRow(
                  context,
                  title: 'স্টাইলিস্ট / বার্বার:',
                  value: barber?.name ?? '-',
                ),
                8.height,
                _buildSummaryRow(
                  context,
                  title: 'তারিখ ও সময়:',
                  value: '${_formatDate(bookingModel.selectedDate)} • ${bookingModel.selectedTimeSlot?.timeLabel ?? '-'}',
                ),
                8.height,
                _buildSummaryRow(
                  context,
                  title: 'আনুমানিক সময়:',
                  value: service?.formattedDuration ?? '-',
                ),
              ],
            ),
          ),
          16.height,
          // Price Breakdown Card
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CkText(
                  text: 'মূল্য বিবরণী',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  textColor: colors.tEXT_dark,
                ),
                12.height,
                _buildPriceRow(context, 'সার্ভিস চার্জ:', bookingModel.formattedSubtotal),
                8.height,
                _buildPriceRow(context, 'ভ্যাট (${bookingModel.vatPercentage.toInt()}%):', bookingModel.formattedVat),
                12.height,
                Divider(color: colors.bACKGROUND_darkCardBoarder, height: 1),
                12.height,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CkText(
                      text: 'মোট পরিশোধযোগ্য:',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      textColor: colors.tEXT_dark,
                    ),
                    CkText(
                      text: bookingModel.formattedTotal,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      textColor: colors.pRIMARY_brandClr,
                    ),
                  ],
                ),
              ],
            ),
          ),
          20.height,
          CkText(
            text: 'পেমেন্ট মেথড সিলেক্ট করুন',
            fontSize: 14,
            fontWeight: FontWeight.w700,
            textColor: colors.tEXT_dark,
          ),
          12.height,
          _buildPaymentOption(
            context,
            method: PaymentMethod.payAtSalon,
            title: 'স্যালুনে সরাসরি ক্যাশ পেমেন্ট',
            subtitle: 'সার্ভিস শেষে ক্যাশ বা কার্ডে পে করুন',
            icon: Icons.payments_outlined,
          ),
          10.height,
          _buildPaymentOption(
            context,
            method: PaymentMethod.bkash,
            title: 'বিকাশ অনলাইন পেমেন্ট',
            subtitle: 'ইনস্ট্যান্ট ৫% ডিসকাউন্ট উপভোগ করুন',
            icon: Icons.account_balance_wallet_outlined,
          ),
          10.height,
          _buildPaymentOption(
            context,
            method: PaymentMethod.nagad,
            title: 'নগদ পেমেন্ট',
            subtitle: 'সহজ ও দ্রুত ডিজিটালাইজড পে',
            icon: Icons.smartphone_rounded,
          ),
          24.height,
          CkButton(
            titleText: 'বুকিং নিশ্চিত করুন',
            buttonColor: colors.pRIMARY_brandClr,
            titleColor: Colors.white,
            buttonRadius: 12.r,
            onTap: onConfirmBooking,
          ),
          12.height,
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    BuildContext context, {
    required String title,
    required String value,
    bool isBold = false,
  }) {
    final colors = context.colors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CkText(
          text: title,
          fontSize: 12,
          fontWeight: FontWeight.w400,
          textColor: colors.tEXT_sub,
        ),
        10.width,
        Expanded(
          child: CkText(
            text: value,
            fontSize: 13,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
            textColor: colors.tEXT_dark,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildPriceRow(BuildContext context, String label, String amount) {
    final colors = context.colors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CkText(
          text: label,
          fontSize: 13,
          fontWeight: FontWeight.w400,
          textColor: colors.tEXT_sub,
        ),
        CkText(
          text: amount,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          textColor: colors.tEXT_dark,
        ),
      ],
    );
  }

  Widget _buildPaymentOption(
    BuildContext context, {
    required PaymentMethod method,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final colors = context.colors;
    final isSelected = bookingModel.paymentMethod == method;

    return AppCard(
      padding: EdgeInsets.all(12.w),
      backgroundColor: isSelected ? colors.pRIMARY_brandClr.withValues(alpha: 0.08) : colors.bACKGROUND_card,
      borderColor: isSelected ? colors.pRIMARY_brandClr : colors.bACKGROUND_darkCardBoarder,
      onTap: () => onSelectPaymentMethod(method),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: isSelected ? colors.pRIMARY_brandClr : colors.bACKGROUND_darkPage,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 20.w,
              color: isSelected ? Colors.white : colors.pRIMARY_brandClr,
            ),
          ),
          12.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CkText(
                  text: title,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  textColor: colors.tEXT_dark,
                ),
                2.height,
                CkText(
                  text: subtitle,
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  textColor: colors.tEXT_sub,
                ),
              ],
            ),
          ),
          Icon(
            isSelected ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
            color: isSelected ? colors.pRIMARY_brandClr : colors.tEXT_sub,
            size: 22.w,
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    return '${date.day}/${date.month}/${date.year}';
  }
}
