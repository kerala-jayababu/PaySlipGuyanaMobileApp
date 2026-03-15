import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/add_overtime_transaction/data/repositories/add_overtime_repository.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/date_picker.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class AddOverTimeController extends GetxController {
  final AddOvertimeRepository addOvertimeRepository;
  AddOverTimeController(this.addOvertimeRepository,this.initialDate, this.initialStartTime);

  String? initialDate;
  String? initialStartTime;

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
  RxBool isStartTimeEnabled = false.obs;
  RxBool isEndDateEnabled = false.obs;
  RxBool isEndTimeEnabled = false.obs;
  @override
  void onInit() {
    super.onInit();
    _setInitialValues();
    // 👇 Auto-validate whenever any field changes
    everAll(
      [
        selectedStartDateText,
        selectedStartTimeText,
        selectedEndDateText,
        selectedEndTimeText,
        reasonText,
        totalMinutes,
      ],
          (_) => _validateForm(),
    );
  }
  void _setInitialValues() {
    if (initialDate != null && initialDate!.isNotEmpty && initialStartTime != null && initialStartTime!.isNotEmpty) {

      // 👇 Parse date (yyyy-MM-dd)
      selectedStartDate = DateTime.parse(initialDate!);
      selectedStartDateText.value = initialDate!;

      //print("###initialStartTime### $initialStartTime");
      // 👇 Parse time (hh:mm a)
      final time = DateFormat('hh:mm a').parse(initialStartTime!);
      selectedStartTime = TimeOfDay(hour: time.hour, minute: time.minute);
      selectedStartTimeText.value = initialStartTime!;
    }else if(initialDate != null && initialDate!.isNotEmpty && initialStartTime == null && initialStartTime!.isEmpty){
      // 👇 Parse date (yyyy-MM-dd)
      selectedStartDate = DateTime.parse(initialDate!);
      selectedStartDateText.value = initialDate!;
    }
  }
  clearData(){
    initialDate=null;
    initialStartTime=null;
    isLoading.value = false;
    selectedStartTime=null;
    selectedEndTime=null;
    selectedStartDate=null;
    selectedEndDate=null;
    selectedStartTimeText.value = "";
    selectedStartDateText.value = "";
    selectedEndTimeText.value = "";
    selectedEndDateText.value = "";
    totalMinutes.value = 0;
    durationText.value = "0 hr";
    reasonController.text="";
    reasonText.value = "";
    selectedFile.value=null;
    fileName.value = "";
    isPicking.value = false;
    isSubmitEnabled.value = false;
    isStartTimeEnabled.value = false;
    isEndDateEnabled.value = false;
    isEndTimeEnabled.value = false;
  }
  void _validateForm() {
    isSubmitEnabled.value =
        selectedStartDateText.value.isNotEmpty &&
            selectedStartTimeText.value.isNotEmpty &&
            selectedEndDateText.value.isNotEmpty &&
            selectedEndTimeText.value.isNotEmpty &&
            reasonText.value.trim().toString().isNotEmpty &&
            totalMinutes.value > 0;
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
    //print("date $date");
    //print("time $time");

    final datePart = DateFormat('yyyy-MM-dd').parse(date);
    final timePart = DateFormat('hh:mm a').parse(time);
    //print("datePart $datePart");
    //print("timePart $timePart");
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

      //print("start Date $start");
      //print("end Date $end");
      // 👈 Handle overnight shift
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
      totalMinutes.value = diff.inMinutes; // 👈 ONLY minutes

      //return totalMinutes.value;
    } catch (e) {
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
        isEndDateEnabled.value=true;
      }else{
        selectedEndTimeText.value = DateFormat('hh:mm a').format(dateTime);
      }
      calculateDurationInMinutes();
      calculateDuration();
    }
  }


  Future<void> pickDate(bool isFrom, BuildContext context) async {
    // Guard: To Date requires From Date
    if (!isFrom && selectedStartDate == null) {
      showSnackBar(
        context: context,
        message: "Select From Date first",
        bgColor: Colors.red,
      );
      return;
    }

    final today = dateOnly(DateTime.now());

    late DateTime initialDate;
    late DateTime firstDate;
    late DateTime lastDate;

    if (isFrom) {
      // 🔹 FROM DATE
      firstDate = DateTime(2026, 01, 01); // or config start date
      lastDate  = today;                 // ❌ future blocked

      initialDate = selectedStartDate != null
          ? dateOnly(selectedStartDate!)
          : lastDate; // default = today

    } else {
      // 🔹 TO DATE
      final fromDateOnly = dateOnly(selectedStartDate!);

      firstDate = fromDateOnly; // ❌ block earlier dates
      lastDate  = today;        // ❌ block future dates

      initialDate = selectedEndDate != null
          ? dateOnly(selectedEndDate!)
          : fromDateOnly;
    }

    // 🔒 Clamp initialDate safely
    if (initialDate.isBefore(firstDate)) initialDate = firstDate;
    if (initialDate.isAfter(lastDate)) initialDate = lastDate;

    final picked = await showDatePickerWithTitle(
      context,
      title: isFrom?"Select Date From":"Select Date To",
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

      if (isFrom) {
        selectedStartDate = pickedOnly;
        selectedEndDate = null;

        selectedStartDateText.value =
        "${pickedOnly.month.toString().padLeft(2, '0')}-"
            "${pickedOnly.day.toString().padLeft(2, '0')}-"
            "${pickedOnly.year}";

        selectedEndDateText.value = "";
        isStartTimeEnabled.value=true;
      } else {
      if(selectedStartTime!=null &&  selectedEndTime!=null){
        int entryMinutes =
            selectedStartTime!.hour * 60 + selectedStartTime!.minute;

        int exitMinutes =
            selectedEndTime!.hour * 60 + selectedEndTime!.minute;

        if ((exitMinutes <= entryMinutes) && (selectedStartDate==pickedOnly)) {
          showSnackBar(
            bgColor: Colors.red,
            message: "End Time cannot be earlier than Start Time",
            context: context,
          );
          return;
        }
      }
        selectedEndDate = pickedOnly;
        selectedEndDateText.value =
        "${pickedOnly.month.toString().padLeft(2, '0')}-"
            "${pickedOnly.day.toString().padLeft(2, '0')}-"
            "${pickedOnly.year}";
        isEndTimeEnabled.value=true;
      }

      calculateDurationInMinutes();
      calculateDuration();
    }
  }
  DateTime dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  double minutesToHours(int minutes) {
    return ((minutes / 60) * 10).round() / 10;
  }

  Future<void> submitOvertimeTransaction(BuildContext context) async {
    try {
      isLoading(true);
      String userID = await SharedPrefManager.shared.getUserID();
      //print("durationInHours : ${minutesToHours(totalMinutes.value)}");
      //print("totalMinutes : ${totalMinutes.value}");
     final result = selectedFile.value!=null?await addOvertimeRepository.addOvertimeTransactionAPI(
        startDate: "${selectedStartDate!.year}-${selectedStartDate!.month}-${selectedStartDate!.day}",
        startTime:"${selectedStartTime!.hour}:${selectedStartTime!.minute}",
        endDate:  "${selectedEndDate!.year}-${selectedEndDate!.month}-${selectedEndDate!.day}",
        endTime:"${selectedEndTime!.hour}:${selectedEndTime!.minute}",
        durationInHours:minutesToHours(totalMinutes.value),
        reasonForOvertime: reasonText.value.trim(),
        employeeId: userID,
        file: selectedFile.value!,
      ):await addOvertimeRepository.addOvertimeTransactionAPI(
        file: null,
        startDate: "${selectedStartDate!.year}-${selectedStartDate!.month}-${selectedStartDate!.day}",
        startTime:"${selectedStartTime!.hour}:${selectedStartTime!.minute}",
        endDate:  "${selectedEndDate!.year}-${selectedEndDate!.month}-${selectedEndDate!.day}",
        endTime:"${selectedEndTime!.hour}:${selectedEndTime!.minute}",
        durationInHours: minutesToHours(totalMinutes.value),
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


/*
  void addMissingTimeAPI(BuildContext context) async {
    try {
      isLoading(true);
      await addOvertimeRepository.addOvertimeAPI(selectedTimeText.value, reasonController.text.trim()).then((result) async {
        if (result.isSuccess && result.data != null) {
          showSnackBar(
            bgColor: Colors.green,
            message: result.msg,
            context: context,
          );
          context.go("/$routeDashboard/$routeCheckInCheckOut");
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
  }*/
}
