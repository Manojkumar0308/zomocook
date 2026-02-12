
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../utils/app_color.dart';
import 'customText.dart';

class AppDialog extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onTap;

  const AppDialog({
    Key? key,
    required this.title,
    required this.message,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(

      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20)),
     child: Padding(
       padding: const EdgeInsets.all(15.0),
       child: Column(
         mainAxisSize: MainAxisSize.min,
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           CustomText(text: title, fontWeight: FontWeight.w600, fontSize: 18,textAlign: TextAlign.center,),
           SizedBox(height: 10,),
           CustomText(text: message, fontWeight: FontWeight.w500, fontSize: 14,textAlign: TextAlign.start,),
           SizedBox(height: 15,),
           Center(
             child: InkWell(
               onTap: onTap,
               splashColor: AppColor.appBlueClr.withOpacity(0.2),
               child: Container(
                 decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(15),
                   color: AppColor.appBlueClr

                 ),


                 child: Padding(
                   padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 20.0),
                   child: Row(
                     mainAxisSize: MainAxisSize.min,
                     children: [
                       CustomText(text: 'Retry', fontSize: 13,textAlign: TextAlign.center,color: AppColor.white,fontWeight: FontWeight.w600,),
                       SizedBox(width: 2,),
                       Icon(Icons.refresh,color: AppColor.white,size: 14,),
                     ],
                   ),
                 ),
               ),
             ),
           )

         ],
       ),
     ),
    );
  }
}

Future showAppDialogs({
  required BuildContext context,
  required String title,
  required String message,
  required VoidCallback onTap,
}) {
  return showDialog(
    context: context,

    builder: (_) => AppDialog(
      title: title,
      message: message, onTap:onTap,

    ),
  );
}
