import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/pay_slip/controller/payslip_controller.dart';
import 'package:payslipguyana/components/pay_slip/data/models/payslip_detail_model.dart';
import 'package:payslipguyana/components/pay_slip/data/repositories/payslip_repository.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/image_path.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/size_config.dart';
import 'package:payslipguyana/utils/format_amount.dart';

class PaySlipDetailScreenView extends StatefulWidget {
  PaySlipDetailScreenView({required this.IdSalaryMonth,required this.IdEmployeeSalary, Key? key})
    : super(key: key);
  String IdSalaryMonth;
  String IdEmployeeSalary;

  @override
  State<PaySlipDetailScreenView> createState() => _PaySlipDetailScreenState();
}

class _PaySlipDetailScreenState extends State<PaySlipDetailScreenView> {
  final PayslipController payslipController = Get.put(
    PayslipController(PayslipRepository()),
  );

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SystemUiOverlayStyle(
      statusBarColor: AppColors().bgWhiteColor,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.dark,
    );
    final double topPadding = MediaQuery.of(context).padding.top;
    payslipController.fetchPaySlipDetail(widget.IdSalaryMonth, context);
    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: Obx(() {
        if (payslipController.isPayslipDetailLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final paySlipDetail = payslipController.paySlipDetail.value;
        if (paySlipDetail == null) {
          return Center(child: Text("No data found",style: AppTextStyles().textStyle14Black));
        }
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              profile(
                paySlipDetail.employeeName!,
                paySlipDetail.designationName!,
                paySlipDetail.departmentName!,
              ),
              profileEarnings(
                payslipController.paySlipDetail.value!.totalEarnings,
                payslipController.earningData,
              ),
              profileDeduction(payslipController.paySlipDetail.value!.totalDeductions,
                payslipController.deductionData,),
              netPay(payslipController.totalAmount,context),
            ],
          ),
        );
      }),
    );
  }

  Widget profile(String name, String designation, String department) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black12, width: 0.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: EdgeInsets.all(15.0),
      margin: EdgeInsets.all(15.0),
      child: Row(
        children: [
          Obx(() {
            return payslipController.userImage.value.isEmpty
                ? CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage(AppImages.profileImage),
                    backgroundColor: Colors.grey.shade200,
                  )
                : CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.grey.shade200,
                    child: ClipOval(
                      child: base64ImageWidget(
                        base64: payslipController.userImage.value,
                      ),
                    ),
                  );
          }),
          SizedBox(width: 15.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(name, style: AppTextStyles().textStyle14BlackBold),
                Text(designation, style: AppTextStyles().textStyle12Black54),
                Text(department, style: AppTextStyles().textStyle12Black54),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget profileEarnings(
    dynamic totalEarnings,
    List<EmployeeSalaryDetails> employeeSalaryDetails,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black12, width: 0.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      //padding: EdgeInsets.all(15.0),
      margin: EdgeInsets.only(left: 15.0, right: 15.0, bottom: 15.0),
      child: Column(
        children: [
          Container(
            decoration: boxDecoration4(
              color: Colors.blue.shade50,
              radius: 15.0,
              borderColor: Colors.black12,
            ),
            padding: EdgeInsets.all(10.0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Earnings",
                    style: AppTextStyles().textStyle12Black,
                  ),
                ),
                Text("Amounts (G\$)", style: AppTextStyles().textStyle12Black),
              ],
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.only(left: 15.0, right: 15.0),
            physics: const ScrollPhysics(),
            itemCount: employeeSalaryDetails.length,
            itemBuilder: (context, index) {
              final record = employeeSalaryDetails[index];
              return amountWidget(
                title: record.salaryHeadName!,
                amount: record.amountGYD,
              );
            },
          ),
          Container(
            decoration: boxDecoration7(
              color: Colors.blue.shade50,
              radius: 15.0,
              borderColor: Colors.black12,
            ),
            padding: EdgeInsets.all(10.0),
            child: Row(
              children: [
                Expanded(
                  child: Text("Total Earnings", style: AppTextStyles().textStyle12Black),
                ),
                Text(formatAmount(totalEarnings), style: AppTextStyles().textStyle12Black),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget amountWidget({required String title, required dynamic amount}) {
    return Padding(
      padding: EdgeInsets.only(top: 10.0,bottom: 10.0),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTextStyles().textStyle12Black)),
          SizedBox(width: 5.0),
          Text(formatAmount(amount), style: AppTextStyles().textStyle12Black),
        ],
      ),
    );
  }

  Widget profileDeduction( dynamic totalDeduction,
      List<EmployeeSalaryDetails> employeeSalaryDetails,) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black12, width: 0.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      //padding: EdgeInsets.all(15.0),
      margin: EdgeInsets.only(left: 15.0, right: 15.0, bottom: 15.0),
      child: Column(
        children: [
          Container(
            decoration: boxDecoration4(
              color: Colors.blue.shade50,
              radius: 15.0,
              borderColor: Colors.black12,
            ),
            padding: EdgeInsets.all(10.0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Deductions",
                    style: AppTextStyles().textStyle12Black,
                  ),
                ),
                Text("Amounts (G\$)", style: AppTextStyles().textStyle12Black),
              ],
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.only(left: 15.0, right: 15.0),
            physics: const ScrollPhysics(),
            itemCount: employeeSalaryDetails.length,
            itemBuilder: (context, index) {
              final record = employeeSalaryDetails[index];
              return amountWidget(
                title: record.salaryHeadName!,
                amount: record.amountGYD,
              );
            },
          ),

          Container(
            decoration: boxDecoration7(
              color: Colors.blue.shade50,
              radius: 15.0,
              borderColor: Colors.black12,
            ),
            padding: EdgeInsets.all(10.0),
            child: Row(
              children: [
                Expanded(
                  child: Text("Total Deductions", style: AppTextStyles().textStyle12Black),
                ),
                Text(formatAmount(totalDeduction), style: AppTextStyles().textStyle12Black),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget netPay(dynamic totalAmount,BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black12, width: 0.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: EdgeInsets.all(15.0),
      margin: EdgeInsets.only(left: 15.0, right: 15.0, bottom: 15.0),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.wallet, color: Colors.blue, size: 50.0),
              SizedBox(width: 15.0),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text("Net Pay:", style: AppTextStyles().textStyle12Black),
                    SizedBox(width: 5.0),
                    Text(
                      "G\$ ${formatAmount(totalAmount)}",
                      style: AppTextStyles().textStyle14BlackBold,
                    ),
                  ],
                ),
              ),
             /* Icon(
                Icons.arrow_forward_ios_sharp,
                color: Colors.blue,
                size: 15.0,
              ),*/
            ],
          ),
          payslipController.isPDFLoading.value?
          Container(
            height: 30.0,
            width: 30.0,
            child: CircularProgressIndicator(
              color: AppColors().blueColor,
            ),
          ):
          SizedBox(
            width: SizeConfig.getDeviceWidth(context), // 🔥 full width
            child: TextButton.icon(
              onPressed: () {
                payslipController.downloadPayslipPdf(
                  widget.IdEmployeeSalary,
                  context,
                );
              },
              icon: const Icon(Icons.download, size: 18, color: Colors.white),
              label: Text(
                "Download Payslip",
                style: AppTextStyles().textStyle14WhiteBold,
              ),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20), // 🔵 radius
                ),
                foregroundColor: Colors.blue,
                backgroundColor: Colors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
