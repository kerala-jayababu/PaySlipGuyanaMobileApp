import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/apply_leave/data/models/employee_leave_model.dart';
import 'package:payslipguyana/components/apply_leave/data/models/year_model.dart';
import 'package:payslipguyana/components/apply_leave/data/repositories/leave_repository.dart';
import 'package:payslipguyana/components/leave_report/data/models/leave_employee_model.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/date_picker.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class UpdateLeaveController extends GetxController {
  final LeaveRepository applyLeaveRepository;

  UpdateLeaveController(this.applyLeaveRepository);

  // All work years from API
  RxList<AllWorkYearModel> workYears = <AllWorkYearModel>[].obs;

  // With this ✅
  RxList<AllWorkYearModel> yearOptions = <AllWorkYearModel>[].obs;

  RxInt selectedWorkYearId = 0.obs;
  RxString selectedWorkYearText = "".obs;

  // Selected year
  RxInt selectedYear = DateTime.now().year.obs;

  var isLoading = false.obs;
  var isYearLoading = false.obs;
  RxBool isCalculating = false.obs;
  RxBool requiresDocument = false.obs;
  RxDouble documentRequiredAfterDays = 0.0.obs;

  var isSubmitting = false.obs;
  RxBool isSubmitEnabled = false.obs;
  RxDouble totalLeaveDays = 0.0.obs;
  RxString totalLeaveDaysBackup = "".obs;

  DateTime? selectedFromDate;
  DateTime? selectedToDate;

  RxString selectedFromDateText = "".obs;
  RxString selectedToDateText = "".obs;

  TextEditingController reasonController = TextEditingController();
  RxString reasonText = "".obs;

  Rx<EmployeeLeaveData?> employeeLeave = Rx<EmployeeLeaveData?>(null);
  RxList<Details> leaveTypeList = <Details>[].obs;
  Rx<Details?> selectedLeaveType = Rx<Details?>(null);
  RxString selectedLeaveTypeId = "".obs;
  RxString selectedLeaveTypeName = "".obs;

  RxBool isHalfDay = false.obs;
  RxString selectedHalfDayType = "F".obs;

  RxString totalAllocatedDays = "".obs;
  RxString usedLeaveDays = "".obs;
  RxString balanceLeaveDays = "".obs;
  RxBool IncludeHoliday = false.obs;

  Rx<File?> selectedFile = Rx<File?>(null);
  RxString fileName = "".obs;
  RxBool isPicking = false.obs;

  @override
  void onClose() {
    reasonController.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();

    //fetchWorkYears(); // 🔥 IMPORTANT

    reasonController.addListener(() {
      evaluateSubmitButton();
    });
  }

  bool get isFormValid {
    return selectedLeaveTypeId.value.isNotEmpty &&
        selectedFromDate != null &&
        selectedToDate != null &&
        totalLeaveDays.value!=0.0 &&
        reasonController.text.trim().isNotEmpty;
        //&& (!requiresDocument.value || fileName.value.isNotEmpty);
  }

  void evaluateSubmitButton() {
    isSubmitEnabled.value = isFormValid;
  }

  void clearLeaveData() {
    workYears.value = [];
    yearOptions.value = [];
    selectedWorkYearId.value = 0;
    selectedWorkYearText.value = "";
    selectedYear.value = DateTime.now().year;
    isLoading.value = false;
    isYearLoading.value = false;
    isCalculating.value = false;
    requiresDocument.value = false;
    documentRequiredAfterDays.value = 0.0;
    isSubmitting.value = false;
    isSubmitEnabled.value = false;
    totalLeaveDays.value = 0.0;
    totalLeaveDaysBackup.value = "";
    selectedFromDate=null;
    selectedToDate=null;
    selectedFromDateText.value = "";
    selectedToDateText.value = "";
    reasonController.text = "";
    reasonText.value = "";
    leaveTypeList.value=[];
    selectedLeaveType.value=null;
    selectedLeaveTypeId.value = "";
    selectedLeaveTypeName.value = "";
    isHalfDay.value = false;
    selectedHalfDayType.value = "F";
    totalAllocatedDays.value = "";
    usedLeaveDays.value = "";
    balanceLeaveDays.value = "";
    IncludeHoliday.value = false;
    selectedFile.value=null;
    fileName.value = "";
    isPicking.value = false;
    evaluateSubmitButton();
    update();
  }

  void setLeaveData() {
    final id = selectedLeaveTypeId.value;

    //print("selectedLeaveTypeId $id");
    //print("leaveTypeList length ${leaveTypeList.length}");

    // 🔥 If list is empty, exit early
    if (leaveTypeList.isEmpty) {
      //print("Leave type list is empty");
      return;
    }

    final matches = leaveTypeList.where((e) => e.idLeaveType?.toString() == id);

    selectedLeaveType.value = matches.isNotEmpty ? matches.first : null;

    if (selectedLeaveType.value == null) {
      //print("No matching leave type found");
      return;
    }

    final leave = selectedLeaveType.value!;

    //print("totalAllocatedDays ${leave.totalAllocatedDays}");

    totalAllocatedDays.value = leave.totalAllocatedDays?.toString() ?? "0";

    usedLeaveDays.value =
        leave.usedLeaveDays?.toString() ?? "0";

    balanceLeaveDays.value = leave.balanceLeaveDays?.toString() ?? "0";

    IncludeHoliday.value =
        leave.includeHolidaysBetween ?? false;

    selectedLeaveTypeName.value =
        leave.leaveTypeName ?? "";

    requiresDocument.value =
        leave.requiresDocument ?? false;

    documentRequiredAfterDays.value =
        double.tryParse(
          leave.documentRequiredAfterDays?.toString() ?? "0",
        ) ??
            0;

    //print("leave.allowHalfDay ${leave.allowHalfDay}");

    evaluateSubmitButton();

    if (selectedFromDateText.value.isNotEmpty && selectedToDateText.value.isNotEmpty) {
      fetchLeaveDays();
    }

    update();
  }


  AllWorkYearModel? get selectedWorkYear {
    try {
      return workYears.firstWhere(
            (e) => e.idWorkYear == selectedWorkYearId.value,
      );
    } catch (_) {
      return null;
    }
  }


  Future<void> calculateYears(LeaveApplicationsEmployeeModel leaveApplicationsModel) async {
    if (workYears.isEmpty) return;

    final now = DateTime.now();

    // 1️⃣ Find current work year
    AllWorkYearModel? current;

    for (final year in workYears) {
      final from = DateTime.parse(year.workDateFrom!);
      final to = DateTime.parse(year.workDateTo!);

      if ((now.isAtSameMomentAs(from) || now.isAfter(from)) &&
          now.isBefore(to)) {
        current = year;
        break;
      }
    }

    if (current == null) {
      // fallback: pick first future year
      current = workYears.first;
    }

    final currentIndex = workYears.indexOf(current);

    // 2️⃣ Take current + next 2
    final options = workYears
        .skip(currentIndex)
        .take(3)
        .toList();

    yearOptions.assignAll(options);

    // 3️⃣ Default selection = first (current)
    final defaultYear = options.first;

    selectedWorkYearId.value = defaultYear.idWorkYear!;
    selectedWorkYearText.value = defaultYear.displayText!;
    //print("@@#@ @@@@@@@@@@@@@@@@");
    //print("selectedWorkYearId ${selectedWorkYearId.value}");
    await fetchEmployeeLeaveList(defaultYear.idWorkYear!.toString()).then((val){
      //print("@@#@fromDate@@@@@ ${leaveApplicationsModel.fromDate}");
      //print("@@#@toDate@@@@@ ${leaveApplicationsModel.toDate}");
        selectedFromDateText.value = formatDate(leaveApplicationsModel.fromDate!);
        selectedToDateText.value = formatDate(leaveApplicationsModel.toDate!);
      try {
        if (leaveApplicationsModel.fromDate != null && leaveApplicationsModel.toDate != null) {
          selectedFromDate = DateTime.parse(leaveApplicationsModel.fromDate!);
          selectedToDate = DateTime.parse(leaveApplicationsModel.toDate!);
        }
      } catch (e) {
        //print("Date parsing error: $e");
        selectedFromDate = null;
        selectedToDate = null;
      }
      //print("@@#@selectedFromDate@@@@@ ${formatDateToString(selectedFromDate)}");
      //print("@@#@selectedFromDate@@@@@ ${formatDateToString(selectedFromDate)}");
        reasonController.text = leaveApplicationsModel.reason!;
        selectedLeaveTypeId.value = leaveApplicationsModel.idLeaveType.toString();
        //isHalfDay.value = false;
        setLeaveData();
        //updateLeaveController.fetchLeaveDays();
    });
    update();
  }


  Future<void> pickFile(
    BuildContext context, {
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
        message: "Error\nFailed to pick file",
        bgColor: Colors.red,
      );
    } finally {
      isPicking(false);
    }
    evaluateSubmitButton();
  }

  void clearFile() {
    selectedFile.value = null;
    fileName.value = "";
    evaluateSubmitButton();
  }

  Future<void> onYearSelected(AllWorkYearModel workYear) async {
    clearLeaveData();

    selectedWorkYearId.value = workYear.idWorkYear!;
    selectedWorkYearText.value = workYear.displayText!;

    selectedYear.value = DateTime.parse(workYear.workDateTo!).year;

    await fetchEmployeeLeaveList(workYear.idWorkYear!.toString());
  }

  Future<void> fetchWorkYears(LeaveApplicationsEmployeeModel leaveApplicationsModel) async {
    try {
      isYearLoading(true);
      totalLeaveDays.value=leaveApplicationsModel.totalLeaveDays!;
      if(leaveApplicationsModel.totalLeaveDays==0.5){
        isHalfDay.value = true;
        selectedHalfDayType.value = leaveApplicationsModel.halfDayType!;
      }else{
        isHalfDay.value = false;
      }

      final result = await applyLeaveRepository.fetchAllWorkYearsListData();

      if (result.isSuccess && result.data != null) {
        final list = result.data!;

        // 🔥 IMPORTANT: sort by workDateFrom
        list.sort((a, b) {
          final aDate = DateTime.parse(a.workDateFrom!);
          final bDate = DateTime.parse(b.workDateFrom!);
          return aDate.compareTo(bDate);
        });

        workYears.assignAll(list);
        //print("@@#@ ##############");
        calculateYears(leaveApplicationsModel);
      }
    } finally {
      isYearLoading(false);
    }
  }



  Future<void> fetchEmployeeLeaveList(String idYear) async {
    //print("@@#@ idYear $idYear");
    try {
      final userID = await SharedPrefManager.shared.getUserID();
      isLoading(true);

      final result = await applyLeaveRepository.fetchEmployeeLeaveListData(
        userID,
        idYear,
      );


      if (result.isSuccess && result.data?.data != null) {
        employeeLeave.value = result.data!.data;

        // 🔥 Extract leave types
        leaveTypeList.value = result.data!.data!.details ?? [];
      } else {
        employeeLeave.value = null;
        leaveTypeList.clear();
      }
      //print("@@@@leaveTypeList@@@@ ${leaveTypeList.length}");
    } catch (e) {
     /* Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );*/
    } finally {
      isLoading(false);
    }
  }
  DateTime dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  Future<void> pickDate(bool isFrom,BuildContext context) async {
    final workYear = selectedWorkYear;

    if (workYear == null) {
      showSnackBar(
        context: context,
        message: "No leave configuration for selected year",
        bgColor: Colors.red,
      );
      return;
    }

    //print("@@@@workDateFrom@@@@ ${workYear.workDateFrom!}");
    //print("@@@@workDateTo@@@@ ${workYear.workDateTo!}");

    final fromLimit = dateOnly(DateTime.parse(workYear.workDateFrom!));
    final toLimit   = dateOnly(DateTime.parse(workYear.workDateTo!));

    if (!isFrom && selectedFromDate == null) {
      showSnackBar(
        context: context,
        message: "Please select From Date first",
        bgColor: Colors.red,
      );
      return;
    }

    late DateTime initialDate;
    late DateTime firstDate;

    if (isFrom) {
      final today = dateOnly(DateTime.now());

      // 🔥 Use last selected From date if exists
      var _initialDate = selectedFromDate != null ? dateOnly(selectedFromDate!) : (today.isAfter(fromLimit) ? today : fromLimit);
      initialDate=selectedFromDate != null ? dateOnly(selectedFromDate!):today;
      firstDate = fromLimit;
    } else {
      final fromDateOnly = dateOnly(selectedFromDate!);
      // 🔥 Use last selected To date if exists
      initialDate = selectedToDate != null ? dateOnly(selectedToDate!) : fromDateOnly;
      firstDate = fromDateOnly; // blocks previous dates
    }

    // 🔒 Clamp initialDate inside valid range
    //if (initialDate.isBefore(firstDate)) initialDate = firstDate;
    //if (initialDate.isAfter(firstDate)) initialDate = toLimit;

    //print("@@@@selectedFromDate@@@@ ${formatDateToString(selectedFromDate)}");
    //print("@@@@selectedToDate@@@@ ${formatDateToString(selectedToDate)}");
    //print("@@@@initialDate@@@@ ${formatDateToString(initialDate)}");
    //print("@@@@firstDate@@@@ ${formatDateToString(firstDate)}");
    //print("@@@@toLimit@@@@ ${formatDateToString(toLimit)}");

    final picked = await showDatePickerWithTitle(
      context,
      title: isFrom?"Select Date From":"Select Date To",
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: toLimit,
    );
    /*final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: toLimit,
    );*/

    if (picked != null) {
      final pickedOnly = dateOnly(picked);

      if (isFrom) {
        selectedFromDate = pickedOnly;
        selectedToDate = null;

        selectedFromDateText.value =
        "${pickedOnly.month.toString().padLeft(2, '0')}-"
            "${pickedOnly.day.toString().padLeft(2, '0')}-"
            "${pickedOnly.year}";

        selectedToDateText.value = "";
        totalLeaveDays.value = 0.0;
        totalLeaveDaysBackup.value = "";
      } else {
        selectedToDate = pickedOnly;
        selectedToDateText.value =
        "${pickedOnly.month.toString().padLeft(2, '0')}-"
            "${pickedOnly.day.toString().padLeft(2, '0')}-"
            "${pickedOnly.year}";

        await fetchLeaveDays();
      }
    }

    evaluateSubmitButton();
  }

  Future<void> fetchLeaveDays() async {
    try {
      isCalculating(true);
     // isHalfDay = false.obs;
      final result = await applyLeaveRepository.calculateLeaveDays(
        IncludeHoliday: IncludeHoliday.value,
        fromDate: formatApiDate(selectedFromDate!),
        toDate: formatApiDate(selectedToDate!),
        isHalfDay: isHalfDay.value,
      );

      if (result.isSuccess && result.data != null) {
        totalLeaveDays.value = double.parse(result.data!);
        totalLeaveDaysBackup.value = result.data!.toString();
      }
      if (isHalfDay.value) {
        minusHalfDay();
      }
    } finally {
      isCalculating(false);
    }
    evaluateSubmitButton();
  }

  String formatApiDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  Future<void> addUpdateLeaveAPI(int idLeaveApplication,BuildContext context) async {
    try {
      isSubmitting(true);
      String userID = await SharedPrefManager.shared.getUserID();
      final result = await applyLeaveRepository.addUpdateLeaveAPI(
        fromDate:
            "${selectedFromDate!.year}-${selectedFromDate!.month}-${selectedFromDate!.day}",
        toDate:
            "${selectedToDate!.year}-${selectedToDate!.month}-${selectedToDate!.day}",
        idLeaveApplication: idLeaveApplication,
        idLeaveType: int.parse(selectedLeaveTypeId.value),
        isHalfDay: isHalfDay.value,
        halfDayType: isHalfDay.value ? selectedHalfDayType.value : "",
        leaveTypeName: selectedLeaveTypeName.value,
        reason: reasonController.text.trim(),
        totalNoOfDays: totalLeaveDays.value,
        employeeId: int.parse(userID),
        file: fileName.value.isNotEmpty
            ? selectedFile.value != null
                  ? selectedFile.value!
                  : null
            : null,
      );

      if (result.isSuccess) {
        showSnackBar(
          bgColor: Colors.green,
          message: "Leave application submitted successfully",
          context: context,
        );
        context.go("/$routeDashboard");
      } else {
        showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );
      }
    } finally {
      isSubmitting(false);
    }
  }

  bool isSameDate() {
    if (selectedFromDate == null || selectedToDate == null) return false;
    return selectedFromDate!.year == selectedToDate!.year &&
        selectedFromDate!.month == selectedToDate!.month &&
        selectedFromDate!.day == selectedToDate!.day;
  }

  void minusHalfDay() {
    final value = totalLeaveDays.value;
    if (value==0.0) return;
    final double days = value;
    final double updatedDays = days - 0.5;
    //totalLeaveDays.value = updatedDays.toString().replaceAll(RegExp(r'\.0$'), '',);
    totalLeaveDays.value = updatedDays;
  }
}
