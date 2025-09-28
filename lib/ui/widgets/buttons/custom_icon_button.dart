import 'package:flutter/material.dart';
import 'package:free_books/core/theme/app_colors.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({
    super.key,
    this.onPressed,
    required this.label,
    this.icon,
  });
  final void Function()? onPressed;
  final String label;
  final Widget? icon;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: icon,
      label: Text(label, style: TextStyle(fontWeight: FontWeight.w600)),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondaryColor,
        foregroundColor: AppColors.fontWhiteColor,
        minimumSize: const Size(300, 50),
      ),
    );
  }
}
