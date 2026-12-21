import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/core/widgets/app_status_badge.dart';
import 'package:cubit_template/features/customer/home/model/barber_model.dart';
import 'package:material_ui/material_ui.dart';

class HomeBarbersWidget extends StatelessWidget {
  final List<BarberModel> barbers;
  final ValueChanged<BarberModel>? onBarberTap;

  const HomeBarbersWidget({
    super.key,
    required this.barbers,
    this.onBarberTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return SizedBox(
      height: 120.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: barbers.length,
        separatorBuilder: (_, __) => 12.width,
        itemBuilder: (context, index) {
          final barber = barbers[index];

          return SizedBox(
            width: 220.w,
            child: AppCard(
              padding: EdgeInsets.all(12.w),
              onTap: () => onBarberTap?.call(barber),
              child: Row(
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(25.r),
                        child: CkImage(
                          src: barber.avatarUrl,
                          size: 50,
                          fill: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 12.w,
                          height: 12.h,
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
                  10.width,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: CkText(
                                text: barber.name,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                textColor: colors.tEXT_dark,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        2.height,
                        CkText(
                          text: barber.role,
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          textColor: colors.tEXT_sub,
                        ),
                        6.height,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  size: 14.w,
                                  color: colors.ratingPremiumTags_goldAccent,
                                ),
                                2.width,
                                CkText(
                                  text: '${barber.rating} (${barber.completedJobs})',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  textColor: colors.tEXT_dark,
                                ),
                              ],
                            ),
                            AppStatusBadge(
                              type: barber.isFree ? AppBadgeType.free : AppBadgeType.busy,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
