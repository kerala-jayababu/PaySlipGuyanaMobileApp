import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/leave_passage/controller/leave_passage_controller.dart';
import 'package:payslipguyana/components/leave_passage/data/repositories/leave_passage_repository.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/caps_first_letter.dart';

class LeavePassageScreen extends StatefulWidget {
  LeavePassageScreen({Key? key}) : super(key: key);
  @override
  State<LeavePassageScreen> createState() => _LeavePassageScreenState();
}

class _LeavePassageScreenState extends State<LeavePassageScreen> {

  final LeavePassageController leavePassageController = Get.put(
    LeavePassageController(LeavePassageRepository()),
  );
  @override
  void dispose() {
    super.dispose();
  }
  @override
  void initState() {
    super.initState();
    leavePassageController.fetchPassageList(context);
  }
  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;

    return Padding(
      padding: EdgeInsets.only(
        top: topPadding,
        left: 15.0,
        right: 15.0,
        bottom: 15.0,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 20.0),
    Obx(() {
    return leavePassageController.passageList.isNotEmpty?
    SizedBox():
    Row(
              children: [
                GestureDetector(
                  onTap: () {
                    FocusScope.of(context).requestFocus(FocusNode());
                     context.go( "/$routeDashboard/$routeLeavePassage/$routeAddLeavePassage");
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors().blueColor, AppColors().blueColor2],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: EdgeInsets.only(
                      left: 30.0,
                      right: 30.0,
                      top: 10.0,
                      bottom: 10.0,
                    ),
                    child: Text(
                      "Request",
                      style: AppTextStyles().textStyle14WhiteBold,
                    ),
                  ),
                ),
              ],
            );}),
            SizedBox(height: 20.0),
            Obx(() {
              if (leavePassageController.isPassageLoading .value) {
                return Center(child: CircularProgressIndicator(color: AppColors().blueColor));
              }

              final records = leavePassageController.passageList;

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
                padding: EdgeInsets.zero,
                physics: const ScrollPhysics(),
                itemCount: records.length,
                itemBuilder: (context, index) {
                  final record = records[index];
                  return /*GestureDetector(
                onTap: ()=>context.go("/$routeDashboard/$routeAttendanceReport/$attendanceDetail"),
                child:*/ Container(
                    decoration: boxDecorationBorder(
                      borderColor: Colors.black12,
                      color: Colors.white,
                      radius: 10.0,
                    ),
                    padding:  record.approvalStatus=="APPROVED"?EdgeInsets.all(15.0):EdgeInsets.only(left: 15.0, bottom: 5.0, top: 5.0),
                    margin: EdgeInsets.only(bottom: 10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                record.salaryMonthText!,
                                style: AppTextStyles().textStyle12BlackBold,
                              ),
                              SizedBox(width: 5.0),
                              Text(
                                  record.remarks!,
                               // "Amount : \$${record.remarks!}",
                                style: AppTextStyles().textStyle12Black,
                              ),
                            ],
                          ),
                        ),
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
                          child: Text(
                            capitalizeFirst(record.approvalStatus ?? ""),
                            style: AppTextStyles().textStyle12Green,
                          ),
                        ),
                        record.approvalStatus!="APPROVED"?
                        IconButton(
                          onPressed: () {
                            context.go( "/$routeDashboard/$routeLeavePassage/$routeEditLeavePassage?leavePassageID=${record.idLeavePassage.toString()}&idSalaryMonth=${record.idSalaryMonth.toString()}", extra: record);
                          },
                          icon: Icon(
                            Icons.edit,
                            color: Colors.black,
                            size: 20.0,
                          ),
                        ):SizedBox(),
                      ],
                    ),
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
