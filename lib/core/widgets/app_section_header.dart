import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

class AppSectionHeader extends StatelessWidget {
  final String title;
  final String? actionTitle;
  final VoidCallback? onActionTap;

  const AppSectionHeader({
    super.key,
    required this.title,
    this.actionTitle,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CkText(
          text: title,
          fontSize: 16,
          fontWeight: FontWeight.w700,
          textColor: colors.tEXT_dark,
        ),
        if (onActionTap != null)
          InkWell(
            onTap: onActionTap,
            borderRadius: BorderRadius.circular(6.r),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              child: CkText(
                text: actionTitle ?? 'সব দেখুন',
                fontSize: 13,
                fontWeight: FontWeight.w600,
                textColor: colors.pRIMARY_brandClr,
              ),
            ),
          ),
      ],
    );
  }
}
