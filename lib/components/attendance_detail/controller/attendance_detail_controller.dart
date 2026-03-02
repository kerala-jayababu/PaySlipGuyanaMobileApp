import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/attendance_detail/data/models/attendance_model.dart';
import 'package:payslipguyana/components/attendance_detail/data/repositories/attendance_repository.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class AttendanceDetailController extends GetxController {
  final AttendanceDetailRepository attendanceDetailRepository;

  AttendanceDetailController(this.attendanceDetailRepository);

  var isLoading = false.obs;
  RxList<AttendanceDetailData> attendanceDetails = <AttendanceDetailData>[].obs;

  Future<void> fetchAttendanceReportDetail(   String date,
      BuildContext context) async {
    try {
    isLoading(true);
    final result = await attendanceDetailRepository.fetchAttendanceDetailData(date);

    if (result.isSuccess && result.data != null) {
      attendanceDetails.value = result.data!;
    } else {
      attendanceDetails.clear();
      showSnackBar(
        bgColor: Colors.red,
        message: result.error,
        context: context,
      );
    }
    } catch (e) {
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );
    } finally {
      isLoading(false);
    }
  }
}
