import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/clock_in_out/data/models/bank_model.dart';
import 'package:payslipguyana/components/clock_in_out/data/repositories/clockin_out_repository.dart';
import 'package:payslipguyana/utils/date_picker.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class ClockInOutController extends GetxController {

  final ClockInOutRepository clockInOutRepository;
  ClockInOutController(this.clockInOutRepository);
  var isLoading = false.obs;

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  String fromDate ="";
  String toDate ="";
  DateTime? selectedFromDate;
  DateTime? selectedToDate;
  RxList<ClockInOutData> checkList = <ClockInOutData>[].obs;

  @override
  void onInit() {
    super.onInit();
    //getTodayDate();
  }
  clearData() {
    isLoading = false.obs;
     fromDateController.text = "";
    toDateController.text = "";
     fromDate ="";
     toDate ="";
    selectedFromDate!=null;
    selectedToDate!=null;
    checkList = <ClockInOutData>[].obs;
  }
  getTodayDate() {
    String date =  formatDateToString(DateTime.now());
    String date2 = formatDateToString(DateTime.now());
    fromDate = date;
    toDate = date2;
    selectedFromDate=DateTime.now();
    selectedToDate=DateTime.now();
    fromDateController.text=date;
    toDateController.text=date2;
  }


  void fetchCheckInCheckOut(BuildContext context) async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isLoading(true);

      final result = await clockInOutRepository.fetchClockInOutData(
        fromDate,
        toDate,
        userID,
      );

      if (result.isSuccess && result.data != null) {
        final list = result.data!.data ?? [];

        list.sort((a, b) {
          final dateA = DateTime.parse(a.clockDate!);
          final dateB = DateTime.parse(b.clockDate!);
          return dateB.compareTo(dateA);
        });

        checkList.value = list;
      } else {
        checkList.clear();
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
  Future<void> pickFromDate(BuildContext context) async {
    final today = DateTime.now();
    final yesterday = DateTime(today.year, today.month, today.day);
    final picked = await showDatePickerWithTitle(
      context,
      title: "Select Date From",
        initialDate: selectedFromDate==null?today:selectedFromDate!,
        firstDate: DateTime(2026,01,01),
        lastDate:yesterday
    );

   /* final picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDate==null?today:selectedFromDate,
      firstDate: DateTime(2026,01,01),
      lastDate:yesterday
    );*/

    if (picked != null) {
      selectedFromDate = picked;
      fromDateController.text = "${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}-${picked.year}";
      fromDate = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";

      if (selectedFromDate != null && selectedToDate != null) {
        if (selectedToDate!.isBefore(selectedFromDate!)) {
          toDate ="";
          selectedToDate = null;
          toDateController.clear();
        }
      }
    }
  }

  Future<void> pickToDate(BuildContext context) async {
    if (selectedFromDate == null) {
      // Optional UX safeguard
      showSnackBar(
          context: context,
          message:"Select From Date\nPlease select From Date first",
          bgColor: Colors.red);
      return;
    }

    final today = DateTime.now();
    //final yesterday = DateTime(today.year, today.month, today.day);

    final picked = await showDatePickerWithTitle(
      context,
      title: "Select Date To",
      initialDate: selectedFromDate!, // 👈 From Date
      firstDate: selectedFromDate!,   // 👈 From Date
      lastDate: today,
    );

   /* final picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDate!, // 👈 From Date
      firstDate: selectedFromDate!,   // 👈 From Date
      lastDate: today,
    );*/

    if (picked != null) {
      selectedToDate = picked;

      toDateController.text =
      "${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}-${picked.year}";

      toDate =
      "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
    }
  }

  DateTime combineDateAndTime(String date, String time) {
    final datePart = DateFormat('yyyy-MM-dd').parse(date);
    final timePart = DateFormat('hh:mm a').parse(time);

    return DateTime(
      datePart.year,
      datePart.month,
      datePart.day,
      timePart.hour,
      timePart.minute,
    );
  }
  Duration calculateDuration(
      String fromDate,
      String fromTime,
      String toDate,
      String toTime,
      ) {
    final start = combineDateAndTime(fromDate, fromTime);
    final end = combineDateAndTime(toDate, toTime);

    return end.difference(start);
  }

}
