import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/resignation_request/controller/resignation_controller.dart';
import 'package:payslipguyana/components/resignation_request/data/models/exit_type_model.dart';
import 'package:payslipguyana/components/resignation_request/data/repositories/resignation_repository.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/components/widgets/button.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/image_path.dart';
import 'package:payslipguyana/config/palette.dart';

class ResignationScreenView extends StatefulWidget {
  ResignationScreenView({Key? key}) : super(key: key);

  @override
  State<ResignationScreenView> createState() => ResignationScreenViewState();
}

class ResignationScreenViewState extends State<ResignationScreenView>
    with SingleTickerProviderStateMixin {
  final ResignationController resignationController = Get.put(
    ResignationController(ResignationRepository()),
  );

  @override
  void initState() {
    super.initState();
    resignationController.clearData();
    resignationController.fetchExitTypes();
    //resignationController.fetchProfileDetail();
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
      child:GestureDetector(
    onTap: () {
    FocusScope.of(context).requestFocus(FocusNode());
    },
    child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 15.0),
           /* Obx(() {
              if (resignationController.isProfileLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              final profileDetail = resignationController.profileDetail.value;
              if (profileDetail == null) {
                return Center(
                  child: Text(
                    "No data found",
                    style: AppTextStyles().textStyle14Black,
                  ),
                );
              }
              return profile(
                profileDetail.fullName!,
                profileDetail.designation!,
                profileDetail.department!,
              );
            }),*/
            exitReason(
              /* gender: profileDetail.gender!,
                currentStatus: profileDetail.currentStatus!,
                dateOfBirth: profileDetail.dateOfBirth!,
                emailId: profileDetail.emailId!,
                employeeWorkType: profileDetail.employeeWorkType!,
                joiningDate: profileDetail.joiningDate!,
                phoneNumber1: profileDetail.phoneNumber1!,
                reportingTo: profileDetail.reportingTo!,
                ssnNumber: profileDetail.ssnNumber!,
                whatsAppNumber: profileDetail.whatsAppNumber!,
                address: profileDetail.address!,*/
            ),
            workingDay(context),
            submitButton(context),
          ],
        ),
      )),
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
            return resignationController.userImage.value.isEmpty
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
                        base64: resignationController.userImage.value,
                        fit: BoxFit.cover,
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

  Widget exitReason() {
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
      margin: EdgeInsets.only(left: 15.0, right: 15.0, bottom: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            decoration: boxDecoration4(
              color: Colors.blue.shade100,
              radius: 15.0,
              borderColor: Colors.black12,
            ),
            padding: EdgeInsets.all(10.0),
            child: Row(
              children: [
                Icon(Icons.info, size: 15.0, color: Colors.blue),
                SizedBox(width: 5.0),
                Expanded(
                  child: Text(
                    "Reason info",
                    style: AppTextStyles().textStyle12Black,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text("Exit Reason", style: AppTextStyles().textStyle12BlackBold),
                SizedBox(height: 5.0),
              Obx(() {
                if (resignationController.isExitTypeLoading.value) {

                  return const Center(
                    child: CircularProgressIndicator());
                }

                return DropdownButtonHideUnderline(
                  child: DropdownButton2<ExitData>(
                    isExpanded: true,
                    hint: Text(
                      "Select Exit Type",
                      style: AppTextStyles().textStyle12Black54,
                    ),

                    value: resignationController.selectedExitType.value,

                    items: resignationController.exitTypes.map((item) {
                      return DropdownMenuItem<ExitData>(
                        value: item, // ✅ fixed
                        child: Text(
                          item.reasonName ?? '', // ✅ fixed field
                          style: AppTextStyles().textStyle12Black,
                        ),
                      );
                    }).toList(),

                    onChanged: (value) {
                      FocusScope.of(context).requestFocus(FocusNode());
                      resignationController.selectedExitType.value = value;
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
                Text("Reason", style: AppTextStyles().textStyle12BlackBold),
                SizedBox(height: 5.0),
                customTextField(
                  controller: resignationController.reasonController,
                  isIconVisible: false,
                  isEnable: true,
                  maxLine: 4,
                  maxLength: 200,
                  hintText: "Enter your resignation detail here...",
                  onChanged: (val) {
                    resignationController.reasonText.value = val;
                  },
                  validator: (value) {
                    return null;
                  },
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.multiline,
                  icon: Icons.email_outlined,
                ),
                SizedBox(height: 10.0),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget workingDay(
    BuildContext context /*{
    required String emailId,
    required String ssnNumber,
    required String phoneNumber1,
    required String whatsAppNumber,
    required String reportingTo,
    required String currentStatus,
    required String dateOfBirth,
    required String joiningDate,
    required String gender,
    required String employeeWorkType,
    required String address,
  }*/,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            decoration: boxDecoration4(
              color: Colors.blue.shade100,
              radius: 15.0,
              borderColor: Colors.black12,
            ),
            padding: EdgeInsets.all(10.0),
            child: Row(
              children: [
                Icon(Icons.calendar_month, size: 15.0, color: Colors.blue),
                SizedBox(width: 5.0),
                Expanded(
                  child: Text(
                    "Proposed Last working day",
                    style: AppTextStyles().textStyle12Black,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10.0),
            child: InkWell(
              onTap: () {
                FocusScope.of(context).requestFocus(FocusNode());
                resignationController.pickDate(context);
              },
              child: customTextField(
                controller: resignationController.dateController,
                isIconVisible: true,
                isEnable: false,
                maxLength: 50,
                hintText: "Select Date",

                onChanged: (val) {},
                validator: (val) {
                  return null;
                },
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                icon: Icons.calendar_month,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget submitButton(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15.0),
      child: Obx(() {
        return resignationController.isSubmitting.value
            ? CircularProgressIndicator(color: AppColors().blueColor)
            : customButton(
                context: context,
                buttonText: "Submit",
                onButtonPress: () {
                  FocusScope.of(context).requestFocus(FocusNode());
                  resignationController.submitResignationAPI(context);
                },
              );
      }),
    );
  }
}
