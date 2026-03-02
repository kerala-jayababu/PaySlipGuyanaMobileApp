import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/leave_passage/data/models/leave_passage_model.dart';
import 'package:payslipguyana/components/leave_passage/data/repositories/leave_passage_repository.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class LeavePassageController extends GetxController {

  final LeavePassageRepository leavePassageRepository;
  LeavePassageController(this.leavePassageRepository);

  var isPassageLoading = false.obs;

  RxList<LeavePassageData> passageList = <LeavePassageData>[].obs;

  void fetchPassageList(BuildContext context) async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isPassageLoading (true);

      final result = await leavePassageRepository.fetchLeavePassageData(
        userID
      );

      if (result.isSuccess && result.data != null) {
        passageList.value = result.data!.data ?? [];
      } else {
        passageList.clear();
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
      isPassageLoading (false);
    }
  }
}