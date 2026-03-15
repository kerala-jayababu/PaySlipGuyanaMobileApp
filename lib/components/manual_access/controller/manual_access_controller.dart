import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/manual_access/data/models/manual_access_model.dart';
import 'package:payslipguyana/components/manual_access/data/repositories/manual_access_repository.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/alert_dialog.dart';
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
  RxBool isReasonEnable = true.obs;
  RxBool isEntryTimeFromAPI = false.obs;
  RxBool isExitTimeFromAPI = false.obs;
  DateTime? selectedTodayDate;
  RxList<ManualData> accessData = <ManualData>[].obs;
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
    isReasonEnable.value = true;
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
            alwaysUse24HourFormat: false,
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final now = DateTime.now();

      final pickedDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        picked.hour,
        picked.minute,
      );

// ENTRY TIME
      if (isFrom) {
        selectedEntryTime = picked;
        selectedEntryTimeText.value = DateFormat('hh:mm a').format(pickedDateTime);

        entryType.value = "IN";
        isEntryTimeFromAPI.value = false;
      } else {
        if (selectedEntryTime != null) {

          //print("selectedEntryTime: ${selectedEntryTime!.hour}");

          int entryMinutes =
              selectedEntryTime!.hour * 60 + selectedEntryTime!.minute;

          int exitMinutes =
              picked.hour * 60 + picked.minute;

          //print("Entry Minutes: $entryMinutes");
          //print("Exit Minutes: $exitMinutes");

          if (exitMinutes <= entryMinutes) {
            showSnackBar(
              bgColor: Colors.red,
              message: "EXIT time cannot be earlier than ENTRY time",
              context: context,
            );
            return;
          }
        }

        selectedExitTime = picked;
        selectedExitTimeText.value =
            DateFormat('hh:mm a').format(DateTime(
              now.year,
              now.month,
              now.day,
              picked.hour,
              picked.minute,
            ));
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
        if (accessData.length>1) {
          ShowAlert.alert.showAlertDialog(
            titleText: "Alert!",
            context: context,
            buttonText: "Ok",
            msg:
            "Manual access is not allowed",
            onClick: () async {
              context.go("/$routeDashboard");
            },
          );
        }else if (accessData.isNotEmpty) {
          final details = accessData[0];
          if(details.clockDetails!.isNotEmpty){
            idClockDetails.value = details.clockDetails![0].idClockDetails!;

            if (details.clockDetails![0].inTime!.isNotEmpty && details.clockDetails![0].outTime!.isNotEmpty) {
              // selectedEntryTime;
              //selectedExitTime;
              selectedEntryTimeText.value = details.clockDetails![0].inTime!;
              selectedExitTimeText.value = details.clockDetails![0].outTime!;
              isEntryTimeFromAPI.value = true;
              isExitTimeFromAPI.value = true;
              //print("###InTime### ${details.inTime!}");
              TimeOfDay _inTime = convertUtcToTimeOfDay(details.clockDetails![0].inTime!);
              //print("_inTime ${_inTime.hour}");
              TimeOfDay _outTime = convertUtcToTimeOfDay(details.clockDetails![0].outTime!);
              selectedEntryTime = _inTime;
              selectedExitTime = _outTime;

              isSubmitDisable.value = true;
              isReasonEnable.value = false;
              reasonText.value = details.clockDetails![0].remarks!;
              reasonController.text= details.clockDetails![0].remarks!;
            } else if (details.clockDetails![0].inTime!.isNotEmpty) {
              selectedEntryTimeText.value = details.clockDetails![0].inTime!;
              isEntryTimeFromAPI.value = true;
              TimeOfDay _inTime = convertUtcToTimeOfDay(details.clockDetails![0].inTime!);
              selectedEntryTime = _inTime;
              entryType.value = "IN";
              reasonText.value = details.clockDetails![0].remarks!;
              reasonController.text= details.clockDetails![0].remarks!;
              isReasonEnable.value = true;
              //print("@@@@@@@#########${entryType.value}");
              //print("@@@@@@@######### ${selectedEntryTimeText.value}");
              //print("@@@@@@@######### ${selectedEntryTime}");
            } else if (details.clockDetails![0].outTime!.isNotEmpty) {
              selectedExitTimeText.value = details.clockDetails![0].outTime!;
              isExitTimeFromAPI.value = true;
              TimeOfDay _outTime = convertUtcToTimeOfDay(details.clockDetails![0].outTime!);
              selectedExitTime = _outTime;
              entryType.value = "OUT";
              isReasonEnable.value = true;
            }
          }

        }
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
                message: result.data!,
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
