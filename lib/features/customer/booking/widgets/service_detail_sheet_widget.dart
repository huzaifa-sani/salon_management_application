import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/features/customer/home/model/service_model.dart';
import 'package:material_ui/material_ui.dart';

class ServiceDetailSheetWidget extends StatelessWidget {
  final ServiceModel service;
  final VoidCallback onBookNow;

  const ServiceDetailSheetWidget({
    super.key,
    required this.service,
    required this.onBookNow,
  });

  static Future<void> show(
    BuildContext context, {
    required ServiceModel service,
    required VoidCallback onBookNow,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ServiceDetailSheetWidget(
        service: service,
        onBookNow: onBookNow,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: colors.bACKGROUND_card,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.r),
          topRight: Radius.circular(24.r),
        ),
      ),
      padding: EdgeInsets.all(20.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: colors.bACKGROUND_darkCardBoarder,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          16.height,
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: CkImage(
              src: service.imageUrl,
              height: 160,
              width: double.infinity,
              fill: BoxFit.cover,
            ),
          ),
          16.height,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CkText(
                  text: service.name,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  textColor: colors.tEXT_dark,
                ),
              ),
              CkText(
                text: service.formattedPrice,
                fontSize: 20,
                fontWeight: FontWeight.w800,
                textColor: colors.pRIMARY_brandClr,
              ),
            ],
          ),
          8.height,
          Row(
            children: [
              Icon(
                Icons.access_time_rounded,
                size: 14.w,
                color: colors.tEXT_sub,
              ),
              4.width,
              CkText(
                text: service.formattedDuration,
                fontSize: 13,
                fontWeight: FontWeight.w500,
                textColor: colors.tEXT_sub,
              ),
              16.width,
              Icon(
                Icons.star_rounded,
                size: 16.w,
                color: colors.ratingPremiumTags_goldAccent,
              ),
              4.width,
              CkText(
                text: '${service.rating} (${service.reviewCount} রিভিউ)',
                fontSize: 13,
                fontWeight: FontWeight.w600,
                textColor: colors.tEXT_dark,
              ),
            ],
          ),
          16.height,
          Divider(color: colors.bACKGROUND_darkCardBoarder, height: 1),
          16.height,
          CkText(
            text: 'সার্ভিস বিবরণী',
            fontSize: 14,
            fontWeight: FontWeight.w700,
            textColor: colors.tEXT_dark,
          ),
          6.height,
          CkText(
            text: 'আমাদের অভিজ্ঞ পেশাদার বার্বারদের মাধ্যমে আপনার কাঙ্ক্ষিত স্টাইল প্রদান করা হবে। প্রিমিয়াম প্রোডাক্ট এবং সর্বোচ্চ হাইজিন নিশ্চিত করা হয়।',
            fontSize: 13,
            fontWeight: FontWeight.w400,
            textColor: colors.tEXT_sub,
          ),
          16.height,
          CkText(
            text: 'যা যা অন্তর্ভুক্ত:',
            fontSize: 14,
            fontWeight: FontWeight.w700,
            textColor: colors.tEXT_dark,
          ),
          8.height,
          _buildIncludedItem(context, 'কাস্টম হেয়ারকাট কনসালটেশন'),
          4.height,
          _buildIncludedItem(context, 'প্রিমিয়াম শ্যাম্পু ও ওয়াস'),
          4.height,
          _buildIncludedItem(context, 'ব্লো ড্রায়ার ও ফাইনাল স্টাইলিং'),
          24.height,
          CkButton(
            titleText: 'এখনই বুক করুন',
            buttonColor: colors.pRIMARY_brandClr,
            titleColor: Colors.white,
            buttonRadius: 12.r,
            onTap: () {
              Navigator.of(context).pop();
              onBookNow();
            },
          ),
          10.height,
        ],
      ),
    );
  }

  Widget _buildIncludedItem(BuildContext context, String text) {
    final colors = context.colors;
    return Row(
      children: [
        Icon(
          Icons.check_circle_rounded,
          size: 16.w,
          color: colors.sTATUS_success,
        ),
        8.width,
        CkText(
          text: text,
          fontSize: 13,
          fontWeight: FontWeight.w500,
          textColor: colors.tEXT_dark,
        ),
      ],
    );
  }
}
