import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.fontWeight,
    this.fontSize, 
    this.decoration, 
    this.color,
  });

  final String text;
  final FontWeight? fontWeight;
  final double? fontSize;
  final TextDecoration? decoration;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight,
          decoration: decoration,
          color: color,
        ),
    );
  }
}