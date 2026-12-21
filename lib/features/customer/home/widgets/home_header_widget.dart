import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

class HomeHeaderWidget extends StatelessWidget {
  final String userName;
  final String userAvatar;
  final String location;
  final VoidCallback? onNotificationTap;

  const HomeHeaderWidget({
    super.key,
    this.userName = 'সাফওয়ান আহমেদ',
    this.userAvatar = 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
    this.location = 'ধানমন্ডি, ঢাকা',
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      children: [
        Container(
          width: 46.w,
          height: 46.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: colors.pRIMARY_brandClr,
              width: 2.w,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(23.r),
            child: CkImage(
              src: userAvatar,
              size: 46,
              fill: BoxFit.cover,
            ),
          ),
        ),
        12.width,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.location_on_rounded,
                    size: 14.w,
                    color: colors.pRIMARY_brandClr,
                  ),
                  4.width,
                  CkText(
                    text: location,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    textColor: colors.tEXT_sub,
                  ),
                ],
              ),
              2.height,
              CkText(
                text: 'স্বাগতম, $userName',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                textColor: colors.tEXT_dark,
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: colors.bACKGROUND_darkCard,
            shape: BoxShape.circle,
            border: Border.all(
              color: colors.bACKGROUND_darkCardBoarder,
              width: 1.w,
            ),
          ),
          child: IconButton(
            icon: Icon(
              Icons.notifications_none_rounded,
              color: colors.tEXT_dark,
              size: 22.w,
            ),
            onPressed: onNotificationTap,
          ),
        ),
      ],
    );
  }
}
