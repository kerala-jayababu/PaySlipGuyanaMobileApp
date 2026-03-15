import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/profile/data/models/profile_model.dart';
import 'package:payslipguyana/components/resignation_request/data/models/exit_type_model.dart';
import 'package:payslipguyana/components/resignation_request/data/repositories/resignation_repository.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/date_picker.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class ResignationController extends GetxController {
  final ResignationRepository resignationRepository;
  ResignationController(this.resignationRepository);

  var isSubmitting = false.obs;
  RxBool isSubmitEnabled = false.obs;

  var isProfileLoading = false.obs;
  DateTime? selectedDate;
  RxString selectedDateText = "".obs;
  RxString dateText = "".obs;

  TextEditingController reasonController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  RxString reasonText = "".obs;

  RxString selectedReasonTypeId = "".obs;
  RxString selectedReasonTypeName = "".obs;

  RxString userName = "".obs;
  RxString userRole = "".obs;
  RxString userImage = "".obs;
  Rx<ProfileData?> profileDetail = Rx<ProfileData?>(null);
  RxBool isExitTypeLoading = false.obs;

  RxList<ExitData> exitTypes = <ExitData>[].obs;
  Rx<ExitData?> selectedExitType = Rx<ExitData?>(null);



  @override
  void onInit() {
    super.onInit();
   // _loadUserProfile();
    //fetchExitTypes();
  }

  Future<void> _loadUserProfile() async {
    userName.value = await SharedPrefManager.shared.getUserName();
    userRole.value = await SharedPrefManager.shared.getUserRole();
    userImage.value = await SharedPrefManager.shared.getUserImage();
  }


  @override
  void onClose() {
    reasonController.dispose();
    super.onClose();
  }
  void clearData(){
    isSubmitting.value = false;
    isSubmitEnabled.value = false;
    isProfileLoading.value = false;
    selectedDate=null;
    selectedDateText.value = "";
    dateText.value = "";
    reasonController.text="";
    dateController.text="";
    reasonText.value = "";
    selectedReasonTypeId.value = "";
    selectedReasonTypeName.value = "";
    userName.value = "";
    userRole.value = "";
    userImage.value = "";
    profileDetail.value = null;
    isExitTypeLoading.value = false;
    exitTypes.value = [];
    selectedExitType.value=null;
  }
  Future<void> pickDate(BuildContext context) async {
    final today = DateTime.now();
    final yesterday = DateTime(today.year, today.month, today.day);
    final picked = await showDatePickerWithTitle(
      context,
      title: "Select Date",
        initialDate: selectedDate==null?today:selectedDate!,
        firstDate: today,
        lastDate:DateTime(2026,12,31)
    );

    /*final picked = await showDatePicker(
        context: context,
        initialDate: selectedDate==null?today:selectedDate,
        firstDate: DateTime(2026,01,01),
        lastDate:yesterday
    );*/

    if (picked != null) {
      selectedDate = picked;

      dateController.text = "${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}-${picked.year}";
      dateText.value = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
    }
  }

  /// Fetch Payslip Detail
  Future<void> fetchProfileDetail() async {
    try {
      isProfileLoading(true);

      String userID = await SharedPrefManager.shared.getUserID();
      final result = await resignationRepository.fetchProfileData(userID);

      if (result.isSuccess && result.data != null) {
        final list = result.data!.data ?? [];


        if (list.isNotEmpty) {
          profileDetail.value = list.first;
        } else {
          profileDetail.value = null;
        }
      }
    } catch (e) {
      // _showError(e.toString(), context);
    } finally {
      isProfileLoading(false);
    }
  }


  Future<void> submitResignationAPI(BuildContext context) async {
    try {
      isSubmitting(true);
      String userID = await SharedPrefManager.shared.getUserID();
      final result = await resignationRepository.submitResignation(
        employeeReason: reasonController.text.trim(),
        idEmployee: userID,
        idExitCase: "0",
        idExitReason: selectedExitTypeId.toString(),
        proposedLWDDate: dateText.value,
      );

      if (result.isSuccess) {
        showSnackBar(
          bgColor: Colors.green,
          message: "Resignation submitted successfully",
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


  Future<void> fetchExitTypes() async {
    try {
      isExitTypeLoading(true);

      final result = await resignationRepository.fetchExitTypes();

      if (result.isSuccess && result.data != null) {

        exitTypes.assignAll(
          result.data!
              .where((e) => e.isActive == true)
              .toList(),
        );

        if (exitTypes.isNotEmpty) {
          selectedExitType.value = exitTypes.first;
        }
      }
    } catch (e) {
      //print("Error fetching exit types: $e");
    } finally {
      isExitTypeLoading(false);
    }
  }

  int? get selectedExitTypeId =>
      selectedExitType.value?.idExitReason;

}
