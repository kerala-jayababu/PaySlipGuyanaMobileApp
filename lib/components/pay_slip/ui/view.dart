import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/pay_slip/controller/payslip_controller.dart';
import 'package:payslipguyana/components/pay_slip/data/repositories/payslip_repository.dart';
import 'package:payslipguyana/components/widgets/button.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/format_amount.dart';
import 'package:payslipguyana/utils/format_date.dart';

class PaySlipScreenView extends StatefulWidget {
  PaySlipScreenView({Key? key}) : super(key: key);
  @override
  State<PaySlipScreenView> createState() => _PaySlipScreenViewState();
}

class _PaySlipScreenViewState extends State<PaySlipScreenView> {

  final PayslipController payslipController = Get.put(
    PayslipController(PayslipRepository()),
  );
  @override
  void dispose() {
    Get.delete<PayslipController>();
    super.dispose();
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
            Padding(
              padding: EdgeInsets.only(
                left: 15.0,
                right: 15.0,
                top: 10.0,
                bottom: 10.0,
              ),
              child: customButton(
                context: context,
                buttonText: "Search",
                onButtonPress: () async {
                  FocusScope.of(context).requestFocus(FocusNode());
                  payslipController.fetchSalaryDetailsEmployeeList();
                },
              ),
            ),
            Obx(() {
              if (payslipController.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors().blueColor,
                  ),
                );
              }

              final records = payslipController.salaryDetailsEmployeeList;

              if (records.isEmpty) {
                return Center(
                  child: Text(
                    "No data found!",
                    style: AppTextStyles().textStyle14Black,
                  ),
                );
              }

              final record = records.first; // assuming single employee
              final salaries = record.employeeSalaries ?? [];

              if (salaries.isEmpty) {
                return Text(
                  "No salary records",
                  style: AppTextStyles().textStyle12Black54,
                );
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const ScrollPhysics(),
                itemCount: salaries.length,
                padding: EdgeInsets.zero,
                itemBuilder: (ctxt, i) {
                  final salary = salaries[i];

                  return GestureDetector(
                    onTap: () {
                      context.go(
                        "/$routeDashboard/$routePaySlip/$routePaySlipDetail?IdSalaryMonth=${salary.idSalaryMonth}&IdSalaryName=${salary.salaryMonthName}&IdEmployeeSalary=${salary.idEmployeeSalary}",
                      );
                    },
                    child: Container(
                      decoration: boxDecorationBorder(
                        borderColor: Colors.black12,
                        color: Colors.white,
                        radius: 10.0,
                      ),
                      padding: const EdgeInsets.only(
                        left: 10,
                        top: 10.0,
                        bottom: 10.0,
                      ),
                      margin: const EdgeInsets.only(
                        bottom: 10,
                        left: 15,
                        right: 15,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                /// ✅ Salary Month (FIXED)
                                Text(
                                  salary.salaryMonthName ?? '',
                                  style: AppTextStyles().textStyle13BlueBold,
                                ),
                                const SizedBox(height: 6),

                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    /// Earnings
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Earnings",
                                            style: AppTextStyles()
                                                .textStyle12Black54,
                                          ),
                                          Text(

                                            "${formatAmount(salary.totalEarnings ?? 0.00)}",
                                            style: AppTextStyles()
                                                .textStyle12BlackBold,
                                          ),
                                        ],
                                      ),
                                    ),

                                    /// Deductions
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Deductions",
                                            style: AppTextStyles()
                                                .textStyle12Black54,
                                          ),
                                          Text(
                                            "${formatAmount(salary.totalDeductions ?? 0)}",
                                            style: AppTextStyles()
                                                .textStyle12BlackBold,
                                          ),
                                        ],
                                      ),
                                    ),

                                    /// Net Salary
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Net Salary",
                                          style: AppTextStyles()
                                              .textStyle12Black54,
                                        ),
                                        Text(
                                          "${formatAmount((salary.totalEarnings ?? 0) - (salary.totalDeductions ?? 0))}",
                                          style: AppTextStyles()
                                              .textStyle12BlueBold,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Obx(() {
                            return payslipController.isPDFLoading.value &&
                                    payslipController.selectedIndex.value == i
                                ? Container(
                                    height: 20.0,
                                    width: 20.0,
                                    margin: EdgeInsets.only(
                                      left: 15.0,
                                      right: 15.0,
                                    ),
                                    child: CircularProgressIndicator(
                                      color: AppColors().blueColor,
                                    ),
                                  )
                                : IconButton(
                                    onPressed: () {
                                      payslipController.setSelectIndex(i);
                                      payslipController.downloadPayslipPdf(
                                        salary.idEmployeeSalary!.toString(),
                                        context,
                                      );
                                    },
                                    icon: Icon(
                                      Icons.download,
                                      size: 20.0,
                                      color: Colors.black,
                                    ),
                                  );
                          }),
                        ],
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
                  "Month From",
                  textAlign: TextAlign.center,
                  style: AppTextStyles().textStyle13Black54,
                ),
                SizedBox(height: 5.0),
                Obx(() {
                  if (payslipController.isMonthsLoading.value) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                            height: 25.0,width: 25.0,
                            child: CircularProgressIndicator(color: AppColors().blueColor)),
                      ],
                    );
                  }

                  return DropdownButtonHideUnderline(
                      child: DropdownButton2<int>(
                      isExpanded: true,
                      hint: Text(
                      "",
                      style: AppTextStyles().textStyle14Black,
                  ),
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
                    value:
                        payslipController.selectedSalaryFromMonthId.value == 0
                        ? null
                        : payslipController.selectedSalaryFromMonthId.value,
                    items: payslipController.salaryMonthsList.map((month) {
                      return DropdownMenuItem<int>(
                        value: month.idSalaryMonth,
                        child: Text(
                          month.salaryMonthText!,
                          style: AppTextStyles().textStyle12Black,
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
FocusScope.of(context).requestFocus(FocusNode());
                      payslipController.selectedSalaryFromMonthId.value =
                          value!;
                    },
                  ));
                }),
              ],
            ),
          ),
          SizedBox(width: 10.0),
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Month To",
                  textAlign: TextAlign.center,
                  style: AppTextStyles().textStyle13Black54,
                ),
                SizedBox(height: 5.0),
              Obx(() {
                  if (payslipController.isMonthsLoading.value) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                            height: 25.0,width: 25.0,
                            child: CircularProgressIndicator(color: AppColors().blueColor)),
                      ],
                    );
                  }
                  return  DropdownButtonHideUnderline(
                      child: DropdownButton2<int>(
                      isExpanded: true,
                      hint: Text(
                      "",
                      style: AppTextStyles().textStyle14Black,
                  ),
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
                        menuItemStyleData: MenuItemStyleData(
                          overlayColor: WidgetStateProperty.all(
                            Colors.orange.withOpacity(0.2),
                          ),
                        ),
                    value: payslipController.selectedSalaryToMonthId.value == 0
                        ? null
                        : payslipController.selectedSalaryToMonthId.value,
                    items: payslipController.salaryMonthsList.map((month) {
                      return DropdownMenuItem<int>(
                        value: month.idSalaryMonth,
                        child: Text(
                          month.salaryMonthText!,
                          style: AppTextStyles().textStyle12Black,
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
FocusScope.of(context).requestFocus(FocusNode());
                      payslipController.selectedSalaryToMonthId.value = value!;
                    },
                  ));
                }),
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
}
