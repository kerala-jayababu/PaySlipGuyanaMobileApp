import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:payslipguyana/components/login/ui/view.dart';
import 'package:payslipguyana/config/palette.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors().bgGrayColor,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    return SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
          child: Scaffold(
            backgroundColor: AppColors().bgGrayColor,
            body: LoginView(),
          ),
        )
    );
  }
}
