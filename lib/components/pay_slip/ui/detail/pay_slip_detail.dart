import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/pay_slip/ui/detail/view.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class PaySlipDetailScreen extends StatelessWidget {
  PaySlipDetailScreen({required this.IdSalaryMonth,required this.IdSalaryName,required this.IdEmployeeSalary,Key? key}) : super(key: key);
  String IdSalaryMonth;
  String IdSalaryName;
  String IdEmployeeSalary;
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
        actions: [  Text(
          IdSalaryName,
          style: AppTextStyles().textStyle14WhiteBold,
        ),SizedBox(width: 15.0)],
        centerTitle: false,
        showBack: false,
        leading:IconButton(onPressed: ()=>context.go("/$routeDashboard/$routePaySlip"),
            icon: Icon(Icons.arrow_back,size: 20.0,color: Colors.white,)
        ),
      ),
      body: PaySlipDetailScreenView(IdSalaryMonth: IdSalaryMonth,IdEmployeeSalary: IdEmployeeSalary),
    );
  }
}

