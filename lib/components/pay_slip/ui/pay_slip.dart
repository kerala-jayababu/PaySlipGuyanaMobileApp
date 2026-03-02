import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/pay_slip/ui/view.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class PaySlipScreen extends StatelessWidget {
  PaySlipScreen({Key? key}) : super(key: key);
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors().bgWhiteColor,
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar.gradient(
        title:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              AppStrings.paySlip,
              style: AppTextStyles().textStyle14WhiteBold,
            ),
          ],
        ) ,
        actions: [],
        centerTitle: false,
        showBack: false,
        leading:IconButton(onPressed: ()=>context.go("/$routeDashboard"),
            icon: Icon(Icons.arrow_back,size: 20.0,color: Colors.white,)
        ),
      ),
      body: PaySlipScreenView(),
    );
  }
}

