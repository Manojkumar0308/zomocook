import 'package:flutter/material.dart';
import 'package:zomocook_user/components/all_txt.dart';

import '../utils/app_color.dart';

class AppConfirmDialog extends StatelessWidget {
  final Widget? topWidget; // Icon / Image / SVG / anything
  final String message;
final Widget? reasonWidget;
  final String cancelText;
  final VoidCallback? onCancel;

  /// Ye pura widget aap de sakte ho (BlocBuilder, Loader button, etc.)
  final Widget actionButton;

  const AppConfirmDialog({
    super.key,
    this.topWidget,
    required this.message,
    this.reasonWidget,
    this.cancelText = "Cancel",
    this.onCancel,
    required this.actionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColor.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (topWidget != null) ...[
                topWidget!,
                const SizedBox(height: 10),
              ],
          
              FourteenText(
               txt: message,
                align: TextAlign.center,
          
              ),
              if (reasonWidget != null) ...[
                const SizedBox(height: 10),
                reasonWidget!,
          
              ],
          
              const SizedBox(height: 20),
          
              Row(
                children: [
                  /// Cancel Button (Outlined)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onCancel ??
                              () {
                            Navigator.pop(context);
                          },
                      child: FourteenText(txt: 'Cancel',clr: AppColor.appBlueClr,weight: FontWeight.w600,),
                    ),
                  ),
          
                  const SizedBox(width: 12),
          
                  /// Custom Action Button
                  Expanded(child: actionButton),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
