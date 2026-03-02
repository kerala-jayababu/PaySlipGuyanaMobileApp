import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/attendance_report/controller/attendance_controller.dart';
import 'package:payslipguyana/components/attendance_report/data/repositories/attendance_repository.dart';
import 'package:payslipguyana/components/clock_in_out/controller/clockin_out_controller.dart';
import 'package:payslipguyana/components/clock_in_out/data/repositories/clockin_out_repository.dart';
import 'package:payslipguyana/components/home/controller/home_controller.dart';
import 'package:payslipguyana/components/home/data/repositories/home_repository.dart';
import 'package:payslipguyana/components/manual_access/controller/manual_access_controller.dart';
import 'package:payslipguyana/components/manual_access/data/repositories/manual_access_repository.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/image_path.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class HomeScreenView extends StatefulWidget {
  HomeScreenView({Key? key}) : super(key: key);

  @override
  State<HomeScreenView> createState() => HomeScreenViewState();
}

class HomeScreenViewState extends State<HomeScreenView> {

  final HomeController homeController = Get.put(
    HomeController(HomeRepository()),
  );

  @override
  void initState() {
    super.initState();
    homeController.setUserName();
    homeController.fetchEmployeePermission();
  }


  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery
        .of(context)
        .padding
        .top;
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(top: topPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Obx(() {
              return profileWidget(
                homeController.userName.value,
                homeController.userRole.value,
                homeController.userImage.value,
              );
            }),
            quickActionWidget(context),
          ],
        ),
      ),
    );
  }

  Widget profileWidget(String name, String role, String image) {
    return Padding(
      padding: EdgeInsets.all(15.0),
      child: Row(
        children: [
          image.isEmpty
              ? CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage(AppImages.profileImage),
            backgroundColor: Colors.grey.shade200,
          )
              : CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey.shade200,
            child: ClipOval(child: base64ImageWidget(base64: image)),
          ),
          SizedBox(width: 10.0),
          Expanded(child:
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "Welcome back,\n$name",
                style: AppTextStyles().textStyle14BlackBold,
              ),
              Text(role, style: AppTextStyles().textStyle12Black),
            ],
          )),
        ],
      ),
    );
  }

  Widget quickActionWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 15.0,right: 15.0,bottom: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
         // Text("Quick Actions", style: AppTextStyles().textStyle14BlackBold),
          SizedBox(height: 10.0),
          Column(
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () {
                        Get.put(AttendanceController(AttendanceRepository()));
                        Get.find<AttendanceController>().clearData();
                        Get.find<AttendanceController>().getTodayDate();
                        context.go("/$routeDashboard/$routeAttendanceReport");
                      },
                      child: quickActionItemWidget(
                        AppStrings.attendanceReport,
                        AppStrings.viewAttendanceRecords,
                        Colors.green,
                        AppImages.menuAttendanceReportImage,
                        context,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.0),
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () {
                        Get.put(ClockInOutController(ClockInOutRepository()));
                        Get.find<ClockInOutController>().clearData();
                        Get.find<ClockInOutController>().getTodayDate();
                        context.go("/$routeDashboard/$routeClockInOut");
                      },
                      child: quickActionItemWidget(
                        AppStrings.checkInOutDetails,
                        AppStrings.trackYourWorkingHours,
                        Colors.blue,
                        AppImages.menuClockInOutDetailsImage,
                        context,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.0),
              Row(
                children: [
                  Expanded(
                    flex: 1,

                    child: GestureDetector(
                      onTap: (){
                        Get.put(ManualAccessController(ManualAccessRepository()));
                        Get.find<ManualAccessController>().clearData();
                        context.go("/$routeDashboard/$routeManualAccess");
                      },
                      child: quickActionItemWidget(
                        AppStrings.manualAccess,
                        AppStrings.entryAccessCard,
                        Colors.pink,
                        AppImages.menuOvertimeTransactionsImage,
                        context,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.0),
                  Expanded(
                    flex: 1,

                    child: GestureDetector(
                      onTap: () =>
                          context.go(
                            "/$routeDashboard/$routeOvertimeTransaction",
                          ),
                      child: quickActionItemWidget(
                        AppStrings.overtimeDetail,
                        AppStrings.addOvertimeWorks,
                        Colors.pink,
                        AppImages.menuOvertimeTransactionsImage,
                        context,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.0),
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () =>
                          context.go("/$routeDashboard/$routeLeaveReport"),
                      child: quickActionItemWidget(
                        AppStrings.leaveDetailReport,
                        AppStrings.yourLeaveDetail,
                        Colors.red,
                        AppImages.menuLeaveDetailsReportImage,
                        context,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.0),
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () =>
                          context.go("/$routeDashboard/$routeApplyLeave"),
                      child: quickActionItemWidget(
                        AppStrings.applyLeave,
                        AppStrings.submitLeaveRequest,
                        Colors.purple,
                        AppImages.menuApplyLeaveImage,
                        context,
                      ),
                    ),
                  ),
                ],
              ),
/*
              SizedBox(height: 8.0),
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: quickActionItemWidget(
                      AppStrings.salaryReport,
                      AppStrings.yourSalaryDetail,
                      Colors.indigo,
                      AppImages.menuSalaryReportImage,
                      context,
                    ),
                  ),
                  SizedBox(width: 8.0),
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () =>
                          context.go("/$routeDashboard/$routeLeavePassage"),
                      child: quickActionItemWidget(
                        AppStrings.leavePassage,
                        AppStrings.addLeavePassages,
                        Colors.deepPurpleAccent,
                        AppImages.menuLeavePassageImage,
                        context,
                      ),
                    ),
                  ),
                ],
              ),*/
              SizedBox(height: 8.0),
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () => context.go("/$routeDashboard/$routePaySlip"),
                      child: quickActionItemWidget(
                        AppStrings.paySlips,
                        AppStrings.accessYourPayslips,
                        Colors.orange,
                        AppImages.menuPayslipsImage,
                        context,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.0),
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () =>
                          context.go("/$routeDashboard/$routeLeavePassage"),
                      child: quickActionItemWidget(
                        AppStrings.leavePassage,
                        AppStrings.addLeavePassages,
                        Colors.deepPurpleAccent,
                        AppImages.menuLeavePassageImage,
                        context,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.0),
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Obx(() {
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
                          onTap: () =>
                              context.go(
                                  "/$routeDashboard/$routeResignationRequest"),
                          child: quickActionItemWidget(
                            AppStrings.resignationRequest,
                            AppStrings.addResignationRequest,
                            Colors.indigo,
                            AppImages.resignationImage,
                            context,
                          ));
                    }),
                  ),
                  SizedBox(width: 8.0),
                  Expanded(
                    flex: 1,
                    child: SizedBox()
                  ),
                ],
              ),

            ],
          ),
        ],
      ),
    );
  }

  Widget quickActionItemWidget(String title,
      String subTitle,
      Color color,
      var image,
      BuildContext context,) {
    return Container(
      padding: EdgeInsets.all(8.0),
      decoration: boxDecorationBorder(
        radius: 10.0,
        color: Colors.white,
        borderColor: Colors.black12,
      ),
      height: 100.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          /*Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color, color.withOpacity(0.5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: */
          Image.asset(
            image,
            width: 30.0,
            height: 30.0,
            // ),
            // padding: EdgeInsets.all(6.0),
          ),
          SizedBox(height: 5.0),
          Text(title, style: AppTextStyles().textStyle12BlackBold),
          Text(subTitle, style: AppTextStyles().textStyle10Black54),
        ],
      ),
    );
  }
}
