import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/overtime_transaction/controller/overtime_transaction_controller.dart';
import 'package:payslipguyana/components/overtime_transaction/data/repositories/overtime_transaction_repository.dart';
import 'package:payslipguyana/components/widgets/button.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/alert_dialog.dart';
import 'package:payslipguyana/utils/caps_first_letter.dart';
import 'package:payslipguyana/utils/format_amount.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/format_minutes_hours.dart';
import 'package:payslipguyana/utils/format_time.dart';
import 'package:payslipguyana/utils/status_check.dart';

class OvertimeTransactionScreenView extends StatefulWidget {
  OvertimeTransactionScreenView({Key? key}) : super(key: key);
  @override
  State<OvertimeTransactionScreenView> createState() => _OTPViewState();
}

class _OTPViewState extends State<OvertimeTransactionScreenView> {


  final OvertimeTransactionController overtimeTransactionController = Get.put(
    OvertimeTransactionController(OvertimeTransactionRepository()),
  );
  @override
  void dispose() {
    super.dispose();
  }
  @override
  void initState() {
    super.initState();
    overtimeTransactionController.clearData();
    overtimeTransactionController.getTodayDate();
    overtimeTransactionController.fetchOvertimeTransaction(context);
  }

  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;

    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      //child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
      Padding(
      padding: EdgeInsets.only(left: 15.0,top: 15.0),
      child:
          Text(
            "Select date from",
            style: AppTextStyles().textStyle14Black,
          ),
      ),
          filterOption(context),
          SizedBox(height: 10.0),
          Expanded(
            child: Obx(() {
              if (overtimeTransactionController.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors().blueColor,
                  ),
                );
              }

              final records = overtimeTransactionController.overtimeTransactionList;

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
                  return Container(
                    decoration: boxDecorationBorder(
                      borderColor: Colors.black12,
                      color: Colors.white,
                      radius: 10.0,
                    ),
                    padding: EdgeInsets.only(left: 10.0,top: 10.0),
                    margin: EdgeInsets.only(bottom: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              decoration: boxDecoration(color: Colors.grey.shade100,radius: 10.0),
                              padding: EdgeInsets.all(10.0),
                              child: Icon(
                                Icons.date_range,
                                size: 20.0,
                                color: Colors.black54,
                              ),),
                            SizedBox(width: 5.0),
                            Expanded(child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "Date",
                                  style: AppTextStyles().textStyle12Black54,
                                ),
                                Text("${formatDate(record.startDate!)}, ${formatAttendanceDate(record.startDate!,true,)}",
                                  style: AppTextStyles().textStyle12BlackBold,
                                ),
                               /* Text(
                                  formatAttendanceDate(
                                    record.startDate!,
                                    true,
                                  ),
                                  style: AppTextStyles().textStyle12BlackBold,
                                ),*/
                              ],
                            ), ),
                            Container(
                              padding: EdgeInsets.only(
                                left: 10.0,
                                right: 10.0,
                                top: 5.0,
                                bottom: 5.0,
                              ),
                              margin: EdgeInsets.only(right: 15.0),
                              decoration: BoxDecoration(
                                color: getStatusColor(record.approvalStatus!).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                capitalizeFirst(record.approvalStatus!),
                                style: TextStyle(
                                  color: getStatusColor(record.approvalStatus!),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            )
                          ],
                        ),

                        SizedBox(height: 10.0),
                        Row(
                          children: [
                            Container(
                              decoration: boxDecoration(color: Colors.grey.shade100,radius: 10.0),
                              padding: EdgeInsets.all(10.0),
                              child: Icon(
                                Icons.access_time_rounded,
                                size: 20.0,
                                color: Colors.black54,
                              ),),
                            SizedBox(width: 5.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    "Duration",
                                    style: AppTextStyles().textStyle12Black54,
                                  ),
                                  Text(
                                      record.durationText!,
                                   // formatDecimalHours(record.durationInHours),
                                    style: AppTextStyles().textStyle12BlackBold,
                                  ),
                                  /*Text(
                                    formatDate(DateTime.parse(record.startDate!)),
                                    style: AppTextStyles().textStyle12BlackBold,
                                  ),*/
                                ],
                              ),
                            ),
                           SizedBox(),
                           /* Container(
                              decoration: boxDecoration(color: Colors.grey.shade100,radius: 10.0),
                              padding: EdgeInsets.all(10.0),
                              child: Icon(
                                Icons.access_time_rounded,
                                size: 20.0,
                                color: Colors.black54,
                              ),),
                            SizedBox(width: 5.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    "Duration",
                                    style: AppTextStyles().textStyle12Black54,
                                  ),
                                  Text(
                                    "${record.durationInHours.toString()} Hr",
                                    style: AppTextStyles().textStyle12BlackBold,
                                  ),
                                ],
                              ),
                            ),*/
                          ],
                        ),
                        SizedBox(height: 10.0),
                        Row(
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              size: 20.0,
                              color: Colors.black54,
                            ),
                            SizedBox(width: 5.0),
                            Expanded(
                              child: Text(
                                "${formatTimeToAmPm(record.startTime.toString())} - ${formatTimeToAmPm(record.endTime.toString())}",
                                style: AppTextStyles().textStyle12Black54,
                              ),
                            ),
                           record.approvalStatus=="SUBMITTED" || record.approvalStatus=="REJECTED"?
                            IconButton(
                              onPressed: () {
                              context.go("/$routeDashboard/$routeOvertimeTransaction/$routeEditOvertimeTransaction", extra: record);
                              }, icon: Icon(
                                Icons.edit,
                                size: 20.0,
                                color: Colors.black,
                              ),
                            ):SizedBox(),
                          ],
                        ),
                        record.salaryMonthText!.isNotEmpty?
                        Text(
                          "Accounted in ${removeComma(record.salaryMonthText!)} Salary\n(G\$ ${formatAmount(record.salaryAccountedAmount)})",
                          style: AppTextStyles().textStyle12Black,
                        ):SizedBox(),
                        SizedBox(height: 10.0)
                      ],
                    ), //),
                  );
                },
              );
            }),
          ),
          SizedBox(height: 15.0),
        Obx(() {
          return overtimeTransactionController.isisOvertimeLoading.value
              ? Center(
            child: CircularProgressIndicator(
              color: AppColors().blueColor,
            ),
          )
              : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: customButton(
              buttonText: "Add Overtime Transaction",
              context: context,
              onButtonPress: () async {
                final allowed = await overtimeTransactionController.checkOvertimeAllowed(context,);
                if (allowed) {
                  context.go("/$routeDashboard/$routeOvertimeTransaction/$routeAddOvertimeTransaction");
                }else{
                  ShowAlert.alert.showAlertDialog(
                    titleText: "Alert!",
                    buttonText: "Ok",
                    context: context,
                    msg: "Overtime allowances are not applicable to your role.",
                    onClick: () async {
                     Navigator.of(context).pop();
                    },
                  );
                }
              },
            ),
          );
        }),
          SizedBox(height: 15.0),
        ],
      ),
    );
  }

  Widget filterOption(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 15.0, right: 15.0, top: 5.0),
      child: InkWell(
        onTap: () {
FocusScope.of(context).requestFocus(FocusNode());
          overtimeTransactionController.pickFromDate(context).then((val) {
            overtimeTransactionController.fetchOvertimeTransaction(context);
          });
        },
        child: customTextField(
          controller: overtimeTransactionController.fromDateController,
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
    );
  }
  String removeComma(String text){
    String value = text.replaceAll(",", "").trim();
    return value;
  }
  String formatAttendanceDate(String dateTime, bool isDay) {
    final DateTime parsed = DateTime.parse(dateTime);
    final String dayName = DateFormat('EEEE').format(parsed); // Monday
    final String formattedDate = formatDate3(dateTime);
    if (isDay) {
      return "$dayName";
    } else {
      return "$formattedDate";
    }
  }
}
