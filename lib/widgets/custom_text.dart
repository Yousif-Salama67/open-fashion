import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.fontSize = 16,
    this.weight = FontWeight.normal,
    this.color = Colors.white,
    this.letterSpacing = 0,
    this.maxLines = 1,
    this.lineHeight = 1,
    this.textAlign = TextAlign.start,
  });
  final String text;
  final double fontSize;
  final FontWeight weight;
  final Color color;
  final double letterSpacing;
  final int maxLines;
  final double lineHeight;
  final TextAlign textAlign;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: weight,
        color: color,
        fontFamily: "TenorSans",
        letterSpacing: letterSpacing,
        height: lineHeight
      ),
      maxLines: maxLines,
      textAlign: textAlign,
    );
  }
}