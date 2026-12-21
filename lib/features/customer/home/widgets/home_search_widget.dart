import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

class HomeSearchWidget extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final VoidCallback? onFilterTap;

  const HomeSearchWidget({
    super.key,
    required this.onChanged,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      children: [
        Expanded(
          child: CkTextField(
            hintText: 'সার্ভিস বা বার্বার খুঁজুন...',
            prefixIcon: Icon(
              Icons.search_rounded,
              color: colors.tEXT_sub,
              size: 20.w,
            ),
            validationType: CkValidationType.notRequired,
            onChanged: onChanged,
          ),
        ),
        if (onFilterTap != null) ...[
          10.width,
          Container(
            height: 48.h,
            width: 48.w,
            decoration: BoxDecoration(
              color: colors.pRIMARY_brandClr,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: IconButton(
              icon: Icon(
                Icons.tune_rounded,
                color: Colors.white,
                size: 20.w,
              ),
              onPressed: onFilterTap,
            ),
          ),
        ],
      ],
    );
  }
}
