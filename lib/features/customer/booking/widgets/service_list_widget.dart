import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/features/customer/booking/widgets/service_detail_sheet_widget.dart';
import 'package:cubit_template/features/customer/home/model/category_model.dart';
import 'package:cubit_template/features/customer/home/model/service_model.dart';
import 'package:cubit_template/features/customer/home/widgets/home_categories_widget.dart';
import 'package:cubit_template/features/customer/home/widgets/home_search_widget.dart';
import 'package:material_ui/material_ui.dart';

class ServiceListWidget extends StatelessWidget {
  final List<CategoryModel> categories;
  final List<ServiceModel> services;
  final ValueChanged<String> onCategorySelect;
  final ValueChanged<String> onSearch;
  final ValueChanged<ServiceModel> onSelectService;

  const ServiceListWidget({
    super.key,
    required this.categories,
    required this.services,
    required this.onCategorySelect,
    required this.onSearch,
    required this.onSelectService,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: HomeSearchWidget(onChanged: onSearch),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: HomeCategoriesWidget(
            categories: categories,
            onSelectCategory: onCategorySelect,
          ),
        ),
        8.height,
        Expanded(
          child: services.isEmpty
              ? Center(
                  child: CkText(
                    text: 'কোনো সার্ভিস পাওয়া যায়নি',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    textColor: colors.tEXT_sub,
                  ),
                )
              : ListView.separated(
                  padding: EdgeInsets.all(16.w),
                  itemCount: services.length,
                  separatorBuilder: (_, _) => 12.height,
                  itemBuilder: (context, index) {
                    final service = services[index];

                    return AppCard(
                      onTap: () {
                        ServiceDetailSheetWidget.show(
                          context,
                          service: service,
                          onBookNow: () => onSelectService(service),
                        );
                      },
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10.r),
                            child: CkImage(
                              src: service.imageUrl,
                              size: 70,
                              fill: BoxFit.cover,
                            ),
                          ),
                          12.width,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CkText(
                                  text: service.name,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  textColor: colors.tEXT_dark,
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
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      textColor: colors.tEXT_sub,
                                    ),
                                    12.width,
                                    Icon(
                                      Icons.star_rounded,
                                      size: 14.w,
                                      color: colors.ratingPremiumTags_goldAccent,
                                    ),
                                    2.width,
                                    CkText(
                                      text: '${service.rating}',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      textColor: colors.tEXT_dark,
                                    ),
                                  ],
                                ),
                                8.height,
                                CkText(
                                  text: service.formattedPrice,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  textColor: colors.pRIMARY_brandClr,
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 16.w,
                            color: colors.tEXT_sub,
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
