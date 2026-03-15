import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/edit_leave_passage/controller/edit_leave_passage_controller.dart';
import 'package:payslipguyana/components/leave_passage/data/models/leave_passage_model.dart';
import 'package:payslipguyana/components/leave_passage/data/repositories/leave_passage_repository.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/image_path.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';

class EditLeavePassageScreen extends StatefulWidget {
  EditLeavePassageScreen({
    required this.leavePassageID,
    required this.leavePassageData,
    required this.idSalaryMonth,
    Key? key,
  }) : super(key: key);
  String leavePassageID;
  String idSalaryMonth;
  LeavePassageData leavePassageData;

  @override
  State<EditLeavePassageScreen> createState() => _EditLeavePassageScreenState();
}

class _EditLeavePassageScreenState extends State<EditLeavePassageScreen> {
  final EditLeavePassageController editLeavePassageController = Get.put(
    EditLeavePassageController(LeavePassageRepository()),
  );

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    editLeavePassageController.loadUserProfile().then((val) {
      editLeavePassageController.fetchSalaryMonthList(
        widget.idSalaryMonth,
        widget.leavePassageData.remarks!,
        context,
      );
    });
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
            SizedBox(height: 15.0),
            /*Obx(() {
              return profileWidget(
                editLeavePassageController.userName.value,
                editLeavePassageController.userRole.value,
                editLeavePassageController.userImage.value,
              );
            }),
            SizedBox(height: 20.0),*/
            Text("Salary Month", style: AppTextStyles().textStyle14Black),
            SizedBox(height: 5.0),
            Obx(() {
              if (editLeavePassageController.isMonthsLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors().blueColor,
                  ),
                );
              }

              final records = editLeavePassageController.salaryMonthsList;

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
                  value:
                      editLeavePassageController.salaryMonthsList.any(
                        (e) =>
                            e.idSalaryMonth?.toString() ==
                            editLeavePassageController.idSalaryMonth.value,
                      )
                      ? editLeavePassageController.idSalaryMonth.value
                      : null,

                  items: editLeavePassageController.salaryMonthsList
                      .map(
                        (month) => DropdownMenuItem<String>(
                          value: month.idSalaryMonth?.toString(),
                          child: Text(
                            month.salaryMonthText ?? "",
                            style: AppTextStyles().textStyle12Black,
                          ),
                        ),
                      )
                      .toList(),

                  onChanged: (value) {
FocusScope.of(context).requestFocus(FocusNode());
                    if (value == null) return;

                    editLeavePassageController.idSalaryMonth.value = value;

                    // 🔥 FIND SELECTED MODEL
                    final selected = editLeavePassageController.salaryMonthsList
                        .firstWhere(
                          (e) => e.idSalaryMonth?.toString() == value,
                        );

                    // 🔥 SPLIT MONTH & YEAR
                    editLeavePassageController.splitMonthYear(
                      selected.salaryMonthText
                    );
                  },
                ),
              );
            }),
            SizedBox(height: 15.0),
            Text("Remark", style: AppTextStyles().textStyle14Black),
            SizedBox(height: 10.0),
            Container(
              decoration: boxDecoration(
                color: Colors.grey.shade100,
                radius: 10.0,
              ),
              child: customTextField(
                controller: editLeavePassageController.remarkController,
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
                  onTap: () =>
                      context.go("/$routeDashboard/$routeLeavePassage"),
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
                  if (editLeavePassageController.isLoading.value) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors().blueColor,
                      ),
                    );
                  }
                  return GestureDetector(
                    onTap: () {
                      FocusScope.of(context).requestFocus(FocusNode());
                      editLeavePassageController.updateLeavePassage(
                        widget.leavePassageID,
                        widget.leavePassageData,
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
                        "Update",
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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(name, style: AppTextStyles().textStyle14BlackBold),
              Text(role, style: AppTextStyles().textStyle12Black),
            ],
          ),
        ),
      ],
    );
  }
}
