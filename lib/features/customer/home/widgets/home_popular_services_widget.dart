import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/features/customer/home/model/service_model.dart';
import 'package:material_ui/material_ui.dart';

class HomePopularServicesWidget extends StatelessWidget {
  final List<ServiceModel> services;
  final ValueChanged<ServiceModel>? onBookTap;

  const HomePopularServicesWidget({
    super.key,
    required this.services,
    this.onBookTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    if (services.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20.h),
          child: CkText(
            text: 'কোনো সার্ভিস পাওয়া যায়নি',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            textColor: colors.tEXT_sub,
          ),
        ),
      );
    }

    return SizedBox(
      height: 220.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: services.length,
        separatorBuilder: (_, _) => 12.width,
        itemBuilder: (context, index) {
          final service = services[index];

          return SizedBox(
            width: 170.w,
            child: AppCard(
              padding: EdgeInsets.zero,
              onTap: () => onBookTap?.call(service),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(14.r),
                          topRight: Radius.circular(14.r),
                        ),
                        child: CkImage(
                          src: service.imageUrl,
                          height: 105,
                          fill: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 8.h,
                        right: 8.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.65),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.star_rounded,
                                size: 12.w,
                                color: colors.ratingPremiumTags_goldAccent,
                              ),
                              3.width,
                              CkText(
                                text: service.rating.toString(),
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                textColor: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CkText(
                          text: service.name,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          textColor: colors.tEXT_dark,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        4.height,
                        Row(
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              size: 12.w,
                              color: colors.tEXT_sub,
                            ),
                            4.width,
                            CkText(
                              text: service.formattedDuration,
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                              textColor: colors.tEXT_sub,
                            ),
                          ],
                        ),
                        8.height,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CkText(
                              text: service.formattedPrice,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              textColor: colors.pRIMARY_brandClr,
                            ),
                            Container(
                              padding: EdgeInsets.all(5.w),
                              decoration: BoxDecoration(
                                color: colors.pRIMARY_brandClr,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.add_rounded,
                                size: 14.w,
                                color: Colors.white,
                              ),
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
