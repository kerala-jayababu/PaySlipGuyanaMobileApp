import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/manual_access/data/models/manual_access_model.dart';
import 'package:payslipguyana/components/manual_access/data/repositories/manual_access_repository.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class ManualAccessController extends GetxController {
  final ManualAccessRepository manualAccessRepository;

  ManualAccessController(this.manualAccessRepository);

  RxString userName = "".obs;
  RxString userRole = "".obs;
  RxString userImage = "".obs;

  TextEditingController reasonController = TextEditingController();
  RxString reasonText = "".obs;

  TimeOfDay? selectedEntryTime;
  TimeOfDay? selectedExitTime;

  RxString selectedEntryTimeText = "".obs;
  RxString selectedExitTimeText = "".obs;
  RxString todayDate = "".obs;
  RxBool isSubmitEnabled = false.obs;
  RxBool isSubmitDisable = false.obs;
  RxBool isReasonVisible = true.obs;
  RxBool isEntryTimeFromAPI = false.obs;
  RxBool isExitTimeFromAPI = false.obs;
  DateTime? selectedTodayDate;
  RxList<AccessData> accessData = <AccessData>[].obs;
  var isLoading = false.obs;
  var isSubmitLoading = false.obs;
  RxInt idClockDetails=0.obs;

  RxString entryType = "IN".obs;

  @override
  void onInit() {
    super.onInit();
    everAll([
      todayDate,
      selectedEntryTimeText,
      selectedExitTimeText,
      reasonText,
    ], (_) => _validateForm());
  }

  getTodayDate(BuildContext context) {
    String date = formatDateToString(DateTime.now());
    todayDate.value = date;
    selectedTodayDate = DateTime.now();
    fetchCheckInCheckOut(context);
  }

  void _validateForm() {
    isSubmitEnabled.value =
        todayDate.value.isNotEmpty &&
        (selectedEntryTimeText.value.isNotEmpty ||
            selectedExitTimeText.value.isNotEmpty) &&
        reasonText.value.trim().toString().isNotEmpty;
  }

  Future<void> loadUserProfile() async {
    userName.value = await SharedPrefManager.shared.getUserName();
    userRole.value = await SharedPrefManager.shared.getUserRole();
    userImage.value = await SharedPrefManager.shared.getUserImage();
    update();
  }

  clearData() {
    userName.value = "";
    userRole.value = "";
    userImage.value = "";
    reasonController.text = "";
    reasonText.value = "";
    selectedEntryTime = null;
    selectedExitTime = null;
    selectedEntryTimeText.value = "";
    entryType.value = "IN";
    selectedExitTimeText.value = "";
    todayDate.value = "";
    isSubmitEnabled.value = false;
    isSubmitDisable.value = false;
    isReasonVisible.value = true;
    selectedTodayDate = null;
    accessData.value = [];
    idClockDetails.value=0;
    isLoading.value = false;
    isEntryTimeFromAPI.value = false;
    isExitTimeFromAPI.value = false;
  }

  Future<void> pickTime(bool isFrom, BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isFrom
          ? selectedEntryTime ?? TimeOfDay.now()
          : selectedExitTime ?? TimeOfDay.now(),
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
      if (isFrom) {
        selectedEntryTime = picked;
      } else {
        selectedExitTime = picked;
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
      if (isFrom) {
        selectedEntryTimeText.value = DateFormat('hh:mm a').format(dateTime);
        entryType.value = "IN";
        isEntryTimeFromAPI.value = false;
      } else {
        selectedExitTimeText.value = DateFormat('hh:mm a').format(dateTime);
        entryType.value = "OUT";
        isExitTimeFromAPI.value = false;
      }
    }
  }

  void fetchCheckInCheckOut(BuildContext context) async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isLoading(true);

      final result = await manualAccessRepository.fetchClockInOutData(
        todayDate.value,
        userID,
      );

      if (result.isSuccess && result.data != null) {
        accessData.assignAll(result.data?.data ?? []);
        //print("@@@@@@@@@#########");
        //print("accessData length ${accessData.length}");
        if (accessData.isNotEmpty) {
          if (accessData[0].clockDetails!.isNotEmpty) {
          final details = accessData[0].clockDetails!.first;
          idClockDetails.value = details.idClockDetails!;

          if (details.inTime!.isNotEmpty && details.outTime!.isNotEmpty) {
            // selectedEntryTime;
            //selectedExitTime;
            selectedEntryTimeText.value = details.inTime!;
            selectedExitTimeText.value = details.outTime!;
            isEntryTimeFromAPI.value = true;
            isExitTimeFromAPI.value = true;
            //print("###InTime### ${details.inTime!}");
            TimeOfDay _inTime = convertStringToTimeOfDay(details.inTime!);
            TimeOfDay _outTime = convertStringToTimeOfDay(details.outTime!);
            selectedEntryTime = _inTime;
            selectedExitTime = _outTime;

            isSubmitDisable.value = true;
            isReasonVisible.value = false;
          } else if (details.inTime!.isNotEmpty) {
            selectedEntryTimeText.value = details.inTime!;
            isEntryTimeFromAPI.value = true;
            TimeOfDay _inTime = convertStringToTimeOfDay(details.inTime!);
            selectedEntryTime = _inTime;
            entryType.value = "IN";
            //print("@@@@@@@#########${entryType.value}");
            //print("@@@@@@@######### ${selectedEntryTimeText.value}");
            //print("@@@@@@@######### ${selectedEntryTime}");
          } else if (details.outTime!.isNotEmpty) {
            selectedExitTimeText.value = details.outTime!;
            isExitTimeFromAPI.value = true;
            TimeOfDay _outTime = convertStringToTimeOfDay(details.outTime!);
            selectedExitTime = _outTime;
            entryType.value = "OUT";
          }
        }}
      } else {
        accessData.clear();
        showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );
      }
      update();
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

  void forgotAccessCardMissingEntry(BuildContext context) async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isSubmitLoading(true);
      String isoDate = convertToIsoUtc(todayDate.value, entryType.value == "IN" ? selectedEntryTimeText.value : selectedExitTimeText.value);
      String date = convertDateFormat(todayDate.value);
     // print("isoDate $isoDate");

      await manualAccessRepository
          .forgotAccessCardMissingEntryAPI(
            employeeID: userID,
            clockInDetailID: idClockDetails.value,
            entryType: entryType.value,
            entryTime: isoDate,
            entryDate: date,
            reason: reasonController.text,
          )
          .then((result) async {
            if (result.isSuccess && result.data != null) {
              showSnackBar(
                bgColor: Colors.green,
                message: result.msg,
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
          });
    } catch (e) {
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );
    } finally {
      isSubmitLoading(false);
    }
  }
}
