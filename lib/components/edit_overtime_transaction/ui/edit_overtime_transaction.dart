import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/edit_overtime_transaction/ui/view.dart';
import 'package:payslipguyana/components/overtime_transaction/data/models/overtime_transaction_model.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class EditOvertimeScreenView extends StatelessWidget {
  EditOvertimeScreenView({required this.overtimeTransactionData, Key? key})
    : super(key: key);
  OvertimeTransactionData overtimeTransactionData;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>        FocusScope.of(context).requestFocus(FocusNode()),
      child: Scaffold(
        backgroundColor: AppColors().bgWhiteColor,
        extendBodyBehindAppBar: true,
        appBar: CommonAppBar.gradient(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                AppStrings.overtimeTransaction,
                style: AppTextStyles().textStyle14WhiteBold,
              ),
              Text(
                AppStrings.overtimeTransaction3,
                style: AppTextStyles().textStyle10White,
              ),
            ],
          ),
          actions: [],
          centerTitle: false,
          showBack: false,
          leading: IconButton(
            onPressed: () {
                context.go("/$routeDashboard/$routeOvertimeTransaction");
            },
            icon: Icon(Icons.arrow_back, size: 20.0, color: Colors.white),
          ),
        ),
        body: EditOvertimeScreen(overtimeTransactionData: overtimeTransactionData),
      ),
    );
  }
}
