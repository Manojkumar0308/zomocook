import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/dimension.dart';

void showPopup(BuildContext context, Widget child) {
  showDialog(
    context: context,

    builder: (context) => Dialog(
      backgroundColor: AppColor.white,
      surfaceTintColor: AppColor.white,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(
          getResponsiveFontSize(context, 0.01),
        ),
      ),
      child: child,
    ),
  );

}
Future<void> openImageInBrowser(String url) async {
  final Uri uri = Uri.parse(url);

  if (!await launchUrl(
    uri,
    mode: LaunchMode.externalApplication,
  )) {
    throw 'Could not launch $url';
  }
}



void showAppDialog(BuildContext context, Widget dialog) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => dialog,
  );
}