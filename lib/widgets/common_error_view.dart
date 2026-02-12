import 'package:flutter/material.dart';
import '../utils/app_color.dart';
import 'customText.dart';

class CommonErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const CommonErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/err_image.png', height: 150, width: 150),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              CustomText(
                text: "Error",
                fontWeight: FontWeight.w600,
                fontSize: 22,
                textAlign: TextAlign.center,
                color: Colors.red,
              ),
              SizedBox(width: 5),
              Icon(Icons.warning, color: Colors.red, size: 24),
            ],
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomText(
              text: message,
              fontWeight: FontWeight.w500,
              fontSize: 14,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 15),
          InkWell(
            onTap: onRetry,
            splashColor: AppColor.appBlueClr.withOpacity(0.2),
            borderRadius: BorderRadius.circular(15),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: AppColor.appBlueClr,
              ),
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomText(
                    text: 'Retry',
                    fontSize: 13,
                    textAlign: TextAlign.center,
                    color: AppColor.white,
                    fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(width: 4),
                  Icon(Icons.refresh, color: AppColor.white, size: 14),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
