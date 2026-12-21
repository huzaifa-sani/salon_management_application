import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

class AppEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? buttonText;
  final VoidCallback? onActionButtonTap;

  const AppEmptyState({
    super.key,
    this.icon = Icons.inbox_outlined,
    required this.title,
    required this.message,
    this.buttonText,
    this.onActionButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(18.w),
              decoration: BoxDecoration(
                color: colors.pRIMARY_brandClr.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 40.w,
                color: colors.pRIMARY_brandClr,
              ),
            ),
            16.height,
            CkText(
              text: title,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              textColor: colors.tEXT_dark,
              textAlign: TextAlign.center,
            ),
            8.height,
            CkText(
              text: message,
              fontSize: 13,
              fontWeight: FontWeight.w400,
              textColor: colors.tEXT_sub,
              textAlign: TextAlign.center,
            ),
            if (buttonText != null && onActionButtonTap != null) ...[
              20.height,
              CkButton(
                titleText: buttonText!,
                onTap: onActionButtonTap,
                buttonColor: colors.pRIMARY_brandClr,
                titleColor: Colors.white,
                buttonRadius: 10.r,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
