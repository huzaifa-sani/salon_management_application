import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

class AppConfirmDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmText;
  final String cancelText;
  final VoidCallback onConfirm;
  final bool isDanger;

  const AppConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    this.confirmText = 'হ্যাঁ, নিশ্চিত করুন',
    this.cancelText = 'বাতিল',
    required this.onConfirm,
    this.isDanger = false,
  });

  static Future<void> show(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'হ্যাঁ, নিশ্চিত করুন',
    String cancelText = 'বাতিল',
    required VoidCallback onConfirm,
    bool isDanger = false,
  }) {
    return showDialog(
      context: context,
      builder: (_) => AppConfirmDialog(
        title: title,
        message: message,
        confirmText: confirmText,
        cancelText: cancelText,
        onConfirm: onConfirm,
        isDanger: isDanger,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final primaryColor = isDanger ? colors.sTATUS_error : colors.pRIMARY_brandClr;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      backgroundColor: colors.bACKGROUND_card,
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isDanger ? Icons.warning_amber_rounded : Icons.info_outline_rounded,
                  color: primaryColor,
                  size: 24.w,
                ),
                10.width,
                Expanded(
                  child: CkText(
                    text: title,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    textColor: colors.tEXT_dark,
                  ),
                ),
              ],
            ),
            12.height,
            CkText(
              text: message,
              fontSize: 13,
              fontWeight: FontWeight.w400,
              textColor: colors.tEXT_sub,
            ),
            20.height,
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: CkText(
                    text: cancelText,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    textColor: colors.tEXT_sub,
                  ),
                ),
                12.width,
                CkButton(
                  titleText: confirmText,
                  buttonColor: primaryColor,
                  titleColor: Colors.white,
                  buttonRadius: 10.r,
                  onTap: () {
                    Navigator.of(context).pop();
                    onConfirm();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
