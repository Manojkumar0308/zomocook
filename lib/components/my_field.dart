import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/dimension.dart';

class MyField extends StatefulWidget {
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
  final bool? filled;
  final Color? brColor;
  final Color? fillColor;
  final ValueChanged<String>? onChanged;
  const MyField({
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
    this.prefixIcon, this.filled, this.brColor, this.fillColor,this.onChanged
  });

  @override
  State<MyField> createState() => _MyFieldState();
}

class _MyFieldState extends State<MyField> {
  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border([Color color =  Colors.black]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          getResponsiveFontSize(context, 0.007),
        ),
        borderSide: BorderSide(
          width: 0.9,
          style: BorderStyle.solid,
          color:  widget.brColor ??  color,
        ),
      );
    }

    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    TextStyle style({Color? color}) {
      return TextStyle(
        fontFamily: 'Lato',
        fontWeight: FontWeight.w500,
        fontSize: getResponsiveFontSize(context, 0.0120),letterSpacing: 1.2,
        color: color ?? AppColor.blackColor,
      );
    }

    return TextField(
      controller: widget.controller,
      cursorColor: AppColor.appRedClr,
      readOnly: widget.readOnly ?? false,
      enabled: widget.enabled,
      maxLength: widget.maxLength,
      maxLines: widget.maxLines ?? 1,
      minLines: widget.minLines,
      style: style(),
    onChanged: widget.onChanged,
      textCapitalization: TextCapitalization.sentences,
      inputFormatters: widget.keyboardType == TextInputType.number
          ? [FilteringTextInputFormatter.digitsOnly]
          : [],
      keyboardType: widget.keyboardType,

      decoration: InputDecoration(
        isDense: true,
        counterText: '',
        filled:widget.filled ?? true,
        fillColor:widget.fillColor??  AppColor.fieldBgClr,
        hintStyle: style(color: AppColor.greyColor),
        hintText: widget.hint,
        contentPadding: EdgeInsets.symmetric(
          horizontal: width * 0.020,
          vertical: height * 0.017,
        ),

        enabledBorder: border(),
        focusedBorder: border(AppColor.appBlueClr),
        border: border(),
        disabledBorder: border(),

        suffixIcon: widget.suffixIcon,
        prefixIcon: widget.prefixIcon,
      ),
    );
  }
}
