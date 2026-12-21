import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

enum AppBadgeType {
  free,
  busy,
  confirmed,
  completed,
  cancelled,
  pending,
}

class AppStatusBadge extends StatelessWidget {
  final AppBadgeType type;
  final String? customLabel;

  const AppStatusBadge({
    super.key,
    required this.type,
    this.customLabel,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final Color badgeBg;
    final Color badgeFg;
    final String defaultLabel;

    switch (type) {
      case AppBadgeType.free:
        badgeBg = colors.sTATUS_success.withValues(alpha: 0.12);
        badgeFg = colors.sTATUS_success;
        defaultLabel = 'Free';
        break;
      case AppBadgeType.busy:
        badgeBg = colors.sTATUS_error.withValues(alpha: 0.12);
        badgeFg = colors.sTATUS_error;
        defaultLabel = 'Busy';
        break;
      case AppBadgeType.confirmed:
        badgeBg = colors.pRIMARY_brandClr.withValues(alpha: 0.12);
        badgeFg = colors.pRIMARY_brandClr;
        defaultLabel = 'Confirmed';
        break;
      case AppBadgeType.completed:
        badgeBg = colors.sTATUS_success.withValues(alpha: 0.12);
        badgeFg = colors.sTATUS_success;
        defaultLabel = 'Completed';
        break;
      case AppBadgeType.cancelled:
        badgeBg = colors.sTATUS_error.withValues(alpha: 0.12);
        badgeFg = colors.sTATUS_error;
        defaultLabel = 'Cancelled';
        break;
      case AppBadgeType.pending:
        badgeBg = colors.ratingPremiumTags_goldAccent.withValues(alpha: 0.16);
        badgeFg = colors.ratingPremiumTags_goldAccent;
        defaultLabel = 'Pending';
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: badgeBg,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: badgeFg.withValues(alpha: 0.3),
          width: 1.w,
        ),
      ),
      child: CkText(
        text: customLabel ?? defaultLabel,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        textColor: badgeFg,
      ),
    );
  }
}
