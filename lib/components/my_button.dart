import 'package:flutter/material.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/click_listner.dart';
import 'package:zomocook_user/utils/app_color.dart';

class MyButton extends StatelessWidget {
  final String name;
  final VoidCallback click;
  final Color? bgColor;
  final bool? isEnbleClr;
  const MyButton({
    super.key,
    required this.name,
    required this.click,
    this.bgColor,
    this.isEnbleClr = true,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return clickListner(
      onTap: click,
      borderRadius: 100,
      child: Ink(
        height: height * 0.06,
        // height: 57,
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color:
              bgColor ??
              ((isEnbleClr != null && isEnbleClr == true)
                  ? AppColor.appRedClr
                  : AppColor.appRedClr.withValues(alpha: .5)),
        ),
        child: Center(
          child: FourteenText(
            txt: name,
            align: TextAlign.center,
            weight: FontWeight.w600,
            clr: (isEnbleClr != null && isEnbleClr == true)
                ? AppColor.white
                : AppColor.white.withValues(alpha: .7),
          ),
        ),
      ),
    );
  }
}

class MyButton2 extends StatelessWidget {
  final String name;
  final VoidCallback click;
  final Color? bgColor;
  final bool? isEnbleClr;
  const MyButton2({
    super.key,
    required this.name,
    required this.click,
    this.bgColor,
    this.isEnbleClr = true,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return clickListner(
      onTap: click,
      borderRadius: 100,
      child: Ink(
        height: height * 0.05,
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.03,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color:
              bgColor ??
              ((isEnbleClr != null && isEnbleClr == true)
                  ? AppColor.appRedClr
                  : AppColor.appRedClr.withValues(alpha: .5)),
        ),
        child: Center(
          child: TwelveText(
            txt: name,
            align: TextAlign.center,line: 1,flow:TextOverflow.ellipsis,
            weight: FontWeight.w600,
            clr: (isEnbleClr != null && isEnbleClr == true)
                ? AppColor.white
                : AppColor.white.withValues(alpha: .7),
          ),
        ),
      ),
    );
  }
}
