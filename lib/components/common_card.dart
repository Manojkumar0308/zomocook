import 'package:flutter/material.dart';

import '../utils/app_color.dart';
import '../utils/space.dart';

class CommonCard extends StatelessWidget {
  const CommonCard({
    super.key,
    required this.bgColor,
    required this.imgWidget,
    required this.textBigWidget,
    required this.textSmallWidget,
    this.radius = 10,
  });

  final Color bgColor;
  final Widget imgWidget;
  final Widget textBigWidget;
  final Widget textSmallWidget;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius!),
        color: bgColor,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: AppColor.white,
            child: imgWidget,
          ),
          GapV(0.01),
          textBigWidget,
          GapV(0.01),
          textSmallWidget,
        ],
      ),
    );
  }
}
