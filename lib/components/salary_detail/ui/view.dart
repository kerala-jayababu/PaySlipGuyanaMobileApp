import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/leave_report/controller/leave_report_controller.dart';
import 'package:payslipguyana/components/leave_report/data/models/leave_report_model.dart';
import 'package:payslipguyana/components/leave_report/data/repositories/leave_report_repository.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/components/widgets/button.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/image_path.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/utils/caps_first_letter.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'dart:math';

class SalaryDetailScreen extends StatefulWidget {
  SalaryDetailScreen({Key? key}) : super(key: key);
  @override
  State<SalaryDetailScreen> createState() => _SalaryDetailScreenState();
}

class _SalaryDetailScreenState extends State<SalaryDetailScreen> {

  final LeaveReportController leaveReportController = Get.put(
    LeaveReportController(LeaveReportRepository()),
  );
  @override
  void dispose() {
    super.dispose();
  }
  @override
  void initState() {
    super.initState();
    leaveReportController.fetchLeaveApplicationsEmployee(context).then((val){
      leaveReportController.fetchWorkYears().then((val){
        if(leaveReportController.workYears.isNotEmpty && leaveReportController.workYearID.value!=0){
          leaveReportController.fetchAttendanceReportDetail(leaveReportController.workYearID.value,context);
        }
      });
    });
  }
  @override
  Widget build(BuildContext buildContext) {
    final double topPadding = MediaQuery.of(buildContext).padding.top;
    return Padding(
      padding: EdgeInsets.only(top: topPadding, bottom: 15.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Obx(() {
              return profileWidget(
                leaveReportController.userName.value,
                leaveReportController.userRole.value,
                leaveReportController.userImage.value,
              );
            }),
            SizedBox(height: 15.0),
            Padding(
              padding: EdgeInsets.only(left: 15.0, right: 15.0),
              child: Text(
                "Leave Overview",
                style: AppTextStyles().textStyle12BlackBold,
              ),
            ),
            SizedBox(height: 10.0),
            Obx(() {
              if (leaveReportController.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors().blueColor,
                  ),
                );
              }

              final records = leaveReportController.reportDetails;

              if (records.isEmpty) {
                return Center(
                  child: Text(
                    "No data found!",
                    style: AppTextStyles().textStyle14Black,
                  ),
                );
              }
              return GridView.builder(
                shrinkWrap: true,
                physics: ScrollPhysics(),
                padding: const EdgeInsets.only(left: 10.0,right: 10.0),
                itemCount: leaveReportController.reportDetails.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                  childAspectRatio: 2,
                ),
                itemBuilder: (context, index) {
                  final item = leaveReportController.reportDetails[index];
                  return dataWidgets(item,index);
                },
              );
            }),
            SizedBox(height: 20.0),
            reportList(buildContext),
            SizedBox(height: 15.0),
            Padding(
              padding: EdgeInsets.only(left: 15.0, right: 15.0),
              child: customButton(
                onButtonPress: () {},
                buttonText: "Apply Leave",
                context: buildContext,
              ),
            ),
            SizedBox(height: 15.0),
          ],
        ),
      ),
    );
  }

  Widget dataWidgets(LeaveReportModel record,int index) {
    return Container(
      padding: EdgeInsets.only(left: 10.0,right: 5.0,top: 5.0,bottom: 5.0),
      decoration: boxDecoration(radius: 10.0, color:getLightRandomColor(index)),// Colors.green.shade100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            record.leaveTypeName!,
            style: AppTextStyles().textStyle14BlackBold,
          ),
          Text("Allocated:${record.totalAllocated!} | Taken:${record.totalTaken!}", style: AppTextStyles().textStyle12Black),
          Text("Balance: ${record.totalBalance!}", style: AppTextStyles().textStyle12Black),

        ],
      ),
    );
  }

  Color getLightRandomColor(int index) {
    final random = Random(index);
    return Color.fromARGB(
      255,
      190 + random.nextInt(40), // 190–229
      190 + random.nextInt(40),
      190 + random.nextInt(40),
    );
  }
  Widget profileWidget(String name, String role, String image) {
    return Container(
      padding: EdgeInsets.all(15.0),
      color: Colors.white,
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

  Widget reportList(BuildContext buildContext) {
    return Container(
      padding: EdgeInsets.only(top: 15.0, bottom: 15.0),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 15.0, right: 15.0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Recent Leave Requests",
                    style: AppTextStyles().textStyle12BlackBold,
                  ),
                ),
                Text("View All", style: AppTextStyles().textStyle12Black),
              ],
            ),
          ),
          SizedBox(height: 10.0),
          Obx(() {
            if (leaveReportController.isEmployeeLoading.value) {
              return Center(
                child: CircularProgressIndicator(color: AppColors().blueColor),
              );
            }

            final records = leaveReportController.leaveApplicationList;

            if (records.isEmpty) {
              return Center(
                child: Text(
                  "No data found!",
                  style: AppTextStyles().textStyle14Black,
                ),
              );
            }

            return ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.only(left: 15.0, right: 15.0),
              physics: const ScrollPhysics(),
              itemCount: records.length,
              itemBuilder: (context, index) {
                final record = records[index];
                return Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(height: 10.0),
                              Text(
                                record.leaveTypeName!,
                                style: AppTextStyles().textStyle12BlackBold,
                              ),
                              SizedBox(height: 5.0),
                              Text(
                isSameDate(formatDateString(record.fromDate!),formatDateString(record.toDate!))?
                formatDateString(record.fromDate!):
                                "${formatDateString(record.fromDate!)} to ${ formatDateString(record.toDate!)} (${formatLeaveDaysWithText(record.totalLeaveDays)})",
                                style: AppTextStyles().textStyle12Black,
                              ),
                              SizedBox(height: 5.0),
                              Text(record.reason!,
                                style: AppTextStyles().textStyle12Black,
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            record.approvalStatus!.isEmpty?
                            SizedBox():
                            Container(
                              decoration: boxDecoration(
                                radius: 10.0,
                                color: Colors.green.shade50,
                              ),
                              padding: EdgeInsets.only(
                                left: 10.0,
                                right: 10.0,
                                top: 5.0,
                                bottom: 5.0,
                              ),
                              margin: EdgeInsets.only(top: 10.0),
                              child: Text(
                                capitalizeFirst(record.approvalStatus!),
                                style: AppTextStyles().textStyle10Green,
                              ),
                            ),
                            SizedBox(height: 10.0),
                            isFutureDate(DateTime.parse(record.fromDate!))?
    Obx(() { return
    leaveReportController.cancelSelectIndex==index && leaveReportController.isCancelLoading.value?
    SizedBox(width: 20.0,height: 20.0,child: CircularProgressIndicator(color:Colors.blue),):
                            GestureDetector(
                                onTap: (){
                                  //print("LeaveApplication ${record.idLeaveApplication.toString()}");
                                  leaveReportController.setCancelSelectIndex(index);
                                  leaveReportController.showReasonDialog(record.idLeaveApplication.toString(),buildContext);
                                },
                                child:
                                Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.blue,
                                          Colors.blue.shade200,
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      borderRadius: BorderRadius.circular(25.0),
                                    ),
                                    margin: EdgeInsets.zero,
                                    padding: EdgeInsets.only(left: 10.0,right: 10.0,top: 5.0,bottom: 5.0),
                                    child:
                                    Text("Cancel Leave", style: AppTextStyles().textStyle10WhiteBold)));})
                                :SizedBox()
                          ],
                        )
                      ],
                    ),
                    SizedBox(height: 10.0),
                    Divider(height: 1, color: Colors.black12),
                  ],
                );
              },
            );
          }),
        ],
      ),
    );
  }
  bool isSameDate(String from, String to) {
    return from == to;
  }
  String formatLeaveDaysWithText(dynamic value) {
    if (value == null) return "";


    final double? days = double.tryParse(value.toString());
    if (days == null) return "";


// If exactly 1 or 1.0
    if (days == 1) {
      return "1 day";
    }


// Remove .0 if whole number
    final String displayValue =
    days % 1 == 0 ? days.toInt().toString() : days.toString();


    return "$displayValue days";
  }
  bool isFutureDate(DateTime? fromDate) {
    if (fromDate == null) return false;


    final today = DateTime.now();
    final todayDateOnly = DateTime(today.year, today.month, today.day);
    final fromDateOnly =
    DateTime(fromDate.year, fromDate.month, fromDate.day);


    return fromDateOnly.isAfter(todayDateOnly);
  }
}
