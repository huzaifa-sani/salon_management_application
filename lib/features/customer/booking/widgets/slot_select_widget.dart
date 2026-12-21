import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/features/customer/booking/data/booking_demo_data.dart';
import 'package:cubit_template/features/customer/booking/model/time_slot_model.dart';
import 'package:material_ui/material_ui.dart';

class SlotSelectWidget extends StatelessWidget {
  final DateTime selectedDate;
  final TimeSlotModel? selectedTimeSlot;
  final ValueChanged<DateTime> onSelectDate;
  final ValueChanged<TimeSlotModel> onSelectTimeSlot;

  const SlotSelectWidget({
    super.key,
    required this.selectedDate,
    required this.selectedTimeSlot,
    required this.onSelectDate,
    required this.onSelectTimeSlot,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final dates = List.generate(7, (i) => DateTime.now().add(Duration(days: i)));

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CkText(
            text: 'তারিখ ও সময় সিলেক্ট করুন',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            textColor: colors.tEXT_dark,
          ),
          4.height,
          CkText(
            text: 'আপনার সুবিধাজনক বুকিংয়ের তারিখ ও টাইম স্লট বেছে নিন',
            fontSize: 12,
            fontWeight: FontWeight.w400,
            textColor: colors.tEXT_sub,
          ),
          16.height,
          SizedBox(
            height: 70.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: dates.length,
              separatorBuilder: (_, _) => 10.width,
              itemBuilder: (context, index) {
                final date = dates[index];
                final isSelected = date.day == selectedDate.day &&
                    date.month == selectedDate.month &&
                    date.year == selectedDate.year;

                final dayName = _getDayName(date.weekday);
                final dayNum = date.day.toString();
                final monthName = _getMonthName(date.month);

                return AppCard(
                  padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                  backgroundColor: isSelected ? colors.pRIMARY_brandClr : colors.bACKGROUND_card,
                  borderColor: isSelected ? colors.pRIMARY_brandClr : colors.bACKGROUND_darkCardBoarder,
                  onTap: () => onSelectDate(date),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CkText(
                        text: dayName,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        textColor: isSelected ? Colors.white.withValues(alpha: 0.8) : colors.tEXT_sub,
                      ),
                      2.height,
                      CkText(
                        text: '$dayNum $monthName',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        textColor: isSelected ? Colors.white : colors.tEXT_dark,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          24.height,
          _buildSlotSection(
            context,
            title: 'সকালের স্লট',
            slots: BookingDemoData.morningSlots,
          ),
          20.height,
          _buildSlotSection(
            context,
            title: 'দুপুর ও বিকালের স্লট',
            slots: BookingDemoData.afternoonSlots,
          ),
          20.height,
          _buildSlotSection(
            context,
            title: 'সন্ধ্যার স্লট',
            slots: BookingDemoData.eveningSlots,
          ),
        ],
      ),
    );
  }

  Widget _buildSlotSection(
    BuildContext context, {
    required String title,
    required List<TimeSlotModel> slots,
  }) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CkText(
          text: title,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          textColor: colors.tEXT_dark,
        ),
        10.height,
        Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: slots.map((slot) {
            final isSelected = selectedTimeSlot?.id == slot.id;
            final isAvailable = slot.isAvailable;

            return InkWell(
              onTap: isAvailable ? () => onSelectTimeSlot(slot) : null,
              borderRadius: BorderRadius.circular(10.r),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? colors.pRIMARY_brandClr
                      : isAvailable
                          ? colors.bACKGROUND_card
                          : colors.bACKGROUND_darkCardBoarder.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: isSelected
                        ? colors.pRIMARY_brandClr
                        : colors.bACKGROUND_darkCardBoarder,
                    width: 1.w,
                  ),
                ),
                child: CkText(
                  text: slot.timeLabel,
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  textColor: isSelected
                      ? Colors.white
                      : isAvailable
                          ? colors.tEXT_dark
                          : colors.tEXT_sub.withValues(alpha: 0.6),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  String _getDayName(int weekday) {
    switch (weekday) {
      case DateTime.monday:
        return 'সোম';
      case DateTime.tuesday:
        return 'মঙ্গল';
      case DateTime.wednesday:
        return 'বুধ';
      case DateTime.thursday:
        return 'বৃহঃ';
      case DateTime.friday:
        return 'শুক্র';
      case DateTime.saturday:
        return 'শনি';
      case DateTime.sunday:
        return 'রবি';
      default:
        return '';
    }
  }

  String _getMonthName(int month) {
    switch (month) {
      case 1:
        return 'জানু';
      case 2:
        return 'ফেব্রু';
      case 3:
        return 'মার্চ';
      case 4:
        return 'এপ্রিল';
      case 5:
        return 'মে';
      case 6:
        return 'জুন';
      case 7:
        return 'জুলাই';
      case 8:
        return 'আগস্ট';
      case 9:
        return 'সেপ্টে';
      case 10:
        return 'অক্টো';
      case 11:
        return 'নভে';
      case 12:
        return 'ডিসেম্বর';
      default:
        return '';
    }
  }
}
