import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/features/customer/home/model/category_model.dart';
import 'package:material_ui/material_ui.dart';

class HomeCategoriesWidget extends StatelessWidget {
  final List<CategoryModel> categories;
  final ValueChanged<String> onSelectCategory;

  const HomeCategoriesWidget({
    super.key,
    required this.categories,
    required this.onSelectCategory,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return SizedBox(
      height: 42.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => 8.width,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category.isSelected;

          return InkWell(
            onTap: () => onSelectCategory(category.id),
            borderRadius: BorderRadius.circular(20.r),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected ? colors.pRIMARY_brandClr : colors.bACKGROUND_darkCard,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: isSelected ? colors.pRIMARY_brandClr : colors.bACKGROUND_darkCardBoarder,
                  width: 1.w,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    category.icon,
                    size: 16.w,
                    color: isSelected ? Colors.white : colors.tEXT_sub,
                  ),
                  6.width,
                  CkText(
                    text: category.name,
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    textColor: isSelected ? Colors.white : colors.tEXT_dark,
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
