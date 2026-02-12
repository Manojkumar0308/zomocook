import 'package:flutter/material.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/dimension.dart';

class DropdownType extends StatelessWidget {
  final String? value;

  final void Function(String?) onChanged;
  final List<String> list;
  final String hintText;
  const DropdownType({
    super.key,
    this.value,
    required this.onChanged,
    required this.list,
    required this.hintText,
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

    TextStyle style({Color? color}) {
      return TextStyle(
        fontFamily: 'Lato',
        fontSize: getResponsiveFontSize(context, 0.0132),
        color: color ?? AppColor.blackColor,
        overflow: TextOverflow.ellipsis,
      );
    }

    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return DropdownButtonFormField<String>(
      value: value,
      style: style(),

      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        hintMaxLines: 1,
        fillColor: AppColor.white,
        hintStyle: style(color: AppColor.greyColor),
        border: border(),
        enabledBorder: border(),
        focusedBorder: border(AppColor.appBlueClr),
        disabledBorder: border(),
        isDense: true,

        contentPadding: EdgeInsets.symmetric(
          horizontal: width * 0.025,
          vertical: height * 0.017,
        ),
      ),
      items: list.map((gender) {
        return DropdownMenuItem(
          value: gender,
          child: SixteenText(txt: gender),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
