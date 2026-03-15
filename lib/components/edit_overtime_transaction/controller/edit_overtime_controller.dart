import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/edit_overtime_transaction/data/repositories/edit_overtime_repository.dart';
import 'package:payslipguyana/components/overtime_transaction/data/models/overtime_transaction_model.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/date_picker.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/format_time.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class EditOverTimeController extends GetxController {
  final EditOvertimeRepository editOvertimeRepository;
  EditOverTimeController(this.editOvertimeRepository);

  var isLoading = false.obs;

  TimeOfDay? selectedStartTime;
  TimeOfDay? selectedEndTime;
  DateTime? selectedStartDate;
  DateTime? selectedEndDate;

  RxString selectedStartTimeText = "".obs;
  RxString selectedStartDateText = "".obs;
  RxString selectedEndTimeText = "".obs;
  RxString selectedEndDateText = "".obs;

  RxInt totalMinutes = 0.obs;
  RxString durationText = "0 hr".obs;

  TextEditingController reasonController = TextEditingController();
  RxString reasonText = "".obs;
  Rx<File?> selectedFile = Rx<File?>(null);
  RxString fileName = "".obs;
  RxBool isPicking = false.obs;
  RxBool isSubmitEnabled = false.obs;
  @override
  void onInit() {
    super.onInit();

    reasonController.addListener(() {
      reasonText.value = reasonController.text;
    });

    everAll([
      selectedStartDateText,
      selectedStartTimeText,
      selectedEndDateText,
      selectedEndTimeText,
      reasonText,
      totalMinutes,
    ], (_) => validateForm());
  }
  @override
  void onClose() {
    reasonController.dispose();
    super.onClose();
  }
  void validateForm() {

    isSubmitEnabled.value =
        selectedStartDateText.value.isNotEmpty &&
            selectedStartTimeText.value.isNotEmpty &&
            selectedEndDateText.value.isNotEmpty &&
            selectedEndTimeText.value.isNotEmpty &&
            reasonText.value.trim().toString().isNotEmpty &&
            totalMinutes.value > 0;
  }
  void loadData(OvertimeTransactionData data) {
    selectedStartDate = DateTime.parse(data.startDate!);
    selectedEndDate = DateTime.parse(data.endDate!);

    selectedStartTime = parseTimeOfDay(data.startTime);
    selectedEndTime = parseTimeOfDay(data.endTime!);

    selectedStartDateText.value = formatDate(data.startDate!);
    selectedEndDateText.value = formatDate(data.endDate!);

    selectedStartTimeText.value = formatTimeToAmPm(data.startTime!);
    selectedEndTimeText.value = formatTimeToAmPm(data.endTime!);

    durationText.value = data.durationInHours.toString();

    reasonController.text = data.reasonForOvertime ?? "";
    reasonText.value = data.reasonForOvertime ?? "";

    calculateDurationInMinutes();
  }
  Future<void> pickFile( BuildContext context, {
    FileType fileType = FileType.any,
    List<String>? allowedExtensions,

  }) async {
    try {
      isPicking(true);

      final result = await FilePicker.platform.pickFiles(
        type: fileType,
        allowedExtensions: allowedExtensions,
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        selectedFile.value = File(result.files.single.path!);
        fileName.value = result.files.single.name;
      }
    } catch (e) {
      showSnackBar(
          context: context,
          message:"Error\nFailed to pick file",
          bgColor: Colors.red);
    } finally {
      isPicking(false);
    }
  }

  void clearFile() {
    selectedFile.value = null;
    fileName.value = "";
  }

  DateTime _combine(String date, String time) {

    final datePart = DateFormat('yyyy-MM-dd').parse(date);
    final timePart = DateFormat('hh:mm a').parse(time.toUpperCase());
    return DateTime(
      datePart.year,
      datePart.month,
      datePart.day,
      timePart.hour,
      timePart.minute,
    );
  }


  /// Calculate duration
  void calculateDuration() {
    try {
      if (selectedStartDateText.value.isEmpty ||
          selectedStartTimeText.value.isEmpty ||
          selectedEndDateText.value.isEmpty ||
          selectedEndTimeText.value.isEmpty) {
        durationText.value = "0h 0m";
        return;
      }
        final start = _combine("${selectedStartDate!.year}-${selectedStartDate!.month}-${selectedStartDate!.day}",
            selectedStartTimeText.value);
        var end = _combine(
            "${selectedEndDate!.year}-${selectedEndDate!.month}-${selectedEndDate!.day}",
            selectedEndTimeText.value);
        if (end.isBefore(start)) {
          end = end.add(const Duration(days: 1));
        }
        final diff = end.difference(start);
        final hours = diff.inHours;
        final minutes = diff.inMinutes % 60;
        durationText.value = "${hours}h ${minutes}m";

    } catch (e) {
      durationText.value = "Invalid time";
    }
  }
  void calculateDurationInMinutes() {
    try {
      if (selectedStartDateText.value.isEmpty ||
          selectedStartTimeText.value.isEmpty ||
          selectedEndDateText.value.isEmpty ||
          selectedEndTimeText.value.isEmpty) {
        totalMinutes.value = 0;
        //return 0;
      }
        final start = _combine(
            "${selectedStartDate!.year}-${selectedStartDate!.month}-${selectedStartDate!.day}",
            selectedStartTimeText.value);
        var end = _combine(
            "${selectedEndDate!.year}-${selectedEndDate!.month}-${selectedEndDate!.day}",
            selectedEndTimeText.value);
        // Handle overnight shift
        if (end.isBefore(start)) {
          end = end.add(const Duration(days: 1));
        }
        final diff = end.difference(start);
        totalMinutes.value = diff.inMinutes;

      calculateDuration();
    } catch (e) {
     // print("@@@@@@@@@###2222222222#####");
      totalMinutes.value = 0;
      //return 0;
    }
    //print("selectedStartDateText ${selectedStartDateText.value}");
    //print("selectedEndDateText ${selectedEndDateText.value}");
    //print("selectedStartTimeText ${selectedStartTimeText.value}");
    //print("selectedEndTimeText ${selectedEndTimeText.value}");
    //print("totalMinutes ${totalMinutes}");
  }

  Future<void> pickTime(bool isFrom,BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isFrom?selectedStartTime ?? TimeOfDay.now():selectedEndTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            alwaysUse24HourFormat: false, // 12-hour
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      if(isFrom){
        selectedStartTime = picked;
      }else{
        if (selectedStartTime != null) {

          //print("selectedEntryTime: ${selectedStartTime!.hour}");

          int entryMinutes =
              selectedStartTime!.hour * 60 + selectedStartTime!.minute;

          int exitMinutes =
              picked.hour * 60 + picked.minute;

          //print("Entry Minutes: $entryMinutes");
          //print("Exit Minutes: $exitMinutes");

          if ((exitMinutes <= entryMinutes) && (selectedStartDate==selectedEndDate)) {
            showSnackBar(
              bgColor: Colors.red,
              message: "End Time cannot be earlier than Start Time",
              context: context,
            );
            return;
          }
          selectedEndTime = picked;
        }
      }
      // 👇 FORCE AM/PM using DateFormat
      final now = DateTime.now();
      final dateTime = DateTime(
        now.year,
        now.month,
        now.day,
        picked.hour,
        picked.minute,
      );
      if(isFrom){
        selectedStartTimeText.value = DateFormat('hh:mm a').format(dateTime);
      }else{
        selectedEndTimeText.value = DateFormat('hh:mm a').format(dateTime);
      }
      calculateDurationInMinutes();
    }
  }


  Future<void> pickDate(bool isFrom,BuildContext context) async {
    if(isFrom==false && selectedStartDate == null) {
      // Optional UX safeguard
      showSnackBar(
        context: context,
        message:
        "Select From Date\nPlease select From Date first",
        bgColor: Colors.red,
      );
      return;
    }

    final today = DateTime.now();
    final yesterday = DateTime(today.year, today.month, today.day);
    final picked = await showDatePickerWithTitle(
      context,
      title: isFrom?"Select Date From":"Select Date To",
      initialDate: selectedStartDate!,//isFrom?yesterday:selectedStartDate!, // 👈 From Date
      firstDate: isFrom?DateTime(2026, 01, 01):selectedStartDate!, // 👈 From Date
      lastDate: yesterday,
    );

    /*final picked = await showDatePicker(
      context: context,
      initialDate: isFrom==false?selectedStartDate:yesterday, // 👈 From Date
      firstDate: isFrom==false?selectedStartDate!:DateTime(2026, 01, 01), // 👈 From Date
      lastDate: yesterday,
    );*/

    if (picked != null) {
      if(isFrom){
        selectedStartDate = picked;
        selectedStartDateText.value = "${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}-${picked.year}";
      }else{
        if(selectedStartTime!=null &&  selectedEndTime!=null){
          int entryMinutes =
              selectedStartTime!.hour * 60 + selectedStartTime!.minute;

          int exitMinutes =
              selectedEndTime!.hour * 60 + selectedEndTime!.minute;

          if ((exitMinutes <= entryMinutes) && (selectedStartDate==picked)) {
            showSnackBar(
              bgColor: Colors.red,
              message: "End Time cannot be earlier than Start Time",
              context: context,
            );
            return;
          }
        }
        selectedEndDate = picked;
        selectedEndDateText.value = "${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}-${picked.year}";
      }
      calculateDurationInMinutes();
    }
  }

  Future<void> submitOvertimeTransaction(int IdOvertimeTransaction,BuildContext context) async {
    try {
      isLoading(true);
      String userID = await SharedPrefManager.shared.getUserID();
      final result = selectedFile.value != null ? await editOvertimeRepository
          .editOvertimeTransactionAPI(
        IdOvertimeTransaction: IdOvertimeTransaction,
        startDate: "${selectedStartDate!.year}-${selectedStartDate!.month}-${selectedStartDate!.day}",
        startTime: "${selectedStartTime!.hour}:${selectedStartTime!.minute}",
        endDate: "${selectedEndDate!.year}-${selectedEndDate!.month}-${selectedEndDate!.day}",
        endTime: "${selectedEndTime!.hour}:${selectedEndTime!.minute}",
        durationInHours: minutesToHours(totalMinutes.value),
        reasonForOvertime: reasonText.value.trim(),
        employeeId: userID,
        file: selectedFile.value!,
      ) : await editOvertimeRepository.editOvertimeTransactionAPI(
        IdOvertimeTransaction: IdOvertimeTransaction,
        file: null,
        startDate: "${selectedStartDate!.year}-${selectedStartDate!
            .month}-${selectedStartDate!.day}",
        startTime: "${selectedStartTime!.hour}:${selectedStartTime!.minute}",
        endDate: "${selectedEndDate!.year}-${selectedEndDate!
            .month}-${selectedEndDate!.day}",
        endTime: "${selectedEndTime!.hour}:${selectedEndTime!.minute}",
        durationInHours:  minutesToHours(totalMinutes.value),
        reasonForOvertime: reasonText.value.trim(),
        employeeId: userID,
      );

      if (result.isSuccess) {
        showSnackBar(
          bgColor: Colors.green,
          message: "Overtime submitted successfully",
          context: context,
        );
        context.go("/$routeDashboard/$routeOvertimeTransaction");
      } else {
        showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );
      }
    } finally {
      isLoading(false);
    }
  }
  double minutesToHours(int minutes) {
    return ((minutes / 60) * 10).round() / 10;
  }
}
