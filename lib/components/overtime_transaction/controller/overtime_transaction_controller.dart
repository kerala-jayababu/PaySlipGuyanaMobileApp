import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/overtime_transaction/data/models/overtime_transaction_model.dart';
import 'package:payslipguyana/components/overtime_transaction/data/repositories/overtime_transaction_repository.dart';
import 'package:payslipguyana/utils/date_picker.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class OvertimeTransactionController extends GetxController {

  final OvertimeTransactionRepository overtimeTransactionRepository;
  OvertimeTransactionController(this.overtimeTransactionRepository);
  var isLoading = false.obs;

  TextEditingController fromDateController = TextEditingController();
  String fromDate ="";
  DateTime? selectedFromDate;
  RxList<OvertimeTransactionData> overtimeTransactionList = <OvertimeTransactionData>[].obs;
  RxBool isisOvertimeLoading = false.obs;
  RxBool isOvertimeAllowed = false.obs;

  void getTodayDate() {
    final fifteenDaysBefore = DateTime.now().subtract(const Duration(days: 15));

    fromDate = formatDateToString(fifteenDaysBefore);
    selectedFromDate = fifteenDaysBefore;

    //print("fromDate $fromDate");
    fromDateController.text = fromDate;
  }
  clearData(){
     fromDateController.clear();
     fromDate ="";
     selectedFromDate=null;
  }



  void fetchOvertimeTransaction(BuildContext context) async {
    try {
      isLoading(true);

      final result = await overtimeTransactionRepository.fetchOvertimeTransactionData(
        fromDate
      );

      if (result.isSuccess && result.data != null) {
        overtimeTransactionList.value = result.data!.data ?? [];
      } else {
        overtimeTransactionList.clear();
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
  Future<bool> checkOvertimeAllowed(BuildContext context) async {
    try {
      isisOvertimeLoading(true);

      final result =
      await overtimeTransactionRepository.checkOvertimeAllowed();

      if (result.isSuccess && result.data != null) {
        isOvertimeAllowed.value = result.data!.isOvertimeAllowed;
        return isOvertimeAllowed.value; // 👈 return result
      } else {
        isOvertimeAllowed.value = false;
        showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );
        return false;
      }
    } catch (e) {
      isOvertimeAllowed.value = false;
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );
      return false;
    } finally {
      isisOvertimeLoading(false);
    }
  }
  Future<void> pickFromDate(BuildContext context) async {
    final today = DateTime.now();

    // 15 days before today
    final fifteenDaysBefore = today.subtract(const Duration(days: 15));

    final firstDay = DateTime(2025, 01, 01);

    final picked = await showDatePickerWithTitle(
      context,
      title: "Select Date From",
      initialDate: selectedFromDate==null?fifteenDaysBefore:selectedFromDate!,
      //initialDate: selectedFromDate ?? fifteenDaysBefore,
      firstDate: firstDay,
      lastDate: today,
    );

    if (picked != null) {
      selectedFromDate = picked;

      fromDateController.text =
      "${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}";

      fromDate =
      "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
    }
  }
}
