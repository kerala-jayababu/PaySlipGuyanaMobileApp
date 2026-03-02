import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/leave_report/data/models/leave_employee_model.dart';
import 'package:payslipguyana/components/leave_report/data/models/leave_report_model.dart';
import 'package:payslipguyana/components/leave_report/data/repositories/leave_report_repository.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class SalaryDetailController extends GetxController {

  RxBool isLoading = false.obs;
  RxList<LeaveApplicationsEmployeeModel> leaveEmployeeList = <LeaveApplicationsEmployeeModel>[].obs;

  RxString userName = "".obs;
  RxString userRole = "".obs;
  RxString userImage = "".obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    userName.value = await SharedPrefManager.shared.getUserName();
    userRole.value = await SharedPrefManager.shared.getUserRole();
    userImage.value = await SharedPrefManager.shared.getUserImage();
  }
}
