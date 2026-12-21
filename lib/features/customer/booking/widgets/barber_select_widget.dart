import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/core/widgets/app_status_badge.dart';
import 'package:cubit_template/features/customer/home/model/barber_model.dart';
import 'package:material_ui/material_ui.dart';

class BarberSelectWidget extends StatelessWidget {
  final List<BarberModel> barbers;
  final BarberModel? selectedBarber;
  final ValueChanged<BarberModel> onSelectBarber;

  const BarberSelectWidget({
    super.key,
    required this.barbers,
    required this.selectedBarber,
    required this.onSelectBarber,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CkText(
            text: 'পছন্দের বার্বার সিলেক্ট করুন',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            textColor: colors.tEXT_dark,
          ),
          4.height,
          CkText(
            text: 'আপনার সার্ভিসের জন্য অভিজ্ঞ যেকোনো একজন স্টাইলিস্ট বেছে নিন',
            fontSize: 12,
            fontWeight: FontWeight.w400,
            textColor: colors.tEXT_sub,
          ),
          16.height,
          Expanded(
            child: ListView.separated(
              itemCount: barbers.length,
              separatorBuilder: (_, _) => 12.height,
              itemBuilder: (context, index) {
                final barber = barbers[index];
                final isSelected = selectedBarber?.id == barber.id;

                return AppCard(
                  backgroundColor: isSelected
                      ? colors.pRIMARY_brandClr.withValues(alpha: 0.08)
                      : colors.bACKGROUND_card,
                  borderColor: isSelected
                      ? colors.pRIMARY_brandClr
                      : colors.bACKGROUND_darkCardBoarder,
                  onTap: () => onSelectBarber(barber),
                  child: Row(
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(30.r),
                            child: CkImage(
                              src: barber.avatarUrl,
                              size: 60,
                              fill: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 14.w,
                              height: 14.h,
                              decoration: BoxDecoration(
                                color: barber.isFree ? colors.sTATUS_success : colors.sTATUS_error,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2.w,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      14.width,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: CkText(
                                    text: barber.name,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    textColor: colors.tEXT_dark,
                                  ),
                                ),
                                AppStatusBadge(
                                  type: barber.isFree ? AppBadgeType.free : AppBadgeType.busy,
                                ),
                              ],
                            ),
                            4.height,
                            CkText(
                              text: barber.role,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              textColor: colors.tEXT_sub,
                            ),
                            8.height,
                            Row(
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  size: 16.w,
                                  color: colors.ratingPremiumTags_goldAccent,
                                ),
                                4.width,
                                CkText(
                                  text: '${barber.rating} (${barber.completedJobs}+ সার্ভিস)',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  textColor: colors.tEXT_dark,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      10.width,
                      Icon(
                        isSelected ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
                        color: isSelected ? colors.pRIMARY_brandClr : colors.tEXT_sub,
                        size: 22.w,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
