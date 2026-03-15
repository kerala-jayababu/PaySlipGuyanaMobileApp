import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/attendance_report/controller/attendance_controller.dart';
import 'package:payslipguyana/components/attendance_report/data/repositories/attendance_repository.dart';
import 'package:payslipguyana/components/widgets/button.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'dart:math';

import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/caps_first_letter.dart';
import 'package:payslipguyana/utils/format_date.dart';

class AttendanceReportScreenView extends StatefulWidget {
  AttendanceReportScreenView({Key? key}) : super(key: key);

  @override
  State<AttendanceReportScreenView> createState() =>
      _AttendanceReportScreenState();
}

class _AttendanceReportScreenState extends State<AttendanceReportScreenView> {
  final AttendanceController attendanceController = Get.put(
    AttendanceController(AttendanceRepository()),
    permanent: true,
  );

  @override
  void initState() {
    super.initState();
    //attendanceController.getTodayDate();
  }

  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;
    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            filterOption(context),
            /* Obx(() {
              return attendanceController.isLoading.value
                  ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: AppColors().BlueColor)
                ],
              )
                  :*/
            Padding(
              padding: EdgeInsets.all(15.0),
              child: customButton(
                context: context,
                buttonText: "Search Attendance",
                onButtonPress: () async {
                  FocusScope.of(context).requestFocus(FocusNode());
                  //  if (_formKey.currentState!.validate()) {
                  attendanceController.fetchAttendance();
                  //  }
                },
              ),
            ), //;}),
            Obx(() {
              if (attendanceController.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors().blueColor,
                  ),
                );
              }

