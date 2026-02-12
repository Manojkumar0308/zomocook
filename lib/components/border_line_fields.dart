import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../utils/app_color.dart';
import '../utils/dimension.dart';
import '../utils/space.dart';
import 'all_txt.dart';

class BorderTextFields extends StatelessWidget {
  const BorderTextFields({
    super.key,
    required this.size,
     this.controller,
    required this.fieldTitle,
     this.hint,
    this.readOnly,
    this.enabled,
    this.maxLength,
    this.inputFormatters,
    this.keyboardType,
    this.suffixIcon,
    this.maxLines,
    this.minLines,
    this.prefixIcon,
    this.suffix,
    this.prefix, this.onTap, this.child,
  });

  final Size size;
  final String fieldTitle;
  final TextEditingController? controller;
  final String? hint;
  final bool? readOnly;
  final bool? enabled;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final int? maxLines;
  final int? minLines;
  final Widget? prefixIcon;
  final Widget? suffix;
  final Widget? prefix;
  final VoidCallback? onTap;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    TextStyle style({Color? color}) {
      return TextStyle(
        fontFamily: 'Lato',
        fontSize: getResponsiveFontSize(context, 0.0115),
        color: color ?? AppColor.blackColor,
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TwelveText(txt: fieldTitle, weight: FontWeight.w600),
        GapV(0.01),


           Container(

            width: size.width,
             // height: maxLines==null? size.height * 0.06:null,
             // constraints: BoxConstraints(
             //   minHeight: size.height * 0.06,
             // ),
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(10),
              border: Border(bottom: BorderSide(color: AppColor.appRedClr)),
            ),
            child:child?? Center(
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: 10.0,vertical: 12),
                child: TextFormField(
                  onTap: onTap,
                  cursorWidth: 1.5,
                  controller: controller,
enableInteractiveSelection: true,
                  cursorColor: AppColor.appRedClr,
                  readOnly: readOnly ?? false,
                  enabled: enabled,
                  maxLength: maxLength,
                  maxLines: maxLines ?? 1,
                  minLines: minLines??1,
                  style: style(),

                  textCapitalization: TextCapitalization.sentences,
                  inputFormatters: keyboardType == TextInputType.number
                      ? [FilteringTextInputFormatter.digitsOnly]
                      : [],
                  keyboardType: keyboardType,
                  decoration: InputDecoration(
                    prefixIconConstraints: const BoxConstraints(
                      minWidth: 0,
                      minHeight: 0,
                    ),
                    suffixIconConstraints:  const BoxConstraints(
                      minWidth: 0,
                      minHeight: 0,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    isDense: true,
                    counterText: '',
                    filled: true,
                    fillColor: AppColor.white,
                    hintStyle: style(color: AppColor.greyColor),
                    hintText: hint,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    // contentPadding:maxLines==null ? EdgeInsets.zero:EdgeInsets.only(left: 5,right: 5,top:12,bottom: 2 ),
                    suffixIcon: suffixIcon,
                    prefixIcon: prefixIcon,
                    suffix: suffix,
                    prefix: prefix,
                  ),
                ),
              ),
            ),
          ),

      ],
    );
  }
}
