import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/salary_detail/ui/view.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class SalaryDetailScreenView extends StatelessWidget {
  SalaryDetailScreenView({Key? key}) : super(key: key);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors().bgGrayColor,
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar.gradient(
        title: Text(
              AppStrings.paySlip,
              style: AppTextStyles().textStyle14WhiteBold,
            ),

        actions: [],
        centerTitle: false,
        showBack: false,
        leading:IconButton(onPressed: ()=>context.go("/$routeDashboard/$routePaySlip"),
            icon: Icon(Icons.arrow_back,size: 20.0,color: Colors.white,)
        ),
      ),
      body: SalaryDetailScreen(),
    );
  }
}

