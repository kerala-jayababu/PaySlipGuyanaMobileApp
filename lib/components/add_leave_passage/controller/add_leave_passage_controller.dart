import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/leave_passage/controller/leave_passage_controller.dart';
import 'package:payslipguyana/components/leave_passage/data/models/salary_month_model.dart';
import 'package:payslipguyana/components/leave_passage/data/models/work_month_model.dart';
import 'package:payslipguyana/components/leave_passage/data/repositories/leave_passage_repository.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class AddLeavePassageController extends GetxController {
  final LeavePassageRepository leavePassageRepository;

  AddLeavePassageController(this.leavePassageRepository);

  TextEditingController remarkController = TextEditingController();
  RxString idFinancialYear = "".obs;
  RxString idSalaryMonth = "".obs;
  RxString salaryMonthText = "".obs;
  var isMonthsLoading = false.obs;
  var isLoading = false.obs;
  var isCurrentMonthLoading = false.obs;

  RxList<WorkYearMonthsData> workYearMonthsList = <WorkYearMonthsData>[].obs;

  RxString userName = "".obs;
  RxString userRole = "".obs;
  RxString userImage = "".obs;

  clearData() async {
    remarkController.clear();
    idFinancialYear.value = "";
    idSalaryMonth.value = "";
    salaryMonthText.value = "";
    isMonthsLoading.value = false;
    isLoading.value = false;
    isCurrentMonthLoading.value = false;
  }

  Future<void> loadUserProfile() async {
    userName.value = await SharedPrefManager.shared.getUserName();
    userRole.value = await SharedPrefManager.shared.getUserRole();
    userImage.value = await SharedPrefManager.shared.getUserImage();
  }

  RxList<SalaryMonthsModel> salaryMonthsList = <SalaryMonthsModel>[].obs;

  void fetchSalaryMonthList(BuildContext context) async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isMonthsLoading(true);

      final result = await leavePassageRepository.fetchSalaryMonthData(userID);

      if (result.isSuccess && result.data != null) {
        salaryMonthsList.value = result.data!;
        filterAndSortSalaryMonths();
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

  void setDefaultCurrentYearFirstMonth() {
    final currentYear = DateTime.now().year;
    try {
      final firstMonthOfYear = workYearMonthsList.firstWhere((item) {
        final parsedDate = DateFormat("MMMM yyyy").parse(item.monthName!);

        return parsedDate.year == currentYear;
      });
      idSalaryMonth.value = firstMonthOfYear.idSalaryMonth!.toString();
      salaryMonthText.value = firstMonthOfYear.monthName!;
      idFinancialYear.value=firstMonthOfYear.idWorkYEar!.toString();
    } catch (e) {
      idSalaryMonth.value = "";
      salaryMonthText.value = "";
      idFinancialYear.value="";
    }
  }

  void setDefaultCurrentMonth() {
    final now = DateTime.now();

    try {
      final currentMonthData = workYearMonthsList.firstWhere((item) {
        final parsedDate = DateFormat("MMMM yyyy").parse(item.monthName!);

        return parsedDate.year == now.year && parsedDate.month == now.month;
      });

      idSalaryMonth.value = currentMonthData.idSalaryMonth!.toString();
      salaryMonthText.value = currentMonthData.monthName!;
      idFinancialYear.value=currentMonthData.idWorkYEar!.toString();
    } catch (e) {
      idSalaryMonth.value = "";
      salaryMonthText.value = "";
      idFinancialYear.value== "";
    }
  }

  void fetchCurrentWorkYearMonthsList(BuildContext context) async {
    try {
      isCurrentMonthLoading(true);
      final result = await leavePassageRepository
          .fetchCurrentWorkYearMonthsData();

      if (result.isSuccess && result.data != null) {
        workYearMonthsList.value = result.data!.data ?? [];
        setDefaultCurrentMonth();
      } else {
        workYearMonthsList.clear();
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
      isCurrentMonthLoading(false);
    }
  }

  void filterAndSortSalaryMonths() {
    final currentYear = DateTime.now().year;

    final filtered = salaryMonthsList.where((e) {
      if (e.salaryMonthText == null) return false;

      final year = int.tryParse(e.salaryMonthText!.split(',').last.trim());

      return year == currentYear;
    }).toList();

    // Sort latest first
    filtered.sort(
      (a, b) => DateTime.parse(
        b.salaryMonthDate!,
      ).compareTo(DateTime.parse(a.salaryMonthDate!)),
    );

    salaryMonthsList.value = filtered;

    /* /// 🔥 CRITICAL FIX
    final exists = filtered.any((e) => e.idSalaryMonth.toString() == idSalaryMonth.value);

    if (!exists) {
      idSalaryMonth.value = "";
      salaryMonthText.value ="";
      idFinancialYear.value ="";
    }else{

      splitMonthYear(idSalaryMonth.value);
    }*/
  }

  void splitMonthYear(String? text,String financialYearID) {
    if (text == null || !text.contains(',')) {
      salaryMonthText.value = '';
      idFinancialYear.value = '';
    }
    final parts = text!.split(',');
    //print("text $text");
    salaryMonthText.value = parts[0].trim();
    idFinancialYear.value = financialYearID;
  }

  void saveLeavePassage(BuildContext context) async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isLoading(true);
      await leavePassageRepository
          .saveLeavePassageAPI(
            userID,
            remarkController.text.trim(),
            salaryMonthText.value,
            idSalaryMonth.value,
            idFinancialYear.value,
          )
          .then((result) async {
            if (result.isSuccess && result.data != null) {
              showSnackBar(
                bgColor: Colors.green,
                message: result.msg,
                context: context,
              );
              Get.put(LeavePassageController(LeavePassageRepository()));
              Get.find<LeavePassageController>().fetchPassageList(context);
              context.go("/$routeDashboard/$routeLeavePassage");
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
