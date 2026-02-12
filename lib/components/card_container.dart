import 'package:flutter/material.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/dimension.dart';

class CardContainer extends StatelessWidget {
  final Widget child;
  const CardContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(getResponsiveFontSize(context, 0.01)),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            color: AppColor.fieldBgClr,
            offset: Offset(0, 0),
            spreadRadius: 2,
          ),
        ],
      ),
      child: child,
    );
  }
}
