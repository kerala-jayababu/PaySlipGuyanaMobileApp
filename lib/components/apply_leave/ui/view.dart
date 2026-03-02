import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/apply_leave/controller/leave_controller.dart';
import 'package:payslipguyana/components/apply_leave/data/repositories/leave_repository.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/size_config.dart';
import 'package:payslipguyana/utils/alert_dialog.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class ApplyLeaveScreen extends StatefulWidget {
  ApplyLeaveScreen({
    required this.isFromReport,
    required this.selectedFromDate,
    required this.selectedToDate,
    Key? key,
  }) : super(key: key);
  bool isFromReport;
  String selectedFromDate;
  String selectedToDate;

  @override
  State<ApplyLeaveScreen> createState() => _ApplyLeaveScreenState();
}

class _ApplyLeaveScreenState extends State<ApplyLeaveScreen> {
  LeaveController leaveController = Get.put(
    LeaveController(LeaveRepository()),
  );

  @override
  void initState() {
    super.initState();
    leaveController.clearData();
    leaveController.fetchWorkYears();
    if (widget.isFromReport) {
      DateTime fromDate = DateTime.parse(widget.selectedFromDate);
      DateTime toDate = DateTime.parse(widget.selectedToDate);
      leaveController.selectedFromDate = fromDate;
      leaveController.selectedToDate = toDate;
      leaveController.selectedFromDateText.value = formatDate(
        widget.selectedFromDate,
      );
      leaveController.selectedToDateText.value = formatDate(
        widget.selectedToDate,
      );
      leaveController.fetchLeaveDays();
    }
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
          child: Column(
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
              Obx(() {
                if (leaveController.isYearLoading.value) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: AppColors().blueColor,
                    ),
                  );
                }

                return Row(
                  children: leaveController.yearOptions.map((workYear) {
                    return Row(
                      children: [
                        Radio<int>(
                          value: workYear.idWorkYear!,
                          groupValue:
                              leaveController.selectedWorkYearId.value,
                          activeColor: Colors.blue,
                          //materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          onChanged: (value) {
                            if (value != null) {
                              FocusScope.of(context).unfocus();
                              leaveController.onYearSelected(workYear);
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
                );
              }),
              /*  Obx(() {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Radio<String>(
                          value: "2025",
                          activeColor: Colors.blue,
                          groupValue: leaveController.selectedOption.value,
                          onChanged: (value) {
                            FocusScope.of(context).requestFocus(FocusNode());
                            leaveController.selectedOption.value = value!;
                            leaveController.clearLeaveData();
                            leaveController.fetchEmployeeLeaveList(value);
                          },
                        ),
                        Text("2025", style: AppTextStyles().textStyle14Black),
                      ],
                    ),
                    Row(
                      children: [
                        Radio<String>(
                          value: "2026",
                          activeColor: Colors.blue,
                          groupValue: leaveController.selectedOption.value,
                          onChanged: (value) {
                            FocusScope.of(context).requestFocus(FocusNode());
                            leaveController.selectedOption.value = value!;
                            leaveController.clearLeaveData();
                            leaveController.fetchEmployeeLeaveList(value);
                          },
                        ),
                        Text("2026", style: AppTextStyles().textStyle14Black),
                      ],
                    ),
                    Row(
                      children: [
                        Radio<String>(
                          value: "2027",
                          activeColor: Colors.blue,
                          groupValue: leaveController.selectedOption.value,
                          onChanged: (value) {
                            FocusScope.of(context).requestFocus(FocusNode());
                            leaveController.selectedOption.value = value!;
                            leaveController.clearLeaveData();
                            leaveController.fetchEmployeeLeaveList(value);
                          },
                        ),
                        Text("2027", style: AppTextStyles().textStyle14Black),
                      ],
                    ),
                  ],
                );
              }),*/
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
                    Obx(() {
                      if (leaveController.isLoading.value) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: AppColors().blueColor,
                          ),
                        );
                      }

                      if (leaveController.leaveTypeList.isEmpty) {
                        return Text(
                          "No leave configuration for the selected year",
                          style: AppTextStyles().textStyle14Red,
                        );
                      }

                      return DropdownButtonHideUnderline(
                        child: DropdownButton2<String>(
                          isExpanded: true,
                          hint: Text(
                            "Select Leave Type",
                            style: AppTextStyles().textStyle14Black,
                          ),
                          items: leaveController.leaveTypeList
                              .map(
                                (detail) => DropdownMenuItem<String>(
                                  value: detail.idLeaveType?.toString(),
                                  child: Text(
                                    detail.leaveTypeName ?? "",
                                    style: AppTextStyles().textStyle14Black,
                                  ),
                                ),
                              )
                              .toList(),
                          value:
                              leaveController.leaveTypeList.any(
                                (e) =>
                                    e.idLeaveType?.toString() ==
                                    leaveController
                                        .selectedLeaveTypeId
                                        .value,
                              )
                              ? leaveController.selectedLeaveTypeId.value
                              : null,
                          onChanged: (value) {
                            FocusScope.of(context).unfocus();
                            if (value == null) return;
                            leaveController.selectedLeaveTypeId.value = value;
                            leaveController.isHalfDay.value = false;
                            leaveController.setLeaveData();
                          },
                          buttonStyleData: ButtonStyleData(
                            height: 50,
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 14),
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
                      );
                    }),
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
                                  "${leaveController.totalAllocatedDays.value} ${leaveController.totalAllocatedDays.value.isEmpty ? "" : "Days"}",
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
                                  child: Obx(() {
                                    return Container(
                                      decoration: boxDecoration(
                                        color: Colors.blue,
                                        radius: 5.0,
                                      ),
                                      padding: EdgeInsets.all(10.0),
                                      child: Text(
                                        leaveController
                                            .usedLeaveDays
                                            .value,
                                        textAlign: TextAlign.center,
                                        style: AppTextStyles()
                                            .textStyle14WhiteBold,
                                      ),
                                    );
                                  }),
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
                                  child: Obx(() {
                                    return Container(
                                      decoration: boxDecoration(
                                        color: Colors.green,
                                        radius: 5.0,
                                      ),
                                      padding: EdgeInsets.all(10.0),
                                      child: Text(
                                        leaveController
                                            .balanceLeaveDays
                                            .value,
                                        textAlign: TextAlign.center,
                                        style: AppTextStyles()
                                            .textStyle14WhiteBold,
                                      ),
                                    );
                                  }),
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
                          child: Obx(() {
                            return GestureDetector(
                              onTap: () {
                                FocusScope.of(context).unfocus();

                                if (leaveController.yearOptions.isEmpty) {
                                  showSnackBar(
                                    bgColor: Colors.red,
                                    message:
                                        "No leave configuration for the selected year",
                                    context: context,
                                  );
                                  return;
                                }

                                leaveController.pickDate(
                                  true, context,
                                );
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
                                      leaveController
                                          .selectedFromDateText
                                          .value,
                                      style: AppTextStyles().textStyle14Black54,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),

                        const SizedBox(width: 10.0),

                        // TO DATE
                        Expanded(
                          child: Obx(() {
                            return GestureDetector(
                              onTap: () {
                                FocusScope.of(context).unfocus();

                                if (leaveController.yearOptions.isEmpty) {
                                  showSnackBar(
                                    bgColor: Colors.red,
                                    message:
                                        "No leave configuration for the selected year",
                                    context: context,
                                  );
                                  return;
                                }

                                leaveController.pickDate(false, context);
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
                                      leaveController
                                          .selectedToDateText
                                          .value,
                                      style: AppTextStyles().textStyle14Black54,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                    Obx(() {
                      final leave = leaveController.selectedLeaveType.value;
                      if (leave == null || leave.allowHalfDay != true) {
                        return const SizedBox(height: 10.0);
                      } else if (leaveController.isSameDate()) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Checkbox(
                                  value: leaveController.isHalfDay.value,
                                  activeColor: Colors.blue,
                                  onChanged: (value) {
                                    leaveController.isHalfDay.value =
                                        value ?? false;
                                    if (value!) {
                                      if (leaveController.isSameDate() &&
                                          leaveController
                                                  .totalLeaveDays
                                                  .value !=
                                              0.0 &&
                                          leaveController
                                                  .totalLeaveDays
                                                  .value !=
                                              "0") {
                                        leaveController.minusHalfDay();
                                      }
                                    } else {
                                      leaveController
                                          .totalLeaveDays
                                          .value = double.parse(
                                        leaveController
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
                            leaveController.isHalfDay.value
                                ? Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Radio<String>(
                                        value: "F",
                                        activeColor: Colors.blue,
                                        groupValue: leaveController
                                            .selectedHalfDayType
                                            .value,
                                        onChanged: (value) {
                                          FocusScope.of(
                                            context,
                                          ).requestFocus(FocusNode());
                                          leaveController
                                                  .selectedHalfDayType
                                                  .value =
                                              value!;
                                        },
                                      ),
                                      Text(
                                        "First Half",
                                        style: AppTextStyles().textStyle14Black,
                                      ),
                                      Radio<String>(
                                        value: "S",
                                        groupValue: leaveController
                                            .selectedHalfDayType
                                            .value,
                                        activeColor: Colors.blue,
                                        onChanged: (value) {
                                          FocusScope.of(
                                            context,
                                          ).requestFocus(FocusNode());

                                          leaveController
                                                  .selectedHalfDayType
                                                  .value =
                                              value!;
                                        },
                                      ),
                                      Text(
                                        "Second Half",
                                        style: AppTextStyles().textStyle14Black,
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
                    Obx(() {
                      if (leaveController.isCalculating.value) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(
                              color: AppColors().blueColor,
                            ),
                          ],
                        );
                      }

                      return Container(
                        decoration: boxDecoration(
                          color: Colors.grey.shade100,
                          radius: 5.0,
                        ),
                        width: SizeConfig.getDeviceWidth(context),
                        padding: EdgeInsets.all(15.0),
                        child: Text(
                            leaveController.totalLeaveDays.value==0.0?
                                "":
                          leaveController.totalLeaveDays.value.toString(),
                          style: AppTextStyles().textStyle14Black,
                        ),
                      );
                    }),

                    SizedBox(height: 10.0),
                    Text(
                      "Reason for leave",
                      style: AppTextStyles().textStyle14Black54,
                    ),
                    SizedBox(height: 10.0),
                    customTextField(
                      controller: leaveController.reasonController,
                      isIconVisible: false,
                      isEnable: true,
                      maxLine: 4,
                      maxLength: 200,
                      hintText: "",
                      onChanged: (val) {
                        leaveController.reasonText.value = val;
                      },
                      validator: (value) {
                        return null;
                      },
                      textInputAction: TextInputAction.done,
                      keyboardType: TextInputType.multiline,
                      icon: Icons.email_outlined,
                    ),
                    Obx(() {
                      return leaveController.requiresDocument.value &&
                              (leaveController.totalLeaveDays.value >
                                  leaveController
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
                                Obx(() {
                                  if (leaveController.isPicking.value) {
                                    return CircularProgressIndicator(
                                      color: AppColors().blueColor,
                                    );
                                  }

                                  return GestureDetector(
                                    onTap: () {
                                      FocusScope.of(
                                        context,
                                      ).requestFocus(FocusNode());
                                      leaveController.pickFile(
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
                                            child: Obx(() {
                                              return Text(
                                                leaveController
                                                        .fileName
                                                        .value
                                                        .isEmpty
                                                    ? "Upload File"
                                                    : leaveController
                                                          .fileName
                                                          .value,
                                                style: AppTextStyles()
                                                    .textStyle14Black54,
                                              );
                                            }),
                                          ),
                                          leaveController
                                                      .selectedFile
                                                      .value !=
                                                  null
                                              ? IconButton(
                                                  onPressed: () {
                                                    leaveController
                                                            .selectedFile
                                                            .value =
                                                        null;
                                                    leaveController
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
                                  );
                                }),
                              ],
                            )
                          : SizedBox();
                    }),
                    SizedBox(height: 15.0),
                    Obx(
                      () => SizedBox(
                        width: SizeConfig.getDeviceWidth(context),
                        child: ElevatedButton(
                          onPressed:
                              leaveController.isSubmitEnabled.value &&
                                  !leaveController.isSubmitting.value
                              ? () {
                                  print(
                                    "11111 ${leaveController.selectedFile.value}",
                                  );
                                  print(
                                    "22222 ${leaveController.requiresDocument.value}",
                                  );
                                  print(
                                    "33333 ${leaveController.documentRequiredAfterDays.value}",
                                  );
                                  print(
                                    "444444 ${leaveController.totalLeaveDays.value}",
                                  );
                                  print(
                                    "555555 ${leaveController.documentRequiredAfterDays.value < leaveController.totalLeaveDays.value}",
                                  );

                                  FocusScope.of(
                                    context,
                                  ).requestFocus(FocusNode());
                                  if (leaveController.selectedFile.value ==
                                      null) {
                                    if (leaveController
                                        .requiresDocument
                                        .value) {
                                      if (leaveController
                                              .totalLeaveDays
                                              .value >
                                          leaveController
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
                                        leaveController.addUpdateLeaveAPI(
                                          0,
                                          context,
                                        );
                                      }
                                    } else {
                                      leaveController.addUpdateLeaveAPI(
                                        0,
                                        context,
                                      );
                                    }
                                  } else {
                                    leaveController.addUpdateLeaveAPI(  0,context);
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
                          child: leaveController.isSubmitting.value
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
                                  style:
                                      leaveController.isSubmitEnabled.value
                                      ? AppTextStyles().textStyle14WhiteBold
                                      : AppTextStyles().textStyle14Black,
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15.0),
            ],
          ),
        ),
      ),
    );
  }
}
