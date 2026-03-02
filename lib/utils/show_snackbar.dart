import 'package:flutter/material.dart';
import 'package:payslipguyana/config/app_text_styles.dart';

void showSnackBar({
  required BuildContext context,
  required bgColor,
  required String message,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: bgColor,
        duration: const Duration(seconds: 5),
      content: Text(message,style: AppTextStyles().textStyle14WhiteBold),
    ),
  );
}

