import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final double letterSpacing;
  final double wordSpacing;
  final double lineHeight;
  final TextAlign textAlign;
  final TextStyle? customStyle;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDecoration? decoration;
  final FontStyle? fontStyle;

  const CustomText({
    required this.text,
    this.fontSize = 16.0,
    this.fontWeight = FontWeight.normal,
    this.color = Colors.black,
    this.letterSpacing = 0.0,
    this.wordSpacing = 0.0,
    this.lineHeight = 1.2,
    this.textAlign = TextAlign.left,
    this.customStyle,
    this.maxLines,
    this.overflow,
    this.decoration,
    this.fontStyle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      overflow: overflow,
      textAlign: textAlign,
      style:
      customStyle ??
          GoogleFonts.lato(
            textStyle: TextStyle(
              fontStyle: fontStyle,
              fontSize: fontSize,
              fontWeight: fontWeight,
              color: color,
              decoration: decoration,
              letterSpacing: letterSpacing,
              wordSpacing: wordSpacing,
              height: lineHeight,
            ),
          ),
    );
  }
}
