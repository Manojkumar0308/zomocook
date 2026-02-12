import 'package:flutter/material.dart';
import 'package:zomocook_user/utils/app_color.dart';

Widget clickListner({
  required Widget child,
  required VoidCallback onTap,
  Color? splashColor,
  required double borderRadius,
}) {
  return Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(borderRadius),
      splashColor: (splashColor ?? AppColor.white).withValues(
        alpha: splashColor != null ? 0.08 : 0.5,
      ),
      child: child,
    ),
  );
}
