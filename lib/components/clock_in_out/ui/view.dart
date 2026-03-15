import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/clock_in_out/controller/clockin_out_controller.dart';
import 'package:payslipguyana/components/clock_in_out/data/models/bank_model.dart';
import 'package:payslipguyana/components/clock_in_out/data/repositories/clockin_out_repository.dart';
import 'package:payslipguyana/components/widgets/button.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/format_date.dart';

class ClockInOutScreenView extends StatefulWidget {
  ClockInOutScreenView({Key? key}) : super(key: key);

  @override
  State<ClockInOutScreenView> createState() => _ClockInOutScreenViewState();
}

class _ClockInOutScreenViewState extends State<ClockInOutScreenView> {
  final ClockInOutController clockInOutController = Get.put(
    ClockInOutController(ClockInOutRepository()),
  );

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
                  CircularProgressIndicator(color: AppColors().blueColor)
                ],
              )
                  :*/
            Padding(
              padding: EdgeInsets.all(15.0),
              child: customButton(
                context: context,
                buttonText: "Search Clock In & Out",
                onButtonPress: () async {
                  FocusScope.of(context).requestFocus(FocusNode());
                  //  if (_formKey.currentState!.validate()) {
                  clockInOutController.fetchCheckInCheckOut(context);
                  //  }
                },
              ),
            ), //;}),
            Obx(() {
              if (clockInOutController.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors().blueColor,
                  ),
                );
              }

              final records = clockInOutController.checkList;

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
                  return record.clockDetails!.isNotEmpty
                      ? /*record.clockDetails!.length == 1
                            ? Container(
                                decoration: boxDecorationBorder(
                                  borderColor: Colors.black12,
                                  color: Colors.white,
                                  radius: 10.0,
                                ),
                                padding: EdgeInsets.all(15.0),
                                margin: EdgeInsets.only(bottom: 10.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Icon(
                                          Icons.access_time_sharp,
                                          size: 20.0,
                                          color: Colors.black,
                                        ),
                                        SizedBox(width: 10.0),
                                        Expanded(
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                formatAttendanceDate(
                                                  record.clockDate!,
                                                  true,
                                                ),
                                                style: AppTextStyles()
                                                    .textStyle12BlackBold,
                                              ),
                                              SizedBox(width: 5.0),
                                              Text(
                                                formatAttendanceDate(
                                                  record.clockDate!,
                                                  false,
                                                ),
                                                style: AppTextStyles()
                                                    .textStyle12Black,
                                              ),
                                            ],
                                          ),
                                        ),
                                        record
                                                .clockDetails![0]
                                                .totalInHoursText!
                                                .isEmpty
                                            ? GestureDetector(
                                                onTap: () => context.go(
                                                  "/$routeDashboard/$routeClockInOut/$routeAddCheckInCheckOut?missingType=${record.clockDetails![0].outTime!.isEmpty ? "OUT" : "IN"}&idClock=${record.clockDetails![0].idClockDetails}&date=${formatAttendanceDate(record.clockDate!, false)}",
                                                ),
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        AppColors().blueColor,
                                                        AppColors().blueColor2,
                                                      ],
                                                      begin: Alignment.topLeft,
                                                      end:
                                                          Alignment.bottomRight,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8.0,
                                                        ),
                                                  ),
                                                  padding: EdgeInsets.only(
                                                    left: 15.0,
                                                    right: 15.0,
                                                    top: 5.0,
                                                    bottom: 5.0,
                                                  ),
                                                  child: Text(
                                                    "Add",
                                                    style: AppTextStyles()
                                                        .textStyle10WhiteBold,
                                                  ),
                                                ),
                                              )
                                            : Container(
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
                                                  record
                                                      .clockDetails![0]
                                                      .totalInHoursText!
                                                      .toLowerCase(),
                                                  style: AppTextStyles()
                                                      .textStyle10Green,
                                                ),
                                              ),
                                      ],
                                    ),

                                    SizedBox(height: 10.0),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.all(8.0),
                                            decoration: boxDecoration(
                                              color: Colors.grey.shade100,
                                              radius: 8.0,
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "IN",
                                                  style: AppTextStyles()
                                                      .textStyle12Black54,
                                                ),
                                                SizedBox(width: 5.0),
                                                record
                                                        .clockDetails![0]
                                                        .inTime!
                                                        .isEmpty
                                                    ? Expanded(
                                                        child: GestureDetector(
                                                          onTap: () => context.go(
                                                            "/$routeDashboard/$routeClockInOut/$routeAddCheckInCheckOut?missingType=${record.clockDetails![0].outTime!.isEmpty ? "OUT" : "IN"}&idClock=${record.clockDetails![0].idClockDetails}&date=${formatAttendanceDate(record.clockDate!, false)}",
                                                          ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .start,
                                                            children: [
                                                              //Text("Missing", style: AppTextStyles().textStyle10RedBold),
                                                              Text(
                                                                "Add Missing",
                                                                style: AppTextStyles()
                                                                    .textStyle10RedUnderline,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      )
                                                    : Text(
                                                        formatAttendanceTime(
                                                          record
                                                              .clockDetails![0]
                                                              .inTime!,
                                                        ),
                                                        style: AppTextStyles()
                                                            .textStyle12BlackBold,
                                                      ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 15.0),
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.all(8.0),
                                            decoration: boxDecoration(
                                              color: Colors.grey.shade100,
                                              radius: 8.0,
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "OUT",
                                                  style: AppTextStyles()
                                                      .textStyle12Black54,
                                                ),
                                                SizedBox(width: 5.0),
                                                record
                                                        .clockDetails![0]
                                                        .outTime!
                                                        .isEmpty
                                                    ? Expanded(
                                                        child: GestureDetector(
                                                          onTap: () => context.go(
                                                            "/$routeDashboard/$routeClockInOut/$routeAddCheckInCheckOut?missingType=${record.clockDetails![0].outTime!.isEmpty ? "OUT" : "IN"}&idClock=${record.clockDetails![0].idClockDetails}&date=${formatAttendanceDate(record.clockDate!, false)}",
                                                          ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .start,
                                                            children: [
                                                              //Text("Missing", style: AppTextStyles().textStyle10RedBold),
                                                              Text(
                                                                "Add Missing",
                                                                style: AppTextStyles()
                                                                    .textStyle10RedUnderline,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      )
                                                    : Text(
                                                        formatAttendanceTime(
                                                          record
                                                              .clockDetails![0]
                                                              .outTime!
                                                              .toString(),
                                                        ),
                                                        style: AppTextStyles()
                                                            .textStyle12BlackBold,
                                                      ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ), //),
                              )
                            : */Container(
                                decoration: boxDecorationBorder(
                                  borderColor: Colors.black12,
                                  color: Colors.white,
                                  radius: 10.0,
                                ),
                                padding: EdgeInsets.all(15.0),
                                margin: EdgeInsets.only(bottom: 10.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Icon(
                                          Icons.access_time_sharp,
                                          size: 20.0,
                                          color: Colors.black,
                                        ),
                                        SizedBox(width: 10.0),
                                        Expanded(
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                formatAttendanceDate(
                                                  record.clockDate!,
                                                  true,
                                                ),
                                                style: AppTextStyles()
                                                    .textStyle12BlackBold,
                                              ),
                                              SizedBox(width: 5.0),
                                              Text(
                                                formatAttendanceDate(
                                                  record.clockDate!,
                                                  false,
                                                ),
                                                style: AppTextStyles()
                                                    .textStyle12Black,
                                              ),
                                            ],
                                          ),
                                        ),
                                        /* record.clockDetails![0].totalInHoursText!.isEmpty?
                              GestureDetector(
                                  onTap: ()=>context.go("/$routeDashboard/$routeClockInOut/$routeAddCheckInCheckOut?missingType=${record.clockDetails![0].outTime!.isEmpty?"OUT":"IN"}&idClock=${record.clockDetails![0].idClockDetails}&date=${ formatAttendanceDate(record.clockDate!,false)}"),
                                  child:
                                  Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            AppColors().blueColor,
                                            AppColors().blueColor2,
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(8.0),
                                      ),
                                      padding: EdgeInsets.only(left: 15.0,right: 15.0,top: 5.0,bottom: 5.0),
                                      child:
                                      Text("Add", style: AppTextStyles().textStyle10WhiteBold))):
                                  SizedBox(),*/
                                      ],
                                    ),
                                    SizedBox(height: 10.0),
                                    Row(
                                      children: [
                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                            padding: EdgeInsets.all(5.0),
                                            decoration: boxDecoration(
                                              color: Colors.grey.shade100,
                                              radius: 5.0,
                                            ),
                                            child: Text(
                                              "IN",
                                              style: AppTextStyles()
                                                  .textStyle12Black,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 2.0),
                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                            padding: EdgeInsets.all(5.0),
                                            decoration: boxDecoration(
                                              color: Colors.grey.shade100,
                                              radius: 5.0,
                                            ),
                                            child: Text(
                                              "OUT",
                                              style: AppTextStyles()
                                                  .textStyle12Black,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 2.0),
                                        Expanded(
                                          flex: 3,
                                          child: Container(
                                            padding: EdgeInsets.all(5.0),
                                            decoration: boxDecoration(
                                              color: Colors.grey.shade100,
                                              radius: 5.0,
                                            ),
                                            child: Text(
                                              "Duration",
                                              style: AppTextStyles()
                                                  .textStyle12Black,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 2.0),
                                    ListView.builder(
                                      shrinkWrap: true,
                                      padding: EdgeInsets.zero,
                                      physics: const ScrollPhysics(),
                                      itemCount: record.clockDetails!.length,
                                      itemBuilder: (context, ind) {
                                        final recordData = record.clockDetails![ind];
                                        return Padding(
                                          padding: EdgeInsets.only(bottom: 2.0),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                flex: 2,
                                                child: Container(
                                                  padding: EdgeInsets.all(8.0),
                                                  decoration: boxDecoration(
                                                    color: Colors.grey.shade100,
                                                    radius: 5.0,
                                                  ),
                                                  child: recordData.inTime!.isEmpty ?GestureDetector(
                                                    behavior: HitTestBehavior.opaque,
                                                            onTap: () => context.go(
                                                              "/$routeDashboard/$routeClockInOut/$routeAddCheckInCheckOut?missingType=${recordData.outTime!.isEmpty ? "OUT" : "IN"}&idClock=${recordData.idClockDetails}&date=${formatAttendanceDate(record.clockDate!, false)}&inTime=${recordData.inTime}&outTime=${recordData.outTime}",
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              children: [
                                                                //Text("Missing", style: AppTextStyles().textStyle10RedBold),
                                                                Text(
                                                                  "Add Missing",
                                                                  style: AppTextStyles()
                                                                      .textStyle10RedUnderline,
                                                                ),
                                                              ],
                                                            ),
                                                        )
                                                      : Text(
                                                          formatAttendanceTime(
                                                            recordData.inTime!,
                                                          ),
                                                          style: AppTextStyles()
                                                              .textStyle12Black,
                                                        ),
                                                ),
                                              ),
                                              SizedBox(width: 2.0),
                                              Expanded(
                                                flex: 2,
                                                child: Container(
                                                  padding: EdgeInsets.all(8.0),
                                                  decoration: boxDecoration(
                                                    color: Colors.grey.shade100,
                                                    radius: 5.0,
                                                  ),
                                                  child:
                                                      recordData.outTime!.isEmpty
                                                      ? GestureDetector(
                                                        behavior: HitTestBehavior.opaque,
                                                            onTap: () => context.go(
                                                              "/$routeDashboard/$routeClockInOut/$routeAddCheckInCheckOut?missingType=${recordData.outTime!.isEmpty ? "OUT" : "IN"}&idClock=${recordData.idClockDetails}&date=${formatAttendanceDate(record.clockDate!, false)}&inTime=${recordData.inTime}&outTime=${recordData.outTime}",
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              children: [
                                                                //   Text("Missing", style: AppTextStyles().textStyle10RedBold),
                                                                Text(
                                                                  "Add Missing",
                                                                  style: AppTextStyles()
                                                                      .textStyle10RedUnderline,
                                                                ),
                                                              ],
                                                            ),
                                                          )
                                                      : Text(
                                                          formatAttendanceTime(
                                                            recordData.outTime!
                                                                .toString(),
                                                          ),
                                                          style: AppTextStyles()
                                                              .textStyle12Black,
                                                        ),
                                                ),
                                              ),
                                              SizedBox(width: 2.0),
                                              Expanded(
                                                flex: 3,
                                                child: Container(
                                                  padding: EdgeInsets.all(8.0),
                                                  decoration: boxDecoration(
                                                    color: Colors.grey.shade100,
                                                    radius: 5.0,
                                                  ),
                                                  child: Text(
                                                    recordData.totalInHoursText!,
                                                    style: AppTextStyles()
                                                        .textStyle12Black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    SizedBox(height: 10.0),
                                    record.clockDetails!.isNotEmpty
                                        ? Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              calculateTotalHoursText(record.clockDetails!).isEmpty?
                                                  SizedBox():
                                              Container(
                                                decoration: boxDecoration(
                                                  radius: 5.0,
                                                  color: Colors.green.shade50,
                                                ),
                                                alignment: Alignment.center,
                                                padding: EdgeInsets.only(
                                                  left: 15.0,
                                                  right: 15.0,
                                                  top: 10.0,
                                                  bottom: 10.0,
                                                ),
                                                child: Text("Total Duration :${calculateTotalHoursText(record.clockDetails!)}",
                                                  style: AppTextStyles()
                                                      .textStyle12Green,
                                                ),
                                              ),
                                            ],
                                          )
                                        : SizedBox(),
                                  ],
                                ),
                              )
                      : SizedBox();
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  String calculateTotalHoursText(List<ClockDetails> clockDetails) {
    int totalMinutes = 0;

    for (var item in clockDetails) {
      totalMinutes += (item.totalInminutes ?? 0).toInt();
    }

    int hours = totalMinutes ~/ 60;
    int minutes = totalMinutes % 60;

    // ⭐ both zero
    if (hours == 0 && minutes == 0) {
      return "";
    }

    if (hours == 0) {
      return "$minutes minutes";
    }

    if (minutes == 0) {
      return "$hours hours";
    }

    return "$hours hours $minutes minutes";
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
                InkWell(
                  onTap: () {
FocusScope.of(context).requestFocus(FocusNode());
                    clockInOutController.pickFromDate(context);
                  },
                  child: customTextField(
                    controller: clockInOutController.fromDateController,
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
                InkWell(
                  onTap: () {
FocusScope.of(context).requestFocus(FocusNode());
                    clockInOutController.pickToDate(context);
                  },
                  child: customTextField(
                    controller: clockInOutController.toDateController,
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String formatAttendanceDate(String dateTime, bool isDay) {
    final DateTime parsed = DateTime.parse(dateTime);
    final String dayName = DateFormat('EEEE').format(parsed); // Monday
    final String formattedDate = formatDate(dateTime);
    if (isDay) {
      return "$dayName";
    } else {
      return "$formattedDate";
    }
  }

  String formatAttendanceTime(String dateTime) {
    //print("dateTime $dateTime");

    final DateTime parsed = DateTime.parse(dateTime);

    return DateFormat('hh:mm a').format(parsed);
  }
}
