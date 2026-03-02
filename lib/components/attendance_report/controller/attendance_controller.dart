import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/attendance_report/data/models/attendance_model.dart';
import 'package:payslipguyana/components/attendance_report/data/repositories/attendance_repository.dart';
import 'package:payslipguyana/utils/date_picker.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class AttendanceController extends GetxController {
  final AttendanceRepository attendanceRepository;

  AttendanceController(this.attendanceRepository);

  var isLoading = false.obs;

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  String fromDate = "";
  String toDate = "";
  DateTime? selectedFromDate;
  DateTime? selectedToDate;
  RxList<Data> attendanceList = <Data>[].obs;

  @override
  void onInit() {
    super.onInit();
    //getTodayDate();
  }
  void clearData() {
     fromDateController.text ="";
    toDateController.text ="";
    fromDate = "";
    toDate = "";
    selectedFromDate=null;
    selectedToDate=null;
    attendanceList = <Data>[].obs;
  }

  void getTodayDate() {
    final today = dateOnly(DateTime.now());
    final isFirstDayOfMonth = today.day == 1;

    late DateTime fromInitial;
    late DateTime toInitial;

    if (isFirstDayOfMonth) {
      // 🔥 Special rule: month first day
      fromInitial = today;
      toInitial = today;
    } else {
      // Normal rule
      fromInitial = DateTime(today.year, today.month, 1);
      toInitial = today.subtract(const Duration(days: 1));
    }

    // Selected dates
    selectedFromDate = fromInitial;
    selectedToDate = toInitial;

    // UI format (MM-dd-yyyy)
    fromDateController.text = formatDateToString(fromInitial);
    toDateController.text = formatDateToString(toInitial);

    // API format (yyyy-MM-dd)
    fromDate = DateFormat('yyyy-MM-dd').format(fromInitial);
    toDate = DateFormat('yyyy-MM-dd').format(toInitial);

    // Fetch data
    fetchAttendance();
  }


  void fetchAttendance() async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isLoading(true);

      final result = await attendanceRepository.fetchAttendanceData(
        fromDate,
        toDate,
        userID,
      );

      if (result.isSuccess && result.data != null) {
        attendanceList.value = result.data!.data ?? [];
      } else {
        attendanceList.clear();
       /* showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );*/
      }
    } catch (e) {
      /*showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );*/
    } finally {
      isLoading(false);
    }
  }
  DateTime dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  Future<void> pickFromDate(BuildContext context) async {
    final today = dateOnly(DateTime.now());
    final isFirstDayOfMonth = today.day == 1;

    late DateTime firstDate;
    late DateTime lastDate;
    late DateTime initialDate;

    if (isFirstDayOfMonth) {
      // 🔥 SPECIAL CASE
      firstDate = today;
      lastDate = today;
      initialDate = today;
    } else {
      final yesterday = today.subtract(const Duration(days: 1));
      final yearStart = DateTime(today.year, 1, 1);
      final monthStart = DateTime(today.year, today.month, 1);

      firstDate = yearStart;
      lastDate = yesterday;

      initialDate =
      selectedFromDate != null ? dateOnly(selectedFromDate!) : monthStart;

      // 🔒 Clamp initialDate
      if (initialDate.isBefore(firstDate)) initialDate = firstDate;
      if (initialDate.isAfter(lastDate)) initialDate = lastDate;
    }

    final picked = await showDatePickerWithTitle(
      context,
      title:"Select Date From",
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    /*final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );*/

    if (picked != null) {
      final pickedOnly = dateOnly(picked);
      selectedFromDate = pickedOnly;
      fromDate = DateFormat('yyyy-MM-dd').format(pickedOnly);
      fromDateController.text =
      "${pickedOnly.month.toString().padLeft(2, '0')}-"
          "${pickedOnly.day.toString().padLeft(2, '0')}-"
          "${pickedOnly.year}";

      if (selectedFromDate != null && selectedToDate != null) {
        if (selectedToDate!.isBefore(selectedFromDate!)) {
          toDate ="";
          selectedToDate = null;
          toDateController.clear();
        }
      }

      update();
    }
  }
  Future<void> pickToDate(BuildContext context) async {
    if (selectedFromDate == null) {
      showSnackBar(
        context: context,
        message: "Select From Date first",
        bgColor: Colors.red,
      );
      return;
    }

    final today = dateOnly(DateTime.now());
    final isFirstDayOfMonth = today.day == 1;
    final fromDateOnly = dateOnly(selectedFromDate!);

    late DateTime firstDate;
    late DateTime lastDate;
    late DateTime initialDate;

    if (isFirstDayOfMonth && fromDateOnly.isAtSameMomentAs(today)) {
      // 🔥 SPECIAL CASE
      firstDate = today;
      lastDate = today;
      initialDate = today;
    } else {
      final yesterday = today.subtract(const Duration(days: 1));

      firstDate = fromDateOnly;
      lastDate = yesterday;

      // 🔒 SAFETY: never allow lastDate < firstDate
      if (lastDate.isBefore(firstDate)) {
        lastDate = firstDate;
      }

      initialDate = selectedToDate != null ? dateOnly(selectedToDate!) : lastDate;
      if (initialDate.isBefore(firstDate)) initialDate = firstDate;
      if (initialDate.isAfter(lastDate)) initialDate = lastDate;
    }

    final picked = await showDatePickerWithTitle(
      context,
      title: "Select Date To",
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );
  /*  final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );*/

    if (picked != null) {
      final pickedOnly = dateOnly(picked);

      selectedToDate = pickedOnly;
      toDate = DateFormat('yyyy-MM-dd').format(pickedOnly);
      toDateController.text =
      "${pickedOnly.month.toString().padLeft(2, '0')}-"
          "${pickedOnly.day.toString().padLeft(2, '0')}-"
          "${pickedOnly.year}";
    }

    update();
  }


}
