import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:payslipguyana/config/palette.dart';

class CommonAppBar {
  static PreferredSizeWidget gradient({
    required Widget title,
    List<Widget>? actions,
    Widget? leading,
    bool centerTitle = true,
    bool showBack = true,
  }) {
    return AppBar(
      title: title,
      centerTitle: centerTitle,
      actions: actions,
      leading: leading,
      automaticallyImplyLeading: showBack,
      backgroundColor: Colors.transparent,
      elevation: 0,
      titleSpacing: 0.0,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors().blueColor,
              AppColors().blueColor2,
            ],
          ),
        ),
      ),
    );
  }
}
