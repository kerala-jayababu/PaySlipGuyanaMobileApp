import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/add_clockin_out/controller/add_clockin_out_controller.dart';
import 'package:payslipguyana/components/add_clockin_out/data/repositories/add_clock_inout_repository.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/format_date.dart';

class AddMissingScreen extends StatefulWidget {
  AddMissingScreen({
    required this.date,
    required this.missingType,
    required this.idClock,
    required this.outTime,
    required this.inTime,
    Key? key,
  }) : super(key: key);
  String date;
  String missingType;
  String idClock;
  String outTime;
  String inTime;
  @override
  State<AddMissingScreen> createState() => _AddMissingScreenState();
}

class _AddMissingScreenState extends State<AddMissingScreen> {
  final AddClockInOutController addClockInOutController = Get.put(
    AddClockInOutController(AddClockInOutRepository()),
  );

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    addClockInOutController.clearData();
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
              "Date : ${widget.date}",
              style: AppTextStyles().textStyle14BlackBold,
            ),
            SizedBox(height: 15.0),
            Text(
              "Missing Type : ${widget.missingType}",
              style: AppTextStyles().textStyle14BlackBold,
            ),
            SizedBox(height: 15.0),
            Text(
              "Actual time of entry",
              style: AppTextStyles().textStyle14Black,
            ),
            SizedBox(height: 5.0),
            GestureDetector(
              onTap: () => addClockInOutController.pickTime(widget.outTime,widget.inTime,widget.missingType,context),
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
                        addClockInOutController.selectedTimeText.value.isEmpty
                            ? "Select Time"
                            : addClockInOutController.selectedTimeText.value,
                        style: AppTextStyles().textStyle14Black54,
                      );
                    }),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15.0),
            Text("Reason", style: AppTextStyles().textStyle14Black),
            SizedBox(height: 10.0),
            customTextField(
              controller: addClockInOutController.reasonController,
              isIconVisible: false,
              isEnable: true,
              maxLine: 4,
              maxLength: 200,
              hintText: "",
              onChanged: (val) {
                addClockInOutController.validateForm();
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
                  onTap: () => context.go("/$routeDashboard/$routeClockInOut"),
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
                  if (!addClockInOutController.isFormValid.value) {
                    return Container(
                      decoration: boxDecoration(
                        radius: 8.0,color: Colors.grey.shade200
                      ),
                      padding: EdgeInsets.only(
                        left: 30.0,
                        right: 30.0,
                        top: 6.0,
                        bottom: 6.0,
                      ),
                      child: Text(
                        "Save",
                        style: AppTextStyles().textStyle14WhiteBold,
                      ),
                    );// Hide Save button
                  }
                  return addClockInOutController.isLoading.value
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
                            //print('widget.date ${widget.date}');
                            FocusScope.of(context).requestFocus(FocusNode());
                            addClockInOutController.addMissingTimeAPI(
                              idClock: widget.idClock,
                              clockType: widget.missingType,
                              date: convertDateFormat(widget.date),
                              context: context,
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
                              "Save",
                              style: AppTextStyles().textStyle14WhiteBold,
                            ),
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
