import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

class AppErrorState extends StatelessWidget {
  final String errorMessage;
  final VoidCallback onRetry;

  const AppErrorState({
    super.key,
    required this.errorMessage,
    required this.onRetry,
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
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: colors.sTATUS_error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline_rounded,
                size: 40.w,
                color: colors.sTATUS_error,
              ),
            ),
            16.height,
            CkText(
              text: 'একটি সমস্যা হয়েছে',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              textColor: colors.tEXT_dark,
            ),
            8.height,
            CkText(
              text: errorMessage,
              fontSize: 13,
              fontWeight: FontWeight.w400,
              textColor: colors.tEXT_sub,
              textAlign: TextAlign.center,
            ),
            20.height,
            CkButton(
              titleText: 'আবার চেষ্টা করুন',
              onTap: onRetry,
              buttonColor: colors.pRIMARY_brandClr,
              titleColor: Colors.white,
              buttonRadius: 10.r,
            ),
          ],
        ),
      ),
    );
  }
}
