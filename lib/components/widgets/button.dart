import 'package:flutter/material.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/size_config.dart';

Widget customButton({buttonText,onButtonPress,context}){
  return Container(
            width: SizeConfig.getDeviceWidth(context),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors().blueColor2,
                  AppColors().blueColor,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.transparent),
                shadowColor: MaterialStateProperty.all(Colors.transparent),
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              onPressed: onButtonPress,
              child:  Text(
                  buttonText,
                  style: AppTextStyles().textStyle14WhiteBold,
              ),
            )
  );
}