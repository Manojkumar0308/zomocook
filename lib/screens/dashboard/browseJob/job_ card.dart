import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/utils/helper.dart';

import '../../../components/all_txt.dart';
import '../../../utils/app_color.dart';
import '../../../utils/app_images.dart';
import '../../../utils/dimension.dart';
import '../../../utils/space.dart';
class JobCard extends StatelessWidget {
  final double width;
  final double height;

  final String jobId;
  final String jobImg;
  final String category;
  final String tag;

  final String title;
  final String isUrgent;
  final String salary;

  final String company;
  final String address;
  final String experience;
  final String benefits;
  final String postedAgo;
  final Icon? child;
  final VoidCallback? onBookmarkTap;

  const JobCard({
    super.key,
    required this.width,
    required this.height,
    required this.jobId,
    required this.category,
    required this.tag,
    required this.title,
    required this.salary,
    required this.company,
    required this.address,
    required this.experience,
    required this.benefits,
    required this.postedAgo,
    required this.isUrgent,
    this.onBookmarkTap,
    required this.jobImg, this.child,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      width: width,
      padding: EdgeInsets.symmetric(
        horizontal: hrScreenPad(context),
        vertical: height * 0.015,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 Top tags
          Row(
            children: [
              _tagBox('Job ID-$jobId'),
              const SizedBox(width: 5),
              _tagBox(category),
              const Spacer(),
              _tagBox(tag, bg: Colors.green),
            ],
          ),

          GapV(0.012),

          /// 🔹 Image + Title
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _logo(),
              const SizedBox(width: 5),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: FourteenText(
                            txt: title,
                            weight: FontWeight.w600,
                            line: 1,
                            flow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (isUrgent != null && isUrgent.isNotEmpty) ...[
                          const SizedBox(width: 5),
                          _urgentTag(),
                        ],
                      ],
                    ),
                    GapV(0.001),
                    FourteenText(
                      txt: salary,
                      clr: AppColor.greyColor,
                      line: 1,
                      flow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              InkWell(
                onTap: onBookmarkTap,
                child:child?? const Icon(Icons.bookmark_border_outlined),
              ),
            ],
          ),

          GapV(0.006),
          _iconText(
            category == 'Home Cook Job' || category == 'Daily Pay Job'
                ? AppImages.dinnerPlate
                : AppImages.hotelIcon,
            company,
          ),
          GapV(0.005),

          /// ✅ Address (multi-line)
          _iconText(AppImages.locAdd, address, multiline: true),

          GapV(0.005),
          _iconText(
            category == 'Home Cook Job' || category == 'Daily Pay Job'
                ? AppImages.guests
                : AppImages.jobIcon,
            experience,
          ),
          GapV(0.005),
          _iconText(
            category == 'Daily Pay Job'
                ? AppImages.lastDate
                : AppImages.accomDation,
            benefits,
          ),

          GapV(0.005),
          Align(
            alignment: Alignment.centerRight,
            child: FourteenText(
              txt: '${postedAgo}',
              line: 1,
              flow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 Helpers

  Widget _logo() {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: CachedNetworkImage(
        imageUrl: jobImg,
        fit: BoxFit.cover,
        placeholder: (context, url) => Skeletonizer(
          enableSwitchAnimation: true,
          enabled: true,
          child: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: Colors.grey.shade200),
            ),
          ),
        ),
        errorWidget: (context, url, error) => Image.asset(AppImages.logo,fit: BoxFit.cover,),
      ),
    );
  }

  Widget _tagBox(String text, {Color bg = Colors.black87}) {
    return Skeleton.leaf(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: bg,
        ),
        child: TwelveText(
          txt: text,
          clr: AppColor.white,
          line: 1,
          flow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _urgentTag() {
    return Skeleton.leaf(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: AppColor.appRedClr,
        ),
        child: TwelveText(
          txt: isUrgent,
          clr: AppColor.white,
          line: 1,
          flow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _iconText(String img, String text, {bool multiline = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(img, height: 30),
        const SizedBox(width: 10),
        Expanded(
          child: FourteenText(
            txt: text,
            weight: FontWeight.w500,
            line: multiline ? null : 1,
            flow: multiline ? null : TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
