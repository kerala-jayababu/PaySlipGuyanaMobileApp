import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/edit_overtime_transaction/controller/edit_overtime_controller.dart';
import 'package:payslipguyana/components/edit_overtime_transaction/data/repositories/edit_overtime_repository.dart';
import 'package:payslipguyana/components/overtime_transaction/data/models/overtime_transaction_model.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/format_minutes_hours.dart';
import 'package:payslipguyana/utils/format_time.dart';

class EditOvertimeScreen extends StatefulWidget {
  EditOvertimeScreen({required this.overtimeTransactionData, Key? key})
    : super(key: key);
  OvertimeTransactionData overtimeTransactionData;

  @override
  State<EditOvertimeScreen> createState() => _EditOvertimeScreenState();
}

class _EditOvertimeScreenState extends State<EditOvertimeScreen> {
  EditOverTimeController editOverTimeController = Get.put(
    EditOverTimeController(EditOvertimeRepository()),
  );

  @override
  void initState() {
    super.initState();
    DateTime fromDate = DateTime.parse(
      widget.overtimeTransactionData.startDate!,
    );
    DateTime toDate = DateTime.parse(widget.overtimeTransactionData.endDate!);
    editOverTimeController.selectedStartDate = fromDate;
    editOverTimeController.selectedEndDate = toDate;
    editOverTimeController.selectedStartDateText.value = formatDate(widget.overtimeTransactionData.startDate!,);
    editOverTimeController.selectedEndDateText.value = formatDate(widget.overtimeTransactionData.endDate!);
    //print("startTime ${widget.overtimeTransactionData.startTime}");
    //print("endTime ${widget.overtimeTransactionData.endTime}");
    editOverTimeController.selectedStartTime = parseTimeOfDay(widget.overtimeTransactionData.startTime);
    editOverTimeController.selectedEndTime= parseTimeOfDay(widget.overtimeTransactionData.endTime!);
    editOverTimeController.selectedStartTimeText.value = formatTimeToAmPm(widget.overtimeTransactionData.startTime!);
    editOverTimeController.selectedEndTimeText.value =  formatTimeToAmPm(widget.overtimeTransactionData.endTime!);
    editOverTimeController.durationText.value =widget.overtimeTransactionData.durationInHours.toString();
    editOverTimeController.reasonController.text =widget.overtimeTransactionData.reasonForOvertime.toString();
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
                    onTap: () => editOverTimeController.pickDate(true, context),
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
                              editOverTimeController
                                      .selectedStartDateText
                                      .value
                                      .isEmpty
                                  ? "Select Date"
                                  : editOverTimeController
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
                  child: GestureDetector(
                    onTap: () => editOverTimeController.pickTime(true, context),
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
                            color: Colors.black,
                            size: 20.0,
                          ),
                          SizedBox(width: 10.0),
                          Obx(() {
                            return Text(
                              editOverTimeController
                                      .selectedStartTimeText
                                      .value
                                      .isEmpty
                                  ? "Select Time"
                                  : editOverTimeController
                                        .selectedStartTimeText
                                        .value,
                              style: AppTextStyles().textStyle14Black54,
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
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
                  child: GestureDetector(
                    onTap: () =>
                        editOverTimeController.pickDate(false, context),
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
                              editOverTimeController
                                      .selectedEndDateText
                                      .value
                                      .isEmpty
                                  ? "Select Date"
                                  : editOverTimeController
                                        .selectedEndDateText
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
                  child: GestureDetector(
                    onTap: () =>
                        editOverTimeController.pickTime(false, context),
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
                            color: Colors.black,
                            size: 20.0,
                          ),
                          SizedBox(width: 10.0),
                          Obx(() {
                            return Text(
                              editOverTimeController
                                      .selectedEndTimeText
                                      .value
                                      .isEmpty
                                  ? "Select Time"
                                  : editOverTimeController
                                        .selectedEndTimeText
                                        .value,
                              style: AppTextStyles().textStyle14Black54,
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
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
                      "Calculate Duration",
                      style: AppTextStyles().textStyle14Black54,
                    ),
                  ),
                  Obx(() {
                    return Text(
                      formatDecimalHours(editOverTimeController.durationText.value),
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
              if (editOverTimeController.isPicking.value) {
                return CircularProgressIndicator(color: AppColors().blueColor);
              }

              return GestureDetector(
                onTap: () {
                  editOverTimeController.pickFile(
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
                            editOverTimeController.fileName.value.isEmpty
                                ? "Upload File"
                                : editOverTimeController.fileName.value,
                            style: AppTextStyles().textStyle14Black54,
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              );
            }),
            /*SizedBox(height: 15.0),
            widget.overtimeTransactionData.attachmentBlob
          base64ImageWidget(
            base64: widget.overtimeTransactionData.attachmentBlob,
            height: 80.0,
          ),
            SizedBox(height: 15.0),*/
            SizedBox(height: 15.0),
            Text(
              "Reason for overtime",
              style: AppTextStyles().textStyle14Black54,
            ),
            SizedBox(height: 10.0),
            customTextField(
              controller: editOverTimeController.reasonController,
              isIconVisible: false,
              isEnable: true,
              maxLine: 4,
              maxLength: 200,
              hintText: "",
              onChanged: (val) {
                editOverTimeController.reasonText.value = val;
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
                  onTap: () => context.go("/$routeDashboard/$routeOvertimeTransaction"),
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
                  return !editOverTimeController.isSubmitEnabled.value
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
                      : editOverTimeController.isLoading.value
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
                            editOverTimeController.submitOvertimeTransaction(
                              widget.overtimeTransactionData.idOvertimeTransaction!,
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
