import 'package:flutter/material.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/dimension.dart';

class CommanContainer extends StatelessWidget {
  final Widget boy;
  final Color? bgClr;
  final double? radius;
  const CommanContainer(
      {super.key, required this.boy, this.bgClr, this.radius});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Container(
        width: width,
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.03, vertical: height * 0.015),
        decoration: BoxDecoration(
            color: bgClr ?? AppColor.white,
            boxShadow: [
              BoxShadow(
                  blurRadius: 4,
                  color: AppColor.greyColor.withValues(alpha: 0.2),
                  spreadRadius: 5,
                  offset: Offset(1, 1))
            ],
            borderRadius: BorderRadius.circular(
                getResponsiveFontSize(context, radius ?? 0.01))),
        child: boy);
  }
}
