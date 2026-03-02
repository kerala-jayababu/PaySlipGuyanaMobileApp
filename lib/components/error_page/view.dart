import 'package:flutter/material.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/strings.dart';

class ErrorScreen extends StatelessWidget {
  ErrorScreen({required this.exception,Key? key}) : super(key: key);
  String exception;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(AppStrings.error404,style: AppTextStyles().textStyle20BlackBold),
                const SizedBox(height: 20),
                Text(AppStrings.oopsPage,style: AppTextStyles().textStyle14Black),
              ],
            )));
  }
}
