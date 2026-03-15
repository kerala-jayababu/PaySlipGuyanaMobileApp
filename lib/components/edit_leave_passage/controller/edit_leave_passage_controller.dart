import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/leave_passage/controller/leave_passage_controller.dart';
import 'package:payslipguyana/components/leave_passage/data/models/leave_passage_model.dart';
import 'package:payslipguyana/components/leave_passage/data/models/salary_month_model.dart';
import 'package:payslipguyana/components/leave_passage/data/repositories/leave_passage_repository.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class EditLeavePassageController extends GetxController {

  final LeavePassageRepository leavePassageRepository;
  EditLeavePassageController(this.leavePassageRepository);

  TextEditingController remarkController = TextEditingController();
  RxString idSalaryMonth = "".obs;
  RxString salaryMonthText = "".obs;
  var isMonthsLoading = false.obs;
  var isLoading = false.obs;

  RxList<SalaryMonthsModel> salaryMonthsList = <SalaryMonthsModel>[].obs;
  RxString userName = "".obs;
  RxString userRole = "".obs;
  RxString userImage = "".obs;

  Future<void> loadUserProfile() async {
    userName.value = await SharedPrefManager.shared.getUserName();
    userRole.value = await SharedPrefManager.shared.getUserRole();
    userImage.value = await SharedPrefManager.shared.getUserImage();
  }



  void fetchSalaryMonthList(String idSalaryMonth,String remark,BuildContext context,) async {
    try {
      remarkController.text=remark;
      String userID = await SharedPrefManager.shared.getUserID();
      isMonthsLoading(true);

      final result = await leavePassageRepository.fetchSalaryMonthData(
          userID
      );

      if (result.isSuccess && result.data != null) {
        salaryMonthsList.value = result.data!;
        await filterAndSortSalaryMonths(idSalaryMonth);
      } else {
        salaryMonthsList.clear();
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
      isMonthsLoading(false);
    }
  }
  Future filterAndSortSalaryMonths(salaryMonthID) async {
    //print("salaryMonthID $salaryMonthID");
    final currentYear = DateTime.now().year;

    final filtered = await salaryMonthsList.where((e) {
      if (e.salaryMonthText == null) return false;

      final year = int.tryParse(
        e.salaryMonthText!.split(',').last.trim(),
      );

      return year == currentYear;
    }).toList();
    //print("AAAAAAAAAAAAAAAAAAAAA");
    // Sort latest first
    filtered.sort((a, b) => DateTime.parse(b.salaryMonthDate!).compareTo(DateTime.parse(a.salaryMonthDate!)));
    //print("BBBBBBBBBBBBBBBBBB");
    salaryMonthsList.value = await filtered;
    //print("CCCCCCCCCCCCC");
    idSalaryMonth.value = salaryMonthID;
    //print("DDDDDDDDDDD $salaryMonthID");
    //print("salaryMonthsList Length ${salaryMonthsList.length}");
    // 🔥 FIND SELECTED MODEL

    final selected = salaryMonthsList.firstWhereOrNull((e) => e.idSalaryMonth?.toString() == salaryMonthID);
    if (selected != null) {
      //print("FFFFFFFFFFFF");
      splitMonthYear(selected.salaryMonthText ?? '');
    } else {
      //print("No matching salary month found");
    }
  }
  void splitMonthYear(String? text) {
    //print("@@@#text@@@@ $text");
    if (text == null || !text.contains(',')) {
      salaryMonthText.value = '';
    }
    final parts = text!.split(',');
    //print("text $text");
    salaryMonthText.value = "${parts[0].trim()} ${parts[1].trim()}";
  }


  void updateLeavePassage(String leavePassageID,LeavePassageData leavePassageData, BuildContext context) async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isLoading(true);
      await leavePassageRepository
          .updateLeavePassageAPI(
        leavePassageData: leavePassageData,
        idSalaryMonth: idSalaryMonth.value,leavePassageID:leavePassageID,salaryMonthText:salaryMonthText.value ,idFinancialYear: leavePassageData.idFinancialYear.toString(),
        employeeID: userID,remarks: remarkController.text.trim())
          .then((result) async {
        if (result.isSuccess && result.data != null) {
          showSnackBar(
            bgColor: Colors.green,
            message: result.msg,
            context: context,
          );
          Get.put(LeavePassageController(LeavePassageRepository()));
          Get.find<LeavePassageController>().fetchPassageList(context);
          context.go( "/$routeDashboard/$routeLeavePassage");
        } else {
          showSnackBar(
            bgColor: Colors.red,
            message: result.error,
            context: context,
          );
        }
      });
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