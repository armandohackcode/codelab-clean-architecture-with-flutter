import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText(
    this.text, {
    super.key,
    this.color,
    this.size,
    this.fontWeight,
  });
  final String text;
  final Color? color;
  final double? size;
  final FontWeight? fontWeight;

  factory CustomText.normalBold(String text, {Color? color}) =>
      CustomText(text, color: color, size: 16, fontWeight: FontWeight.bold);

  factory CustomText.normal(String text, {Color? color}) =>
      CustomText(text, color: color, size: 16);

  factory CustomText.subTitle(String text, {Color? color}) =>
      CustomText(text, color: color, size: 18, fontWeight: FontWeight.bold);

  factory CustomText.title(String text, {Color? color}) =>
      CustomText(text, color: color, size: 22, fontWeight: FontWeight.bold);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(color: color, fontSize: size, fontWeight: fontWeight),
    );
  }
}
