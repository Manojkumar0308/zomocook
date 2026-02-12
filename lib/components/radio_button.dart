import 'package:flutter/material.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/utils/app_color.dart';

class RadioButton extends StatelessWidget {
  final String txt;
  final String clickValue;
  const RadioButton({super.key, required this.txt, required this.clickValue});

  @override
  Widget build(BuildContext context) {
    final bool isSelected = clickValue == txt;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 16,
          width: 16,
          padding: const EdgeInsets.all(2.5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? AppColor.appBlueClr : Colors.grey,
              width: 1,
            ),
          ),
          child: isSelected
              ? Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColor.appBlueClr,
                  ),
                )
              : null,
        ),
        const SizedBox(width: 8),
        FourteenText(txt: txt,weight: isSelected?FontWeight.w600:FontWeight.w500,clr: isSelected?Colors.black:Colors.grey,),
      ],
    );
  }
}
