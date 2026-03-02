import 'package:flutter/material.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';

Widget dummyButton({buttonText,context}){
  return  Container(
  decoration: boxDecoration(color: Colors.grey[400],radius: 15.0),
  alignment: Alignment.center,
  padding: const EdgeInsets.all(12.0),child:
  Text(buttonText ,style: AppTextStyles().textStyle14WhiteBold)
  );
}