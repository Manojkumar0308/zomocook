import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/dimension.dart';

class OtpTextField extends StatelessWidget {
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final Function(String)? onCompleted;

  const OtpTextField({
    super.key,
    this.controller,
    this.onChanged,
    this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final pixel = MediaQuery.of(context).size;

    final underlinePinTheme = PinTheme(
      height: pixel.height * 0.075,
      width: pixel.width * 0.170,
      textStyle: TextStyle(
        fontSize: getResponsiveFontSize(context, .0145),
        fontWeight: FontWeight.w700,
      ),
      decoration: BoxDecoration(
        color: AppColor.fieldBgClr,
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
    );

    return Pinput(
      controller: controller,
      onChanged: onChanged,
      onCompleted: onCompleted,
      autofocus: true,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      length: 4,

      cursor: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Container(width: 2, height: 20, color: AppColor.appRedClr)],
      ),
      pinAnimationType: PinAnimationType.scale,
      focusedPinTheme: underlinePinTheme.copyWith(
        decoration: underlinePinTheme.decoration?.copyWith(
          border: Border(
            bottom: BorderSide(
              color: AppColor.appBlueClr, // Color when focused
              width: 1.0,
            ),
          ),
        ),
      ),
      submittedPinTheme: underlinePinTheme.copyWith(
        decoration: underlinePinTheme.decoration?.copyWith(
          border: Border(
            bottom: BorderSide(
              color: AppColor.appBlueClr, // Color when focused
              width: 1.0,
            ),
          ),
        ),
      ),
      defaultPinTheme: underlinePinTheme,
    );
  }
}
