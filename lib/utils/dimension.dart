import 'package:flutter/material.dart';

double getResponsiveFontSize(BuildContext context, double size) {
  double screenWidth = MediaQuery.of(context).size.width;
  double screenHeight = MediaQuery.of(context).size.height;

  return (screenWidth + screenHeight) * size;
}

double hrScreenPad(BuildContext context) {
  double screenWidth = MediaQuery.of(context).size.width;
  return screenWidth * 0.03;
}
