import 'package:flutter/material.dart';
import 'package:free_books/core/theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, this.onPressed, required this.label});
  final void Function()? onPressed;
  final String label;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.fontWhiteColor,
        minimumSize: const Size(300, 50),
      ),
      child: Text(label, style: TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
