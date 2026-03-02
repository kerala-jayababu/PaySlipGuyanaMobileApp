import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/apply_leave/data/repositories/leave_repository.dart';
import 'package:payslipguyana/components/leave_report/data/models/leave_employee_model.dart';
import 'package:payslipguyana/components/update_leave/controller/update_leave_controller.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/size_config.dart';
import 'package:payslipguyana/utils/alert_dialog.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class UpdateLeaveScreen extends StatefulWidget {
  UpdateLeaveScreen({required this.leaveApplicationsModel, Key? key})
    : super(key: key);
  LeaveApplicationsEmployeeModel leaveApplicationsModel;

  @override
  State<UpdateLeaveScreen> createState() => _UpdateLeaveScreenState();
}

class _UpdateLeaveScreenState extends State<UpdateLeaveScreen> {
  UpdateLeaveController updateLeaveController = Get.put(UpdateLeaveController(LeaveRepository()));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      updateLeaveController.fetchWorkYears(widget.leaveApplicationsModel);
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemUiOverlayStyle(
      statusBarColor: AppColors().bgWhiteColor,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.dark,
    );
    final double topPadding = MediaQuery.of(context).padding.top;
    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          child: Obx(() {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 15.0),
                Padding(
                  padding: EdgeInsets.only(left: 15.0, right: 15.0),
                  child: Text(
                    "Select Year",
                    style: AppTextStyles().textStyle14Black54,
                  ),
                ),
                updateLeaveController.isYearLoading.value
                    ? Center(
                        child: CircularProgressIndicator(
                          color: AppColors().blueColor,
                        ),
                      )
                    : Row(
                        children: updateLeaveController.yearOptions.map((workYear) {
                          return Row(
                            children: [
                              Radio<int>(
                                value: workYear.idWorkYear!,
                                groupValue:
                                    updateLeaveController.selectedWorkYearId.value,
                                activeColor: Colors.blue,
                                //materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                onChanged: (value) {
                                  if (value != null) {
                                    FocusScope.of(context).unfocus();
                                    updateLeaveController.onYearSelected(workYear);
                                  }
                                },
                              ),
                              Text(
                                workYear.displayText ?? "",
                                style: AppTextStyles().textStyle14Black,
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                SizedBox(height: 5.0),
                Padding(
                  padding: EdgeInsets.only(left: 15.0, right: 15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Leave Type",
                        style: AppTextStyles().textStyle14Black54,
                      ),
                      SizedBox(height: 5.0),
                      updateLeaveController.isLoading.value
                          ? Center(
                              child: CircularProgressIndicator(
                                color: AppColors().blueColor,
                              ),
                            )
                          : updateLeaveController.leaveTypeList.isEmpty
                          ? Text(
                              "No leave configuration for the selected year",
                              style: AppTextStyles().textStyle14Red,
                            )
                          : DropdownButtonHideUnderline(
                              child: DropdownButton2<String>(
                                isExpanded: true,
                                hint: Text(
                                  "Select Leave Type",
                                  style: AppTextStyles().textStyle14Black,
                                ),
                                items: updateLeaveController.leaveTypeList
                                    .map(
                                      (detail) => DropdownMenuItem<String>(
                                        value: detail.idLeaveType?.toString(),
                                        child: Text(
                                          detail.leaveTypeName ?? "",
                                          style:
                                              AppTextStyles().textStyle14Black,
                                        ),
                                      ),
                                    )
                                    .toList(),
                                value:
                                    updateLeaveController.leaveTypeList.any(
                                      (e) =>
                                          e.idLeaveType?.toString() ==
                                          updateLeaveController
                                              .selectedLeaveTypeId
                                              .value,
                                    )
                                    ? updateLeaveController.selectedLeaveTypeId.value
                                    : null,
                                onChanged: (value) {
                                  FocusScope.of(context).unfocus();
                                  if (value == null) return;
                                  updateLeaveController.selectedLeaveTypeId.value =
                                      value;
                                  updateLeaveController.isHalfDay.value = false;
                                  updateLeaveController.setLeaveData();
                                },
                                buttonStyleData: ButtonStyleData(
                                  height: 50,
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5.0),
                                    color: Colors.grey.shade100,
                                  ),
                                ),
                                dropdownStyleData: DropdownStyleData(
                                  maxHeight: 300,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5.0),
                                    color: Colors.grey.shade100,
                                  ),
                                ),
                              ),
                            ),
                      SizedBox(height: 10.0),
                      Container(
                        decoration: boxDecoration(
                          color: Colors.grey.shade100,
                          radius: 5.0,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 4,
                              child: Text(
                                "Total Available",
                                textAlign: TextAlign.center,
                                style: AppTextStyles().textStyle14Black54,
                              ),
                            ),
                            SizedBox(width: 10.0),
                            Expanded(
                              flex: 2,
                              child: Obx(() {
                                return Container(
                                  decoration: boxDecoration(
                                    color: Colors.grey.shade300,
                                    radius: 5.0,
                                  ),
                                  padding: EdgeInsets.all(10.0),
                                  child: Text(
                                    "${updateLeaveController.totalAllocatedDays.value} ${updateLeaveController.totalAllocatedDays.value.isEmpty ? "" : "Days"}",
                                    textAlign: TextAlign.center,
                                    style: AppTextStyles().textStyle14BlackBold,
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.0),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: boxDecoration(
                                color: Colors.grey.shade100,
                                radius: 5.0,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      "Used",
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles().textStyle14Black54,
                                    ),
                                  ),
                                  SizedBox(width: 10.0),
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      decoration: boxDecoration(
                                        color: Colors.blue,
                                        radius: 5.0,
                                      ),
                                      padding: EdgeInsets.all(10.0),
                                      child: Text(
                                        updateLeaveController.usedLeaveDays.value,
                                        textAlign: TextAlign.center,
                                        style: AppTextStyles()
                                            .textStyle14WhiteBold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 10.0),
                          Expanded(
                            child: Container(
                              decoration: boxDecoration(
                                color: Colors.grey.shade100,
                                radius: 5.0,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      "Balance",
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles().textStyle14Black54,
                                    ),
                                  ),
                                  SizedBox(width: 10.0),
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      decoration: boxDecoration(
                                        color: Colors.green,
                                        radius: 5.0,
                                      ),
                                      padding: EdgeInsets.all(10.0),
                                      child: Text(
                                        updateLeaveController.balanceLeaveDays.value,
                                        textAlign: TextAlign.center,
                                        style: AppTextStyles()
                                            .textStyle14WhiteBold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15.0),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              "Date From",
                              style: AppTextStyles().textStyle14Black54,
                            ),
                          ),
                          SizedBox(width: 10.0),
                          Expanded(
                            child: Text(
                              "Date To",
                              style: AppTextStyles().textStyle14Black54,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5.0),
                      Row(
                        children: [
                          // FROM DATE
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                FocusScope.of(context).unfocus();

                                if (updateLeaveController.yearOptions.isEmpty) {
                                  showSnackBar(
                                    bgColor: Colors.red,
                                    message:
                                        "No leave configuration for the selected year",
                                    context: context,
                                  );
                                  return;
                                }
                                updateLeaveController.pickDate(true, context);
                              },
                              child: Container(
                                decoration: boxDecoration(
                                  color: Colors.grey.shade100,
                                  radius: 5.0,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 15.0,
                                  horizontal: 5.0,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.calendar_month,
                                      color: Colors.black54,
                                      size: 20.0,
                                    ),
                                    const SizedBox(width: 5.0),
                                    Text(
                                      updateLeaveController
                                          .selectedFromDateText
                                          .value,
                                      style: AppTextStyles().textStyle14Black54,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 10.0),

                          // TO DATE
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                FocusScope.of(context).unfocus();

                                if (updateLeaveController.yearOptions.isEmpty) {
                                  showSnackBar(
                                    bgColor: Colors.red,
                                    message:
                                        "No leave configuration for the selected year",
                                    context: context,
                                  );
                                  return;
                                }

                                updateLeaveController.pickDate(false, context);
                              },
                              child: Container(
                                decoration: boxDecoration(
                                  color: Colors.grey.shade100,
                                  radius: 5.0,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 15.0,
                                  horizontal: 5.0,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.calendar_month,
                                      color: Colors.black54,
                                      size: 20.0,
                                    ),
                                    const SizedBox(width: 5.0),
                                    Text(
                                      updateLeaveController.selectedToDateText.value,
                                      style: AppTextStyles().textStyle14Black54,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Obx(() {
                        final leave = updateLeaveController.selectedLeaveType.value;
                        if (leave == null || leave.allowHalfDay != true) {
                          return const SizedBox(height: 10.0);
                        } else if (updateLeaveController.isSameDate()) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Checkbox(
                                    value: updateLeaveController.isHalfDay.value,
                                    activeColor: Colors.blue,
                                    onChanged: (value) {
                                      updateLeaveController.isHalfDay.value =
                                          value ?? false;
                                      if (value!) {
                                        if (updateLeaveController.isSameDate() &&
                                            updateLeaveController
                                                    .totalLeaveDays
                                                    .value !=
                                                0.0 &&
                                            updateLeaveController
                                                    .totalLeaveDays
                                                    .value !=
                                                "0") {
                                          updateLeaveController.minusHalfDay();
                                        }
                                      } else {
                                        updateLeaveController.totalLeaveDays.value =
                                            double.parse(
                                              updateLeaveController
                                                  .totalLeaveDaysBackup
                                                  .value,
                                            );
                                      }
                                    },
                                  ),
                                  Text(
                                    "Half Day",
                                    style: AppTextStyles().textStyle14Black,
                                  ),
                                ],
                              ),
                              updateLeaveController.isHalfDay.value
                                  ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Radio<String>(
                                          value: "F",
                                          activeColor: Colors.blue,
                                          groupValue: updateLeaveController
                                              .selectedHalfDayType
                                              .value,
                                          onChanged: (value) {
                                            FocusScope.of(
                                              context,
                                            ).requestFocus(FocusNode());
                                            updateLeaveController
                                                    .selectedHalfDayType
                                                    .value =
                                                value!;
                                          },
                                        ),
                                        Text(
                                          "First Half",
                                          style:
                                              AppTextStyles().textStyle14Black,
                                        ),
                                        Radio<String>(
                                          value: "S",
                                          groupValue: updateLeaveController
                                              .selectedHalfDayType
                                              .value,
                                          activeColor: Colors.blue,
                                          onChanged: (value) {
                                            FocusScope.of(
                                              context,
                                            ).requestFocus(FocusNode());

                                            updateLeaveController
                                                    .selectedHalfDayType
                                                    .value =
                                                value!;
                                          },
                                        ),
                                        Text(
                                          "Second Half",
                                          style:
                                              AppTextStyles().textStyle14Black,
                                        ),
                                      ],
                                    )
                                  : SizedBox(),
                            ],
                          );
                        } else {
                          return const SizedBox(height: 10.0);
                        }
                      }),
                      Text(
                        "No. of Days",
                        style: AppTextStyles().textStyle14Black54,
                      ),
                      SizedBox(height: 5.0),
                      updateLeaveController.isCalculating.value
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircularProgressIndicator(
                                  color: AppColors().blueColor,
                                ),
                              ],
                            )
                          : Container(
                              decoration: boxDecoration(
                                color: Colors.grey.shade100,
                                radius: 5.0,
                              ),
                              width: SizeConfig.getDeviceWidth(context),
                              padding: EdgeInsets.all(15.0),
                              child: Text(
                                updateLeaveController.totalLeaveDays.value==0.0?
                                "":
                                updateLeaveController.totalLeaveDays.value.toString(),
                                style: AppTextStyles().textStyle14Black,
                              ),
                            ),
                      SizedBox(height: 10.0),
                      Text(
                        "Reason for leave",
                        style: AppTextStyles().textStyle14Black54,
                      ),
                      SizedBox(height: 10.0),
                      customTextField(
                        controller: updateLeaveController.reasonController,
                        isIconVisible: false,
                        isEnable: true,
                        maxLine: 4,
                        maxLength: 200,
                        hintText: "",
                        onChanged: (val) {
                          updateLeaveController.reasonText.value = val;
                        },
                        validator: (value) {
                          return null;
                        },
                        textInputAction: TextInputAction.done,
                        keyboardType: TextInputType.multiline,
                        icon: Icons.email_outlined,
                      ),
                      updateLeaveController.requiresDocument.value &&
                              (updateLeaveController.totalLeaveDays.value >
                                  updateLeaveController
                                      .documentRequiredAfterDays
                                      .value)
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(height: 15.0),
                                Text(
                                  "Attachments",
                                  style: AppTextStyles().textStyle14Black54,
                                ),
                                SizedBox(height: 10.0),
                                updateLeaveController.isPicking.value
                                    ? CircularProgressIndicator(
                                        color: AppColors().blueColor,
                                      )
                                    : GestureDetector(
                                        onTap: () {
                                          FocusScope.of(
                                            context,
                                          ).requestFocus(FocusNode());
                                          updateLeaveController.pickFile(
                                            context,
                                            fileType: FileType.custom,
                                            allowedExtensions: [
                                              'pdf',
                                              'jpg',
                                              'png',
                                            ],
                                          );
                                        },
                                        child: Container(
                                          decoration: boxDecoration(
                                            color: Colors.grey.shade100,
                                            radius: 10.0,
                                          ),
                                          padding: EdgeInsets.only(
                                            left: 15.0,
                                            top: 15.0,
                                            bottom: 15.0,
                                          ),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.upload,
                                                color: Colors.black54,
                                                size: 20.0,
                                              ),
                                              SizedBox(width: 10.0),
                                              Expanded(
                                                child: Text(
                                                  updateLeaveController
                                                          .fileName
                                                          .value
                                                          .isEmpty
                                                      ? "Upload File"
                                                      : updateLeaveController
                                                            .fileName
                                                            .value,
                                                  style: AppTextStyles()
                                                      .textStyle14Black54,
                                                ),
                                              ),
                                              updateLeaveController
                                                          .selectedFile
                                                          .value !=
                                                      null
                                                  ? IconButton(
                                                      onPressed: () {
                                                        updateLeaveController
                                                                .selectedFile
                                                                .value =
                                                            null;
                                                        updateLeaveController
                                                                .fileName
                                                                .value =
                                                            "";
                                                      },
                                                      icon: Icon(
                                                        Icons.delete_forever,
                                                        color: Colors.red,
                                                        size: 20.0,
                                                      ),
                                                    )
                                                  : SizedBox(width: 15.0),
                                            ],
                                          ),
                                        ),
                                      ),
                              ],
                            )
                          : SizedBox(),
                      SizedBox(height: 15.0),
                      SizedBox(
                        width: SizeConfig.getDeviceWidth(context),
                        child: ElevatedButton(
                          onPressed:
                              updateLeaveController.isSubmitEnabled.value &&
                                  !updateLeaveController.isSubmitting.value
                              ? () {
                                  print(
                                    "11111 ${updateLeaveController.selectedFile.value}",
                                  );
                                  print(
                                    "22222 ${updateLeaveController.requiresDocument.value}",
                                  );
                                  print(
                                    "33333 ${updateLeaveController.documentRequiredAfterDays.value}",
                                  );
                                  print(
                                    "444444 ${updateLeaveController.totalLeaveDays.value}",
                                  );
                                  print(
                                    "555555 ${updateLeaveController.documentRequiredAfterDays.value < updateLeaveController.totalLeaveDays.value}",
                                  );

                                  FocusScope.of(
                                    context,
                                  ).requestFocus(FocusNode());
                                  if (updateLeaveController.selectedFile.value ==
                                      null) {
                                    if (updateLeaveController
                                        .requiresDocument
                                        .value) {
                                      if (updateLeaveController.totalLeaveDays.value >
                                          updateLeaveController
                                              .documentRequiredAfterDays
                                              .value) {
                                        ShowAlert.alert.showAlertDialog(
                                          titleText: "Alert!",
                                          context: context,
                                          buttonText: "Ok",
                                          msg:
                                              "Document attachment is required",
                                          onClick: () async {
                                            Navigator.of(context).pop();
                                          },
                                        );
                                      } else {
                                        updateLeaveController.addUpdateLeaveAPI(
                                          widget
                                              .leaveApplicationsModel
                                              .idLeaveApplication!,
                                          context,
                                        );
                                      }
                                    } else {
                                      updateLeaveController.addUpdateLeaveAPI(
                                        widget
                                            .leaveApplicationsModel
                                            .idLeaveApplication!,
                                        context,
                                      );
                                    }
                                  } else {
                                    updateLeaveController.addUpdateLeaveAPI(
                                      widget
                                          .leaveApplicationsModel
                                          .idLeaveApplication!,
                                      context,
                                    );
                                  }
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors().blueColor,
                            foregroundColor: AppColors().blueColor,
                            surfaceTintColor: AppColors().blueColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 14,
                            ),
                          ),
                          child: updateLeaveController.isSubmitting.value
                              ? SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors().blueColor,
                                  ),
                                )
                              : Text(
                                  "Submit",
                                  style: updateLeaveController.isSubmitEnabled.value
                                      ? AppTextStyles().textStyle14WhiteBold
                                      : AppTextStyles().textStyle14Black,
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15.0),
              ],
            );
          }),
        ),
      ),
    );
  }
}
