import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/add_overtime_transaction/controller/add_overtime_controller.dart';
import 'package:payslipguyana/components/add_overtime_transaction/data/repositories/add_overtime_repository.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';

class AddOvertimeScreen extends StatefulWidget {
  AddOvertimeScreen({required this.date, required this.startTime, Key? key})
    : super(key: key);
  String date;
  String startTime;

  @override
  State<AddOvertimeScreen> createState() => _AddOvertimeScreenState();
}

class _AddOvertimeScreenState extends State<AddOvertimeScreen> {
  late final AddOverTimeController addOverTimeController = Get.put(
    AddOverTimeController(
      AddOvertimeRepository(),
      widget.date,
      widget.startTime,
    ),
  );

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    addOverTimeController.clearData();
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
            Text(
              "Start Date and Time",
              style: AppTextStyles().textStyle14Black54,
            ),
            SizedBox(height: 5.0),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      FocusScope.of(context).requestFocus(FocusNode());
                      addOverTimeController.pickDate(true, context);
                    },
                    child: Container(
                      decoration: boxDecoration(
                        color: Colors.grey.shade100,
                        radius: 10.0,
                      ),
                      padding: EdgeInsets.all(15.0),
                      child: Row(
                        children: [
                          Icon(
                            Icons.calendar_month,
                            color: Colors.black,
                            size: 20.0,
                          ),
                          SizedBox(width: 10.0),
                          Obx(() {
                            return Text(
                              addOverTimeController
                                      .selectedStartDateText
                                      .value
                                      .isEmpty
                                  ? "Select Date"
                                  : addOverTimeController
                                        .selectedStartDateText
                                        .value,
                              style: AppTextStyles().textStyle14Black54,
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.0),
                Expanded(
                  child: Obx(() {
                    return GestureDetector(
                      onTap: () {
                        FocusScope.of(context).requestFocus(FocusNode());
                        if (addOverTimeController.isStartTimeEnabled.value) {
                          addOverTimeController.pickTime(true, context);
                        }
                      },
                      child: Container(
                        decoration: boxDecoration(
                          color: Colors.grey.shade100,
                          radius: 10.0,
                        ),
                        padding: EdgeInsets.all(15.0),
                        child: Row(
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              color:
                                  addOverTimeController.isStartTimeEnabled.value
                                  ? Colors.black
                                  : Colors.black26,
                              size: 20.0,
                            ),
                            SizedBox(width: 10.0),
                            Text(
                              addOverTimeController
                                      .selectedStartTimeText
                                      .value
                                      .isEmpty
                                  ? "Select Time"
                                  : addOverTimeController
                                        .selectedStartTimeText
                                        .value,
                              style:
                                  addOverTimeController.isStartTimeEnabled.value
                                  ? AppTextStyles().textStyle14Black54
                                  : AppTextStyles().textStyleHint14,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
            SizedBox(height: 15.0),
            Text(
              "End Date and Time",
              style: AppTextStyles().textStyle14Black54,
            ),
            SizedBox(height: 5.0),
            Row(
              children: [
                Expanded(
                  child: Obx(() {
                    return GestureDetector(
                      onTap: () {
                        FocusScope.of(context).requestFocus(FocusNode());
                        if (addOverTimeController.isEndDateEnabled.value) {
                          addOverTimeController.pickDate(false, context);
                        }
                      },
                      child: Container(
                        decoration: boxDecoration(
                          color: Colors.grey.shade100,
                          radius: 10.0,
                        ),
                        padding: EdgeInsets.all(15.0),
                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_month,
                              color:
                                  addOverTimeController.isEndDateEnabled.value
                                  ? Colors.black
                                  : Colors.black26,
                              size: 20.0,
                            ),
                            SizedBox(width: 10.0),
                            Text(
                              addOverTimeController
                                      .selectedEndDateText
                                      .value
                                      .isEmpty
                                  ? "Select Date"
                                  : addOverTimeController
                                        .selectedEndDateText
                                        .value,
                              style:
                                  addOverTimeController.isEndDateEnabled.value
                                  ? AppTextStyles().textStyle14Black54
                                  : AppTextStyles().textStyleHint14,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(width: 10.0),
                Expanded(
                  child: Obx(() {
                    return GestureDetector(
                      onTap: () {
                        FocusScope.of(context).requestFocus(FocusNode());
                        if (addOverTimeController.isEndTimeEnabled.value) {
                          addOverTimeController.pickTime(false, context);
                        }
                      },
                      child: Container(
                        decoration: boxDecoration(
                          color: Colors.grey.shade100,
                          radius: 10.0,
                        ),
                        padding: EdgeInsets.all(15.0),
                        child: Row(
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              color:
                                  addOverTimeController.isEndDateEnabled.value
                                  ? Colors.black
                                  : Colors.black26,
                              size: 20.0,
                            ),
                            SizedBox(width: 10.0),
                            Text(
                              addOverTimeController
                                      .selectedEndTimeText
                                      .value
                                      .isEmpty
                                  ? "Select Time"
                                  : addOverTimeController
                                        .selectedEndTimeText
                                        .value,
                              style:
                                  addOverTimeController.isEndTimeEnabled.value
                                  ? AppTextStyles().textStyle14Black54
                                  : AppTextStyles().textStyleHint14,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
            SizedBox(height: 15.0),
            Container(
              decoration: boxDecoration(
                color: Colors.blue.shade50,
                radius: 10.0,
              ),
              padding: EdgeInsets.all(15.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Calculated Duration",
                      style: AppTextStyles().textStyle14Black54,
                    ),
                  ),
                  Obx(() {
                    return Text(
                      addOverTimeController.durationText.value,
                      style: AppTextStyles().textStyle14BlackBold,
                    );
                  }),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            Text("Attachments", style: AppTextStyles().textStyle14Black54),
            SizedBox(height: 10.0),

            Obx(() {
              if (addOverTimeController.isPicking.value) {
                return CircularProgressIndicator(color: AppColors().blueColor);
              }

              return GestureDetector(
                onTap: () {
                  FocusScope.of(context).requestFocus(FocusNode());
                  addOverTimeController.pickFile(
                    context,
                    fileType: FileType.custom,
                    allowedExtensions: ['pdf', 'jpg', 'png'],
                  );
                },
                child: Container(
                  decoration: boxDecoration(
                    color: Colors.grey.shade100,
                    radius: 10.0,
                  ),
                  padding: EdgeInsets.all(15.0),
                  child: Row(
                    children: [
                      Icon(Icons.upload, color: Colors.black54, size: 20.0),
                      SizedBox(width: 10.0),
                      Expanded(
                        child: Obx(() {
                          return Text(
                            addOverTimeController.fileName.value.isEmpty
                                ? "Upload File"
                                : addOverTimeController.fileName.value,
                            style: AppTextStyles().textStyle14Black54,
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              );
            }),
            SizedBox(height: 15.0),
            Text(
              "Reason for overtime",
              style: AppTextStyles().textStyle14Black54,
            ),
            SizedBox(height: 10.0),
            customTextField(
              controller: addOverTimeController.reasonController,
              isIconVisible: false,
              isEnable: true,
              maxLine: 4,
              maxLength: 200,
              hintText: "",
              onChanged: (val) {
                addOverTimeController.reasonText.value = val;
              },
              validator: (value) {
                return null;
              },
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.multiline,
              icon: Icons.email_outlined,
            ),
            SizedBox(height: 15.0),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    FocusScope.of(context).requestFocus(FocusNode());
                    context.go("/$routeDashboard/$routeOvertimeTransaction");
                  },
                  child: Container(
                    decoration: boxDecorationBorder(
                      radius: 8.0,
                      borderColor: Colors.black12,
                      color: AppColors().bgWhiteColor,
                    ),
                    padding: EdgeInsets.only(
                      left: 30.0,
                      right: 30.0,
                      top: 6.0,
                      bottom: 6.0,
                    ),
                    child: Text(
                      "Close",
                      style: AppTextStyles().textStyle14Black,
                    ),
                  ),
                ),
                SizedBox(width: 5.0),
                Obx(() {
                  return !addOverTimeController.isSubmitEnabled.value
                      ? Container(
                          decoration: boxDecoration(
                            color: Colors.grey.shade100,
                            radius: 8.0,
                          ),
                          padding: EdgeInsets.only(
                            left: 30.0,
                            right: 30.0,
                            top: 6.0,
                            bottom: 6.0,
                          ),
                          child: Text(
                            "Submit",
                            style: AppTextStyles().textStyle14Black54,
                          ),
                          // ),
                        )
                      : addOverTimeController.isLoading.value
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(
                              color: AppColors().blueColor,
                            ),
                          ],
                        )
                      : GestureDetector(
                          onTap: () {
                            FocusScope.of(context).requestFocus(FocusNode());
                            addOverTimeController.submitOvertimeTransaction(
                              context,
                            );
                          },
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
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            padding: EdgeInsets.only(
                              left: 30.0,
                              right: 30.0,
                              top: 6.0,
                              bottom: 6.0,
                            ),
                            child: Text(
                              "Submit",
                              style: AppTextStyles().textStyle14WhiteBold,
                            ),
                            // ),
                          ),
                        );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
