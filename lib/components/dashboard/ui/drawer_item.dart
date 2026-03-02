import 'package:flutter/material.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/size_config.dart';

Widget drawerMenuItem({menuImage,menuText,context,onClickMenu}) {
  return GestureDetector(behavior: HitTestBehavior.opaque,
    onTap: onClickMenu,
    child: Padding(padding: const EdgeInsets.all(15.0),child: Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      SizedBox(width:SizeConfig.getDeviceWidth(context) / 15),
      Image.asset(
        menuImage,
        width: 20.0,
        height: 20.0,
      ),
      const SizedBox(width: 15.0),
      Expanded(child: Text(
      menuText,
      style: AppTextStyles().textStyle13Black)),
      Icon(Icons.arrow_forward_ios_rounded, color: Colors.black54, size:15.0),
    ],
  )));
}