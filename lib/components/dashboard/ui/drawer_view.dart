import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/attendance_report/controller/attendance_controller.dart';
import 'package:payslipguyana/components/attendance_report/data/repositories/attendance_repository.dart';
import 'package:payslipguyana/components/clock_in_out/controller/clockin_out_controller.dart';
import 'package:payslipguyana/components/clock_in_out/data/repositories/clockin_out_repository.dart';
import 'package:payslipguyana/components/dashboard/controller/dashboard_controller.dart';
import 'package:payslipguyana/components/dashboard/ui/drawer_item.dart';
import 'package:payslipguyana/components/home/controller/home_controller.dart';
import 'package:payslipguyana/components/home/data/repositories/home_repository.dart';
import 'package:payslipguyana/components/manual_access/controller/manual_access_controller.dart';
import 'package:payslipguyana/components/manual_access/data/repositories/manual_access_repository.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/config/image_path.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/size_config.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/alert_dialog.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DrawerMenu extends StatelessWidget {
  DrawerMenu({Key? key}) : super(key: key);
  final dashboardController = Get.put(DashboardController());
  final HomeController homeController = Get.put(
    HomeController(HomeRepository()),
  );

  @override
  Widget build(BuildContext context) {
    homeController.fetchEmployeePermission();
    return Container(
      width: SizeConfig.getDeviceWidth(context) / 1.3,
      margin: EdgeInsets.zero,
      color: Colors.white,
      child: Drawer(
        elevation: 10.0,
        shadowColor: Colors.black45,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        child: Column(
          children: [
            SizedBox(height: 20.0),
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon(Icons.close, size: 24.0, color: Colors.black),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                // Important: Remove any padding from the ListView.
                padding: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    drawerHeader(),
                    const SizedBox(height: 15.0),
                    drawerMenuItem(
                      context: context,
                      menuImage: AppImages.menuAttendanceReportImage,
                      menuText: AppStrings.attendanceReport,
                      onClickMenu: () {
                        Get.put(AttendanceController(AttendanceRepository()));
                        Get.find<AttendanceController>().clearData();
                        Get.find<AttendanceController>().getTodayDate();
                        context.go("/$routeDashboard/$routeAttendanceReport");
                      },
                    ),
                    drawerMenuItem(
                      context: context,
                      menuImage: AppImages.menuClockInOutDetailsImage,
                      menuText: AppStrings.checkInOutDetails,
                      onClickMenu: () {
                        Get.put(ClockInOutController(ClockInOutRepository()));
                        Get.find<ClockInOutController>().clearData();
                        Get.find<ClockInOutController>().getTodayDate();
                        context.go("/$routeDashboard/$routeClockInOut");
                      },
                    ),
                    drawerMenuItem(
                      context: context,
                      menuImage: AppImages.menuOvertimeTransactionsImage,
                      menuText: AppStrings.manualAccess,
                      onClickMenu: () {
                        Get.put(
                          ManualAccessController(ManualAccessRepository()),
                        );
                        Get.find<ManualAccessController>().clearData();
                        context.go("/$routeDashboard/$routeManualAccess");
                      },
                    ),
                    drawerMenuItem(
                      context: context,
                      menuImage: AppImages.menuOvertimeTransactionsImage,
                      menuText: AppStrings.overtimeDetail,
                      onClickMenu: () => context.go(
                        "/$routeDashboard/$routeOvertimeTransaction",
                      ),
                    ),
                    drawerMenuItem(
                      context: context,
                      menuImage: AppImages.menuLeaveDetailsReportImage,
                      menuText: AppStrings.leaveDetailReport,
                      onClickMenu: () =>
                          context.go("/$routeDashboard/$routeLeaveReport"),
                    ),
                    drawerMenuItem(
                      context: context,
                      menuImage: AppImages.menuApplyLeaveImage,
                      menuText: AppStrings.applyLeave,
                      onClickMenu: () =>
                          context.go("/$routeDashboard/$routeApplyLeave"),
                    ),
                    drawerMenuItem(
                      context: context,
                      menuImage: AppImages.menuPayslipsImage,
                      menuText: AppStrings.paySlips,
                      onClickMenu: () =>
                          context.go("/$routeDashboard/$routePaySlip"),
                    ),
                    drawerMenuItem(
                      context: context,
                      menuImage: AppImages.menuLeavePassageImage,
                      menuText: AppStrings.leavePassage,
                      onClickMenu: () =>
                          context.go("/$routeDashboard/$routeLeavePassage"),
                    ),
                    Obx(() {
                      if (homeController.isLoading.value) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: AppColors().blueColor,
                          ),
                        );
                      }
                      if (!homeController.canAccessResignRequest.value) {
                        return const SizedBox.shrink();
                      }

                      return GestureDetector(
                        onTap: () => context.go(
                          "/$routeDashboard/$routeResignationRequest",
                        ),
                        child: drawerMenuItem(
                          context: context,
                          menuImage: AppImages.resignationImage,
                          menuText: AppStrings.resignationRequest,
                          onClickMenu: () =>
                              context.go("/$routeDashboard/$routeManualAccess"),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
            Divider(color: Colors.black12, height: 1),
            drawerMenuItem(
              context: context,
              menuImage: AppImages.logoutImage,
              menuText: "Logout",
              onClickMenu: () {
                ShowAlert.alert.showAlertDialog2(
                  titleText: "Logout",
                  okButtonText: "Yes",
                  cancelButtonText: "No",
                  context: context,
                  msg: "Are you sure want to logout?",
                  onClick: () async {
                    await SharedPrefManager.shared.setLoginStatus(false);
                    SharedPreferences preferences =
                        await SharedPreferences.getInstance();

                    await SharedPrefManager.shared.clearUserData();
                    await preferences.clear();
                    Get.deleteAll(force: true);
                    context.go('/$routeLogin');
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget drawerHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() {
              return dashboardController.base64Image.value.isEmpty
                  ? CircularProgressIndicator(color: AppColors().blueColor)
                  : base64ImageWidget(
                      base64: dashboardController.base64Image.value,
                      height: 80.0,
                    );
            }),
          ],
        ),
        const SizedBox(height: 15.0),
        Divider(color: Colors.black12, height: 1),
      ],
    );
  }
}
