import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/dimension.dart';

class UnderlineField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool? readOnly;
  final bool? enabled;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final int? maxLines;
  final int? minLines;
  final Widget? prefixIcon;
  const UnderlineField({
    super.key,
    required this.controller,
    required this.hint,
    this.readOnly,
    this.enabled,
    this.maxLength,
    this.inputFormatters,
    this.keyboardType,
    this.suffixIcon,
    this.maxLines,
    this.minLines,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    UnderlineInputBorder border([Color color = Colors.grey]) {
      return UnderlineInputBorder(
        borderRadius: BorderRadius.circular(
          getResponsiveFontSize(context, 0.005),
        ),
        borderSide: BorderSide(
          width: 0.9,
          style: BorderStyle.solid,
          color: color,
        ),
      );
    }

    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    TextStyle style({Color? color}) {
      return TextStyle(
        fontFamily: 'Lato',
        fontSize: getResponsiveFontSize(context, 0.0132),
        color: color ?? AppColor.blackColor,
      );
    }

    return TextField(
      controller: controller,
      cursorColor: AppColor.appRedClr,
      readOnly: readOnly ?? false,
      enabled: enabled,
      maxLength: maxLength,
      maxLines: maxLines ?? 1,
      minLines: minLines,
      style: style(),

      textCapitalization: TextCapitalization.sentences,
      inputFormatters: keyboardType == TextInputType.number
          ? [FilteringTextInputFormatter.digitsOnly]
          : [],
      keyboardType: keyboardType,

      decoration: InputDecoration(
        isDense: true,
        counterText: '',
        filled: true,
        fillColor: AppColor.white,
        hintStyle: style(color: AppColor.greyColor),
        hintText: hint,
        contentPadding: EdgeInsets.symmetric(
          horizontal: width * 0.025,
          vertical: height * 0.017,
        ),

        enabledBorder: border(),
        focusedBorder: border(AppColor.appBlueClr),
        border: border(),
        disabledBorder: border(),

        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
      ),
    );
  }
}