              final records = attendanceController.attendanceList;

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
                  final bgColor = getIndicatorColor(record.statusDetails!);
                  return isSunday(record.attendanceDate!.toString())
                      ? Container(
                          decoration: boxDecoration(
                            color: Colors.red,
                            radius: 10.0,
                          ),
                          padding: EdgeInsets.only(left: 5.0),
                          margin: EdgeInsets.only(bottom: 15.0),
                          child: Container(
                            decoration: boxDecorationBorder(
                              borderColor: Colors.black12,
                              color: Colors.white,
                              radius: 10.0,
                            ),
                            padding: EdgeInsets.all(15.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      formatAttendanceDate(
                                        record.attendanceDate!,
                                        true,
                                      ),
                                      style:
                                          AppTextStyles().textStyle12BlackBold,
                                    ),
                                    SizedBox(width: 5.0),
                                    Text(
                                      formatAttendanceDate(
                                        record.attendanceDate!,
                                        false,
                                      ),
                                      style: AppTextStyles().textStyle12Black,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10.0),
                                Text(
                                  "Public Holiday",
                                  style: AppTextStyles().textStyle12Red,
                                ),
                              ],
                            ),
                          ),
                        ): record.regularDayType== "PUBLICHOLIDAY" || record.regularDayType== "HOLIDAY"?
                  Container(
                    decoration: boxDecoration(
                      color: Colors.red,
                      radius: 10.0,
                    ),
                    padding: EdgeInsets.only(left: 5.0),
                    margin: EdgeInsets.only(bottom: 15.0),
                    child: Container(
                      decoration: boxDecorationBorder(
                        borderColor: Colors.black12,
                        color: Colors.white,
                        radius: 10.0,
                      ),
                      padding: EdgeInsets.all(15.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                formatAttendanceDate(
                                  record.attendanceDate!,
                                  true,
                                ),
                                style:
                                AppTextStyles().textStyle12BlackBold,
                              ),
                              SizedBox(width: 5.0),
                              Text(
                                formatAttendanceDate(
                                  record.attendanceDate!,
                                  false,
                                ),
                                style: AppTextStyles().textStyle12Black,
                              ),
                            ],
                          ),
                          SizedBox(height: 10.0),
                          Text(
                            capitalizeFirst(
                              record.regularDayType ?? "",
                            ),
                            style: AppTextStyles().textStyle12Red,
                          ),
                        ],
                      ),
                    ),
                  )
                      : GestureDetector(
                          onTap: () {
                            FocusScope.of(context).requestFocus(FocusNode());
                            if (record.statusDetails!.contains(
                                  "Unauthorized",
                                ) ||
                                record.statusDetails!.contains("Authorized")) {
                            } else {
                              context.go(
                                "/$routeDashboard/$routeAttendanceReport/$routeAttendanceDetail?filterDate=${formatAttendanceDate(record.attendanceDate!, true)}&date=${record.attendanceDate}&lastOutTime=${record.lastOutDateTime}&firstInTime=${record.firstInDateTime}&actualHours=${record.actualHoursText}&statusDetail=${record.statusDetails}&totalHours=${record.totalDurationHoursText}&employeeID=${record.idEmployee.toString()}&expectedInTime=${record.expectedInDateTime.toString()}&expectedOutTime=${record.expectedOutDateTime.toString()}",
                              );
                            }
                          },
                          child: Container(
                            decoration: boxDecoration(
                              color: bgColor,
                              radius: 10.0,
                            ),
                            padding: EdgeInsets.only(left: 5.0),
                            margin: EdgeInsets.only(bottom: 15.0),
                            child: Container(
                              decoration: boxDecorationBorder(
                                borderColor: Colors.black12,
                                color: Colors.white,
                                radius: 10.0,
                              ),
                              padding: EdgeInsets.all(15.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        formatAttendanceDate(
                                          record.attendanceDate!,
                                          true,
                                        ),
                                        style: AppTextStyles()
                                            .textStyle12BlackBold,
                                      ),
                                      SizedBox(width: 5.0),
                                      Text(
                                        formatAttendanceDate(
                                          record.attendanceDate!,
                                          false,
                                        ),
                                        style: AppTextStyles().textStyle12Black,
                                      ),
                                      Spacer(),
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
                                          capitalizeFirst(
                                            record.regularDayType ?? "",
                                          ),
                                          style:
                                              AppTextStyles().textStyle10Green,
                                        ),
                                      ),
                                    ],
                                  ),
                                  record.statusDetails!.contains("Unauthorized")
                                      ? Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                record.statusDetails!,
                                                style: AppTextStyles()
                                                    .textStyle12Red,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () => context.go(
                                                "/$routeDashboard/$routeAttendanceReport/$routeApplyLeave2?selectedToDate=${record.attendanceDate}&selectedFromDate=${record.attendanceDate}",
                                              ),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  gradient: LinearGradient(
                                                    colors: [
                                                      AppColors().blueColor,
                                                      AppColors().blueColor2,
                                                    ],
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        8.0,
                                                      ),
                                                ),
                                                margin: EdgeInsets.only(
                                                  top: 10.0,
                                                ),
                                                padding: EdgeInsets.only(
                                                  left: 15.0,
                                                  right: 15.0,
                                                  top: 5.0,
                                                  bottom: 5.0,
                                                ),
                                                child: Text(
                                                  "Apply Leave",
                                                  style: AppTextStyles()
                                                      .textStyle10WhiteBold,
                                                ),
                                              ),
                                            ),
                                          ],
                                        )
                                      : record.statusDetails!.contains(
                                          "Authorized",
                                        )
                                      ? Text(
                                          record.statusDetails!,
                                          style:
                                              AppTextStyles().textStyle12Green,
                                        )
                                      : SizedBox(),
                                  SizedBox(height: 10.0),
                                  record.statusDetails!.contains(
                                            "Unauthorized",
                                          ) ||
                                          record.statusDetails!.contains(
                                            "Authorized",
                                          )
                                      ? SizedBox()
                                      : Row(
                                          children: [
                                            Icon(
                                              Icons.login,
                                              size: 20.0,
                                              color: Colors.blue,
                                            ),
                                            SizedBox(width: 10.0),
                                            Expanded(
                                              flex: 1,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "First In",
                                                    style: AppTextStyles()
                                                        .textStyle12Black54,
                                                  ),
                                                  Text(
                                                    formatTimeFromApi(
                                                      record.firstInDateTime!,
                                                    ),
                                                    style: AppTextStyles()
                                                        .textStyle12BlackBold,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Icon(
                                              Icons.logout,
                                              size: 20.0,
                                              color: Colors.red,
                                            ),
                                            SizedBox(width: 10.0),
                                            Expanded(
                                              flex: 1,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Last Out",
                                                    style: AppTextStyles()
                                                        .textStyle12Black54,
                                                  ),
                                                  Text(
                                                    formatTimeFromApi(
                                                      record.lastOutDateTime!,
                                                    ),
                                                    style: AppTextStyles()
                                                        .textStyle12BlackBold,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                  record.statusDetails!.contains(
                                            "Unauthorized",
                                          ) ||
                                          record.statusDetails!.contains(
                                            "Authorized",
                                          )
                                      ? SizedBox()
                                      : SizedBox(height: 10.0),
                                  record.statusDetails!.contains(
                                            "Unauthorized",
                                          ) ||
                                          record.statusDetails!.contains(
                                            "Authorized",
                                          )
                                      ? SizedBox()
                                      : Row(
                                          children: [
                                            Icon(
                                              Icons.access_time,
                                              size: 15.0,
                                              color: Colors.black,
                                            ),
                                            SizedBox(width: 5.0),
                                            Text(
                                              "Working Hours : ",
                                              style: AppTextStyles()
                                                  .textStyle12Black54,
                                            ),
                                            Text(
                                              record.actualHoursText!,
                                              style: AppTextStyles()
                                                  .textStyle12Green,
                                            ),
                                          ],
                                        ),
                                ],
                              ),
                            ),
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

  Widget filterOption(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 15.0, right: 15.0, top: 15.0),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "From Date",
                  textAlign: TextAlign.center,
                  style: AppTextStyles().textStyle13Black54,
                ),
                SizedBox(height: 10.0),
                GetBuilder<AttendanceController>(
                  builder: (controller) {
                    return InkWell(
                      onTap: () {
                        FocusScope.of(context).requestFocus(FocusNode());
                        controller.pickFromDate(context);
                      },
                      child: customTextField(
                        controller: controller.fromDateController,
                        isIconVisible: true,
                        isEnable: false,
                        maxLength: 50,
                        hintText: "",
                        onChanged: (val) {},
                        validator: (val) {
                          return null;
                        },
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.number,
                        icon: Icons.calendar_month,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          SizedBox(width: 15.0),
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "To Date",
                  textAlign: TextAlign.center,
                  style: AppTextStyles().textStyle13Black54,
                ),
                SizedBox(height: 10.0),
                GetBuilder<AttendanceController>(
                  builder: (controller) {
                    return InkWell(
                      onTap: () {
                        FocusScope.of(context).requestFocus(FocusNode());
                        controller.pickToDate(context);
                      },
                      child: customTextField(
                        controller: controller.toDateController,
                        isIconVisible: true,
                        isEnable: false,
                        maxLength: 50,
                        hintText: "",
                        onChanged: (val) {},
                        validator: (val) {
                          return null;
                        },
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.number,
                        icon: Icons.calendar_month,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String formatTimeFromApi(String dateTime) {
    try {
      if (dateTime == null || dateTime.isEmpty) {
        return "--";
      }
      final DateTime parsed = DateTime.parse(dateTime);
      return DateFormat('hh:mm a').format(parsed);
    } catch (e) {
      return "--";
    }
  }

  bool isSunday(String dateTime) {
    final DateTime parsed = DateTime.parse(dateTime);
    return parsed.weekday == DateTime.sunday;
  }

  String formatAttendanceDate(String dateTime, bool isDay) {
    final DateTime parsed = DateTime.parse(dateTime);
    final String dayName = DateFormat('EEEE').format(parsed); // Monday
    final String formattedDate = formatDate(dateTime);

    if (isDay) {
      return "$dayName";
    } else {
      return "[ $formattedDate ]";
    }
  }

  Color getIndicatorColor(String status) {
    if (status == "Unauthorized Absence" ||
        status == "Holiday" ||
        status == "Public Holiday") {
      return Colors.red;
    } else {
      return Colors.blue;
    }
  }
}
