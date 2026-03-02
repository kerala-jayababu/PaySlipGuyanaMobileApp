import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/apply_leave/ui/view.dart';
import 'package:payslipguyana/components/attendance_report/controller/attendance_controller.dart';
import 'package:payslipguyana/components/attendance_report/data/repositories/attendance_repository.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class ApplyLeaveScreenView extends StatelessWidget {
  ApplyLeaveScreenView({required this.isFromReport,required this.selectedFromDate,required this.selectedToDate,Key? key}) : super(key: key);
  bool isFromReport;
  String selectedFromDate;
  String selectedToDate;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().bgWhiteColor,
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar.gradient(
        title:  Text(
          AppStrings.applyLeave,
          style: AppTextStyles().textStyle14WhiteBold,
        ),
        actions: [],
        centerTitle: false,
        showBack: false,
        leading: IconButton(
          onPressed: (){
            if(isFromReport){
              Get.put(AttendanceController(AttendanceRepository()));
              Get.find<AttendanceController>().clearData();
Get.find<AttendanceController>().getTodayDate();
              context.go("/$routeDashboard/$routeLeaveReport");
            }else{
              context.go("/$routeDashboard");
            }
          },
          icon: Icon(Icons.arrow_back, size: 20.0, color: Colors.white),
        ),
      ),
      body: ApplyLeaveScreen(isFromReport: isFromReport,selectedFromDate: selectedFromDate,selectedToDate: selectedToDate,),
    );
  }
}
