import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/add_leave_passage/controller/add_leave_passage_controller.dart';
import 'package:payslipguyana/components/leave_passage/data/repositories/leave_passage_repository.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/image_path.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/initial_text.dart';

class AddLeavePassageScreen extends StatefulWidget {
  AddLeavePassageScreen({Key? key}) : super(key: key);
  @override
  State<AddLeavePassageScreen> createState() => _AddLeavePassageScreenState();
}

class _AddLeavePassageScreenState extends State<AddLeavePassageScreen> {

  final AddLeavePassageController leavePassageController = Get.put(AddLeavePassageController(LeavePassageRepository()),);

  @override
  void dispose() {
    Get.delete<AddLeavePassageController>();
    super.dispose();
  }
  @override
  void initState() {
    super.initState();
    leavePassageController.clearData();
    leavePassageController.loadUserProfile();
    leavePassageController.fetchCurrentWorkYearMonthsList(context);
  }

  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;

    return Padding(
        padding: EdgeInsets.only(top: topPadding,left: 15.0,right: 15.0,bottom: 15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 15.0),
             /* Obx(() {
                return profileWidget(
                  leavePassageController.userName.value,
                  leavePassageController.userRole.value,
                  leavePassageController.userImage.value,
                );
              }),
              SizedBox(height: 20.0),*/
              Text(
               "Salary Month",
                style: AppTextStyles().textStyle14Black,
              ),
              SizedBox(height:5.0),
              Obx(() {
                if (leavePassageController.isCurrentMonthLoading.value) {
                  return Center(child: CircularProgressIndicator(color: AppColors().blueColor));
                }

                final records = leavePassageController.workYearMonthsList;

                if (records.isEmpty) {
                  return Center(
                    child: Text(
                      "No data found!",
                      style: AppTextStyles().textStyle14Black,
                    ),
                  );
                }

                return DropdownButtonHideUnderline(
                    child: DropdownButton2<String>(
                    isExpanded: true,
                    hint: Text(
                    "Select Month",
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
                  value: leavePassageController.workYearMonthsList.any((e) =>
                    e.idSalaryMonth?.toString() == leavePassageController.idSalaryMonth.value)
                      ? leavePassageController.idSalaryMonth.value : null,
                  items: leavePassageController.workYearMonthsList
                      .map(
                        (month) => DropdownMenuItem<String>(
                      value: month.idSalaryMonth?.toString(),
                      child: Text(
                        month.monthName ?? "",
                        style: AppTextStyles().textStyle12Black,
                      ),
                    ),
                  )
                      .toList(),

                  onChanged: (value) {
FocusScope.of(context).requestFocus(FocusNode());
                    if (value == null) return;

                    leavePassageController.idSalaryMonth.value = value;

                    // 🔥 FIND SELECTED MODEL
                    final selected = leavePassageController.workYearMonthsList.firstWhere(
                          (e) => e.idSalaryMonth?.toString() == value,
                    );

                    // 🔥 SPLIT MONTH & YEAR
                    leavePassageController.splitMonthYear(
                      selected.monthName,  selected.idWorkYEar.toString(),
                    );
                  },
                    ));
              }),
              SizedBox(height: 15.0),
              Text(
              "Remark",
                style: AppTextStyles().textStyle14Black,
              ),
              SizedBox(height: 10.0),
              Container(
                decoration: boxDecoration(color: Colors.grey.shade100,radius: 10.0),
                child: customTextField(
                  controller: leavePassageController.remarkController,
                  isIconVisible: false,
                  isEnable: true,
                  maxLine: 4,
                  maxLength: 200,
                  hintText: "",
                  onChanged: (val) {},
                  validator: (value) {
                    return null;
                  },
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.multiline,
                  icon: Icons.email_outlined,
                ),
              ),
              SizedBox(height: 15.0),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => context.go(
                      "/$routeDashboard/$routeLeavePassage",
                    ),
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
    if (leavePassageController.isLoading.value) {
    return Center(child: CircularProgressIndicator(color: AppColors().blueColor));
    }
    return
                  GestureDetector(
                    onTap: (){
      FocusScope.of(context).requestFocus(FocusNode());
      leavePassageController.saveLeavePassage(context);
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
                  );})
                ],
              ),
            ],
          ),
        ),
      );
  }
  Widget profileWidget(String name, String role, String image) {
    return Row(
        children: [
          image.isEmpty
              ? CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage(AppImages.profileImage),
            backgroundColor: Colors.grey.shade200,
          )
              : CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey.shade200,
            child: ClipOval(child: base64ImageWidget(base64: image)),
          ),
          SizedBox(width: 10.0),
          Expanded(child:
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                name,
                style: AppTextStyles().textStyle14BlackBold,
              ),
              Text(role, style: AppTextStyles().textStyle12Black),
            ],
          )
          ),
        ],
    );
  }
}
