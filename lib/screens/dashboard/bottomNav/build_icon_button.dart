import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:zomocook_user/utils/space.dart';

import '../../../components/all_txt.dart';
import '../../../utils/app_color.dart';
import 'icon_clipper.dart';

class BuildIconButton extends StatelessWidget {
  final VoidCallback onPressed;
  final AnimationController controller;
  // final String selectedIcon;
  final String unslectedIcon;
  final int seletedIndex;
  final int index;
  final String text;
  final Color color;
  final double height;
  final double width;
  final Color inactiveColor;
  final Color barColor;
  final double bottomPadding;
  // final double barHeight;



  const BuildIconButton({
    required this.onPressed,
    required this.controller,

    required this.unslectedIcon,
    required this.index,
    required this.seletedIndex,
    required this.color,
    required this.width,
    // required this.height,
    required this.inactiveColor,
    required this.barColor,
    required this.bottomPadding,
    // required this.barHeight,
    super.key,
    required this.text,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQueryData = MediaQuery.of(context);
    final double deviceWidth = mediaQueryData.size.width;
    final double maxElementWidth = deviceWidth / 4;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        // height: barHeight,
        color: barColor,
        padding: EdgeInsets.only(bottom: bottomPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,


          children: [
            GapV(0.0142),
            SvgPicture.asset(unslectedIcon, height: height, width: width),
            GapV(0.004),
            TwelveText(txt: text, clr: AppColor.white),
          ],
        ),
      ),
    );
  }
}
