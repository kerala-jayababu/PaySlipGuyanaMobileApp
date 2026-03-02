import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/attendance_report/controller/attendance_controller.dart';
import 'package:payslipguyana/components/attendance_report/data/repositories/attendance_repository.dart';
import 'package:payslipguyana/components/leave_report/data/models/leave_employee_model.dart';
import 'package:payslipguyana/components/update_leave/ui/view.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class UpdateLeaveScreenView extends StatelessWidget {
  UpdateLeaveScreenView({
    required this.leaveApplicationsModel,
    Key? key,
  }) : super(key: key);
  LeaveApplicationsEmployeeModel leaveApplicationsModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().bgWhiteColor,
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar.gradient(
        title: Text(
          AppStrings.editLeave,
          style: AppTextStyles().textStyle14WhiteBold,
        ),
        actions: [],
        centerTitle: false,
        showBack: false,
        leading: IconButton(
          onPressed: () {
            Get.put(AttendanceController(AttendanceRepository()));
            Get.find<AttendanceController>().clearData();
            Get.find<AttendanceController>().getTodayDate();
            context.go("/$routeDashboard/$routeLeaveReport");
          },
          icon: Icon(Icons.arrow_back, size: 20.0, color: Colors.white),
        ),
      ),
      body: UpdateLeaveScreen(
          leaveApplicationsModel: leaveApplicationsModel
      ),
    );
  }
}
