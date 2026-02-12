import 'package:flutter/material.dart';

import '../components/all_txt.dart';
import '../utils/app_color.dart';

class UploadLoadingOverlay extends StatelessWidget {
  const UploadLoadingOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(

      child: Center(
        child: Card(
          color: Colors.white,
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 25,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children:  [
                SizedBox(
                  height: 28,
                  width: 28,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,color: AppColor.appRedClr,
                  ),
                ),
                SizedBox(height: 15),
                TwelveText(
                  txt: 'Uploading...',
                  weight: FontWeight.w500,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}