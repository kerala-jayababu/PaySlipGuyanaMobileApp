import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/apply_leave/data/models/year_model.dart';
import 'package:payslipguyana/components/leave_report/data/models/leave_employee_model.dart';
import 'package:payslipguyana/components/leave_report/data/models/leave_report_model.dart';
import 'package:payslipguyana/components/leave_report/data/repositories/leave_report_repository.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class LeaveReportController extends GetxController {
  final LeaveReportRepository leaveReportRepository;

  LeaveReportController(this.leaveReportRepository);

  RxBool isLoading = false.obs;
  RxBool isEmployeeLoading = false.obs;
  RxBool isCancelLoading = false.obs;
  RxInt cancelSelectIndex = 0.obs;
  var isYearLoading = false.obs;
  RxList<AllWorkYearModel> workYears = <AllWorkYearModel>[].obs;
  RxInt workYearID = 0.obs;
  RxList<LeaveReportModel> reportDetails = <LeaveReportModel>[].obs;
  RxList<LeaveApplicationsEmployeeModel> leaveApplicationList =
      <LeaveApplicationsEmployeeModel>[].obs;

  final TextEditingController reasonAlertController = TextEditingController();
  RxString userName = "".obs;
  RxString userRole = "".obs;
  RxString userImage = "".obs;

  void setCancelSelectIndex(int index) {
    cancelSelectIndex.value = index;
    update();
  }

  @override
  void onInit() {
    super.onInit();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    userName.value = await SharedPrefManager.shared.getUserName();
    userRole.value = await SharedPrefManager.shared.getUserRole();
    userImage.value = await SharedPrefManager.shared.getUserImage();
  }

  Future<void> fetchAttendanceReportDetail(int workYearID,BuildContext context) async {
    try {
      isLoading(true);

      final result = await leaveReportRepository.fetchLeaveReportData(workYearID);

      if (result.isSuccess && result.data != null) {
        // ✅ sort by leaveTypeName
        final sortedList = result.data!..sort(
              (a, b) => (a.leaveTypeName ?? "")
              .toLowerCase()
              .compareTo((b.leaveTypeName ?? "").toLowerCase()),
        );
        reportDetails.value = sortedList;
      } else {
        reportDetails.clear();
        showSnackBar(
          context: context,
          bgColor: Colors.red,
          message: result.error,
        );
      }
    } catch (e) {
      showSnackBar(
        context: context,
        bgColor: Colors.red,
        message: e.toString(),
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchWorkYears() async {
    try {
      isYearLoading(true);

      final result =
      await leaveReportRepository.fetchAllWorkYearsListData();

      if (result.isSuccess && result.data != null) {
        final list = result.data!;

        // 🔥 IMPORTANT: sort by workDateFrom
        list.sort((a, b) {
          final aDate = DateTime.parse(a.workDateFrom!);
          final bDate = DateTime.parse(b.workDateFrom!);
          return aDate.compareTo(bDate);
        });

        workYears.assignAll(list);
        workYearID.value = getCurrentWorkYearID();
      }
    } finally {
      isYearLoading(false);
    }
  }
  int getCurrentWorkYearID() {
    final now = DateTime.now();

    for (final year in workYears) {
      final from = DateTime.parse(year.workDateFrom!);
      final to = DateTime.parse(year.workDateTo!);

      if ((now.isAfter(from) || now.isAtSameMomentAs(from)) && (now.isBefore(to) || now.isAtSameMomentAs(to))) {
        return year.idWorkYear!;
      }
    }
    return 0;
  }


  Future<void> fetchLeaveApplicationsEmployee(BuildContext context) async {
    try {
      isEmployeeLoading(true);

      final result = await leaveReportRepository
          .fetchLeaveApplicationsEmployeeData();

      if (result.isSuccess && result.data != null) {
        leaveApplicationList.value = result.data!;
      } else {
        leaveApplicationList.clear();
        showSnackBar(
          context: context,
          bgColor: Colors.red,
          message: result.error,
        );
      }
    } catch (e) {
      showSnackBar(
        context: context,
        bgColor: Colors.red,
        message: e.toString(),
      );
    } finally {
      isEmployeeLoading(false);
    }
  }

  void showReasonDialog(String leaveApplicationID, BuildContext buildContext) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    reasonAlertController.text = "";
    showDialog(
      context: buildContext,
      barrierDismissible: false,
      useSafeArea: true,
       fullscreenDialog: true,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async => false,
          child: AlertDialog(
            title: Text(
              "Reason for cancellation",
              style: AppTextStyles().textStyle14BlackBold,
            ),
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            contentPadding: EdgeInsets.all(10.0),
            content: Form(
              key: formKey,
              child: TextFormField(
                controller: reasonAlertController,
                maxLines: 3,
                textAlign: TextAlign.start,
                decoration: InputDecoration(
                  hintText: "",
                  border: OutlineInputBorder(),
                  hintStyle: AppTextStyles().textStyle14Black54,
                  labelStyle: AppTextStyles().textStyle14Black,
                ),
                validator: (value) {
                  if (value == null || value.trim().length<10) {
                    return "Reason should be at least 10 characters";
                  }
                  return null;
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Close", style: AppTextStyles().textStyle14Black),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    final reason = reasonAlertController.text.trim();
                    //print("Reason: $reason");
                    Navigator.pop(buildContext);
                    cancelLeaveApplicationAPI(
                      reason,
                      leaveApplicationID,
                      buildContext,
                    );
                  }
                },
                child: Text("Submit", style: AppTextStyles().textStyle14Black),
              ),
            ],
          ),
        );
      },
    );
  }

  void cancelLeaveApplicationAPI(
    String reason,
    String leaveApplicationID,
    BuildContext buildContext,
  ) async {
    try {
      isCancelLoading(true);
      await leaveReportRepository
          .cancelLeaveApplication(reason, leaveApplicationID)
          .then((result) async {
            if (result.isSuccess && result.data != null) {
              showSnackBar(
                bgColor: Colors.green,
                message: result.msg,
                context: buildContext,
              );
        await fetchLeaveApplicationsEmployee(buildContext).then((val){
          fetchWorkYears().then((val){
                  if(workYears.isNotEmpty && workYearID.value!=0){
                    fetchAttendanceReportDetail(workYearID.value,buildContext);
                  }
                });
              });
            } else {
              showSnackBar(
                bgColor: Colors.red,
                message: result.error,
                context: buildContext,
              );
            }
          });
    } catch (e) {
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: buildContext,
      );
    } finally {
      isCancelLoading(false);
    }
  }
}
