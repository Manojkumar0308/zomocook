import 'package:flutter/material.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/dimension.dart';

class TenText extends StatelessWidget {
  final String txt;
  final Color? clr;
  final TextAlign? align;
  final TextOverflow? flow;
  final FontWeight? weight;
  final int? line;
  const TenText({
    super.key,
    required this.txt,
    this.clr,
    this.align,
    this.flow,
    this.weight,
    this.line
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      maxLines: line,
      style: TextStyle(
        //  height: 1,
        color: clr ?? AppColor.blackColor,
        fontWeight: weight ?? FontWeight.normal,
        // fontSize: 12,
        fontFamily: (weight == FontWeight.w700)
            ? "LatoBold"
            : "Lato",
        fontSize: getResponsiveFontSize(context, 0.007),
      ),
      textAlign: align ?? TextAlign.start,
      overflow: flow,
    );
  }
}

class TwelveText extends StatelessWidget {
  final String txt;
  final Color? clr;
  final TextAlign? align;
  final TextOverflow? flow;
  final FontWeight? weight;
  final int? line;
  const TwelveText({
    super.key,
    required this.txt,
    this.clr,
    this.align,
    this.flow,
    this.weight,
    this.line
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      maxLines: line,
      style: TextStyle(
        //  height: 1,
        color: clr ?? AppColor.blackColor,
        fontWeight: weight ?? FontWeight.normal,

         fontFamily: (weight == FontWeight.w700)
            ? "LatoBold"
            : "Lato",
        fontSize: getResponsiveFontSize(context, 0.0097),
      ),
      textAlign: align ?? TextAlign.start,
      overflow: flow,
    );
  }
}

class FourteenText extends StatelessWidget {
  final String txt;
  final Color? clr;
  final TextAlign? align;
  final TextOverflow? flow;
  final FontWeight? weight;
  final int? line;
  final TextDecoration? dec;
  const FourteenText({
    super.key,
    required this.txt,
    this.clr,
    this.align,
    this.flow,
    this.weight,
    this.dec,
    this.line,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      maxLines: line,
      style: TextStyle(

        //  height: 1,
        // fontFamily: 'LatoBold',
        decoration: dec ?? TextDecoration.none,
        decorationColor: AppColor.greyColor,
        color: clr ?? AppColor.blackColor,
        fontWeight: weight ?? FontWeight.normal,
        fontFamily: (weight == FontWeight.w700)
            ? "LatoBold"
            : "Lato",
        // fontSize: 14,
        fontSize: getResponsiveFontSize(context, 0.0115),
      ),
      textAlign: align ?? TextAlign.start,
      overflow: flow,
    );
  }
}

class SixteenText extends StatelessWidget {
  final String txt;
  final Color? clr;
  final TextAlign? align;
  final TextOverflow? flow;
  final FontWeight? weight;
  final TextDecoration? dec;
  final int? line;
  const SixteenText({
    super.key,
    required this.txt,
    this.clr,
    this.align,
    this.flow,
    this.weight,
    this.dec,
    this.line,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      maxLines: line,
      style: TextStyle(
        ////  height: 1,
        decoration: dec ?? TextDecoration.none,
        decorationColor: AppColor.greyColor,
        color: clr ?? AppColor.blackColor,
        fontWeight: weight ?? FontWeight.normal,
        // fontSize: 16
         fontFamily: (weight == FontWeight.w700)
            ? "LatoBold"
            : "Lato",
        fontSize: getResponsiveFontSize(context, 0.0132),
      ),
      textAlign: align ?? TextAlign.start,
      overflow: flow,
    );
  }
}

class EighteenText extends StatelessWidget {
  final String txt;
  final Color? clr;
  final TextAlign? align;
  final TextOverflow? flow;
  final FontWeight? weight;
  final TextDecoration? dec;
  const EighteenText({
    super.key,
    required this.txt,
    this.clr,
    this.align,
    this.flow,
    this.weight,
    this.dec,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      style: TextStyle(
        //  height: 1,
        decoration: dec ?? TextDecoration.none,
        color: clr ?? AppColor.blackColor,
        fontWeight: weight ?? FontWeight.normal,
        // fontSize: 18,
         fontFamily: (weight == FontWeight.w700)
            ? "LatoBold"
            : "Lato",
        fontSize: getResponsiveFontSize(context, 0.0145),
      ),
      textAlign: align ?? TextAlign.start,
      overflow: flow,
    );
  }
}

class TwentyText extends StatelessWidget {
  final String txt;
  final Color? clr;
  final TextAlign? align;
  final TextOverflow? flow;
  final FontWeight? weight;
  const TwentyText({
    super.key,
    required this.txt,
    this.clr,
    this.align,
    this.flow,
    this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      style: TextStyle(
        //  height: 1,
        color: clr ?? AppColor.blackColor,
        fontWeight: weight ?? FontWeight.normal,
        // fontSize: 20,
         fontFamily: (weight == FontWeight.w700)
            ? "LatoBold"
            : "Lato",
        fontSize: getResponsiveFontSize(context, 0.0166),
      ),
      textAlign: align ?? TextAlign.start,
      overflow: flow,
    );
  }
}

class TwentyTwoText extends StatelessWidget {
  final String txt;
  final Color? clr;
  final TextAlign? align;
  final TextOverflow? flow;
  final FontWeight? weight;
  const TwentyTwoText({
    super.key,
    required this.txt,
    this.clr,
    this.align,
    this.flow,
    this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      style: TextStyle(
        //  height: 1,
        color: clr ?? AppColor.blackColor,
        fontWeight: weight ?? FontWeight.normal,
        // fontSize: 22,
         fontFamily: (weight == FontWeight.w700)
            ? "LatoBold"
            : "Lato",
        fontSize: getResponsiveFontSize(context, 0.0178),
      ),
      textAlign: align ?? TextAlign.start,
      overflow: flow,
    );
  }
}

class ThirtyText extends StatelessWidget {
  final String txt;
  final Color? clr;
  final TextAlign? align;
  final TextOverflow? flow;
  final FontWeight? weight;
  const ThirtyText({
    super.key,
    required this.txt,
    this.clr,
    this.align,
    this.flow,
    this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      style: TextStyle(
        //  height: 1,
        color: clr ?? AppColor.blackColor,
        fontWeight: weight ?? FontWeight.normal,
        // fontSize: 22,
         fontFamily: (weight == FontWeight.w700)
            ? "LatoBold"
            : "Lato",
        fontSize: getResponsiveFontSize(context, 0.0178),
      ),
      textAlign: align ?? TextAlign.start,
      overflow: flow,
    );
  }
}
