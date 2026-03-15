import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/add_overtime_transaction/ui/view.dart';
import 'package:payslipguyana/components/attendance_report/controller/attendance_controller.dart';
import 'package:payslipguyana/components/attendance_report/data/repositories/attendance_repository.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class AddOvertimeScreenView extends StatelessWidget {
  AddOvertimeScreenView({required this.date, required this.startTime, Key? key})
    : super(key: key);
  String date;
  String startTime;
  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;
    return GestureDetector(
      onTap: ()=> FocusScope.of(context).requestFocus(FocusNode()),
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
                AppStrings.overtimeTransaction2,
                style: AppTextStyles().textStyle10White,
              ),
            ],
          ),
          actions: [],
          centerTitle: false,
          showBack: false,
          leading: IconButton(
            onPressed: () {
              if (date.isEmpty) {
                context.go("/$routeDashboard/$routeOvertimeTransaction");
              } else {
                Get.put(AttendanceController(AttendanceRepository()));
                Get.find<AttendanceController>().clearData();
      Get.find<AttendanceController>().getTodayDate();
                Get.find<AttendanceController>().getTodayDate();
                context.go("/$routeDashboard/$routeOvertimeTransaction");
              }
            },
            icon: Icon(Icons.arrow_back, size: 20.0, color: Colors.white),
          ),
        ),
        body: AddOvertimeScreen(date: date, startTime: startTime),
      ),
    );
  }
}
