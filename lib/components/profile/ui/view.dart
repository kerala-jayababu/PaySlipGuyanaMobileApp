import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/profile/controller/profile_controller.dart';
import 'package:payslipguyana/components/profile/data/repositories/profile_repository.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/image_path.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/alert_dialog.dart';
import 'package:payslipguyana/utils/format_amount.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileDetailScreenView extends StatefulWidget {
  ProfileDetailScreenView({Key? key}) : super(key: key);

  @override
  State<ProfileDetailScreenView> createState() => ProfileDetailScreenState();
}

class ProfileDetailScreenState extends State<ProfileDetailScreenView>
    with SingleTickerProviderStateMixin {
  final ProfileController profileController = Get.put(
    ProfileController(ProfileRepository()),
  );
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    profileController.loadProfileDataSequentially();
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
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
      child: Obx(() {
        if (profileController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final profileDetail = profileController.profileDetail.value;
        if (profileDetail == null) {
          return Center(
            child: Text(
              "No data found",
              style: AppTextStyles().textStyle14Black,
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            profile(
              profileDetail.fullName!,
              profileDetail.designation!,
              profileDetail.department!,
              context,
            ),
            TabBar(
              controller: _tabController,
              indicatorColor: Colors.blue,
              indicatorWeight: 3,
              indicatorSize: TabBarIndicatorSize.tab,
              physics: ScrollPhysics(),
              //   padding: EdgeInsets.only(left: 15.0,right: 15.0),
              isScrollable: false,
              tabs: [
                Tab(icon: Image.asset(AppImages.basicInfoImage, width: 40)),
                Tab(icon: Image.asset(AppImages.bankAccountImage, width: 40)),
                Tab(icon: Image.asset(AppImages.qualificationImage, width: 40)),
                Tab(icon: Image.asset(AppImages.experienceImage, width: 40)),
              ],
            ),
            SizedBox(height: 10.0),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  profileBasics(
                    gender: profileDetail.gender!,
                    currentStatus: profileDetail.currentStatus!,
                    dateOfBirth: formatDate(profileDetail.dateOfBirth!),
                    emailId: profileDetail.emailId!,
                    employeeWorkType: profileDetail.employeeWorkType!,
                    joiningDate: formatDate(profileDetail.joiningDate!),
                    phoneNumber1: profileDetail.phoneNumber1!,
                    reportingTo: profileDetail.reportingTo!,
                    ssnNumber: profileDetail.ssnNumber!,
                    whatsAppNumber: profileDetail.whatsAppNumber!,
                    address: profileDetail.address!,
                  ),
                  bankDetail(),
                  qualificationDetail(),
                  experienceDetail(),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget profile(
    String name,
    String designation,
    String department,
    BuildContext context,
  ) {
    return Container(
      /* decoration: BoxDecoration(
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
      ),*/
      padding: EdgeInsets.only(left: 15.0, top: 15.0, bottom: 15.0),
      //margin: EdgeInsets.all(15.0),
      child: Row(
        children: [
          Obx(() {
            return profileController.userImage.value.isEmpty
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
                        base64: profileController.userImage.value,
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
          IconButton(
            onPressed: () {
              ShowAlert.alert.showAlertDialog2(
                titleText: "Logout",
                okButtonText: "Yes",
                cancelButtonText: "No",
                context: context,
                msg: "Are you sure want to logout?",
                onClick: () async {
                  await SharedPrefManager.shared.setLoginStatus(false);
                  SharedPreferences preferences = await SharedPreferences.getInstance();
                  await SharedPrefManager.shared.clearUserData();
                  await preferences.clear();
                  Get.deleteAll(force: true);
                  context.go('/$routeLogin');
                },
              );
            },

            icon: Image.asset(
              AppImages.logoutImage,
              width: 20.0,
              height: 20.0,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }

  Widget profileBasics({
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
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue.shade100, width: 0.5),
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
      child: SingleChildScrollView(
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
                      "Basic info",
                      style: AppTextStyles().textStyle12Black,
                    ),
                  ),
                ],
              ),
            ),
            dataWidget(title: "Email id", val: emailId, isColor: false),
            dataWidget(title: "SSN Number", val: ssnNumber, isColor: true),
            dataWidget(
              title: "Phone Number",
              val: phoneNumber1,
              isColor: false,
            ),
            dataWidget(
              title: "WhatsApp Number",
              val: whatsAppNumber,
              isColor: true,
            ),
            dataWidget(title: "Reporting To", val: reportingTo, isColor: false),
            dataWidget(
              title: "Current Status",
              val: currentStatus,
              isColor: true,
            ),
            dataWidget(
              title: "Date Of Birth",
              val: dateOfBirth,
              isColor: false,
            ),
            dataWidget(title: "Joining Date", val: joiningDate, isColor: true),
            dataWidget(title: "Gender", val: gender, isColor: false),
            dataWidget(
              title: "Employee Work Type",
              val: employeeWorkType,
              isColor: true,
            ),
            addressWidget(address: address),
          ],
        ),
      ),
    );
  }

  Widget bankDetail() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue.shade100, width: 0.5),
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
      child: SingleChildScrollView(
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
                      "Bank Details",
                      style: AppTextStyles().textStyle12Black,
                    ),
                  ),
                ],
              ),
            ),
            Obx(() {
              if (profileController.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors().blueColor,
                  ),
                );
              }

              final records = profileController.bankAccountList;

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
                padding: EdgeInsets.only(left: 10.0, right: 10.0,top: 5.0),
                physics: const ScrollPhysics(),
                itemCount: records.length,
                itemBuilder: (context, index) {
                  final record = records[index];
                  return /*GestureDetector(
                onTap: ()=>context.go("/$routeDashboard/$routeAttendanceReport/$attendanceDetail"),
                child:*/ Container(
                    decoration: boxDecorationBorder(
                      borderColor: Colors.black12,
                      color: Colors.white,
                      radius: 10.0,
                    ),
                    padding: EdgeInsets.all(15.0),
                    margin: EdgeInsets.only(bottom: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          record.bankName!,
                          style: AppTextStyles().textStyle12Black,
                        ),
                        SizedBox(height: 5.0),
                        Text(
                          "A/C No: ${record.accountNumber!}",
                          style: AppTextStyles().textStyle12Black,
                        ),
                        SizedBox(height: 5.0),
                        Text(
                          record.salaryPercentageDistributed == 0 ? "Balance in ${record.currencyCode}"
                              : record.disbursementType == "FIXEDAMOUNT" &&
                                    record.salaryPercentageDistributed > 0
                              ? record.currencyCode=="GYD"?
                          "Disbursement : GYD ${formatAmount(record.salaryPercentageDistributed)}":
                              "Disbursement : GYD ${formatAmount(record.salaryPercentageDistributed)}(in USD)"
                              : "Disbursement : GYD ${formatAmount(record.salaryPercentageDistributed)}%",
                          style: AppTextStyles().textStyle12Black,
                        ),
                        //Text(  record., style: AppTextStyles().textStyle12BlackBold),
                      ],
                    ), //),
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget qualificationDetail() {
    return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.blue.shade100, width: 0.5),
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
        child: SingleChildScrollView(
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
                  "Qualifications",
                  style: AppTextStyles().textStyle12Black,
                ),
              ),
            ],
          ),
        ),
        Obx(() {
      if (profileController.isQualificationLoading.value) {
        return Center(
          child: CircularProgressIndicator(color: AppColors().blueColor),
        );
      }

      final records = profileController.qualificationList;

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
        padding: EdgeInsets.only(left: 10.0, right: 10.0,top: 5.0),
        physics: const ScrollPhysics(),
        itemCount: records.length,
        itemBuilder: (context, index) {
          final record = records[index];
          return /*GestureDetector(
                onTap: ()=>context.go("/$routeDashboard/$routeAttendanceReport/$attendanceDetail"),
                child:*/ Container(
            decoration: boxDecorationBorder(
              borderColor: Colors.black12,
              color: Colors.white,
              radius: 10.0,
            ),
            padding: EdgeInsets.all(15.0),
            margin: EdgeInsets.only(bottom: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.school, color: Colors.blue, size: 20.0),
                    SizedBox(width: 5.0),
                    Text(
                      record.qualificationTypeName!,
                      style: AppTextStyles().textStyle13BlueBold,
                    ),
                  ],
                ),
                Text(
                  record.qualificationName!,
                  style: AppTextStyles().textStyle13BlueBold,
                ),
                SizedBox(height: 10.0),
                dataItem("Specialization", record.specialization!),
                SizedBox(height: 5.0),
                dataItem("Institute", record.institutionName!),
                SizedBox(height: 5.0),
                dataItem2(
                  "Year of Completion",
                  "${record.yearOfCompletion}",
                  record.gradeOrPercentage!.isEmpty?"":
                  "${record.gradeOrPercentage} %",
                ),
              ],
            ), //),
          );
        },
      );
    })])));
  }

  Widget experienceDetail() {
    return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.blue.shade100, width: 0.5),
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
        child: SingleChildScrollView(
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
                  "Experiences",
                  style: AppTextStyles().textStyle12Black,
                ),
              ),
            ],
          ),
        ),
        Obx(() {
      if (profileController.isExperienceLoading.value) {
        return Center(
          child: CircularProgressIndicator(color: AppColors().blueColor),
        );
      }

      final records = profileController.experienceList;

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
        padding: EdgeInsets.only(left: 10.0, right: 10.0,top: 5.0),
        physics: const ScrollPhysics(),
        itemCount: records.length,
        itemBuilder: (context, index) {
          final record = records[index];
          return /*GestureDetector(
                onTap: ()=>context.go("/$routeDashboard/$routeAttendanceReport/$attendanceDetail"),
                child:*/ Container(
            decoration: boxDecorationBorder(
              borderColor: Colors.black12,
              color: Colors.white,
              radius: 10.0,
            ),
            padding: EdgeInsets.all(15.0),
            margin: EdgeInsets.only(bottom: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.apartment, color: Colors.blue, size: 20.0),
                    SizedBox(width: 5.0),
                    Text(
                      record.companyName!,
                      style: AppTextStyles().textStyle13BlueBold,
                    ),
                  ],
                ),
                SizedBox(height: 10.0),
                dataItem("Designation : ", record.designation!),
                SizedBox(height: 5.0),
                dataItem(
                  "Period : ",
                  profileController.calculateDuration(
                    record.fromDate!,
                    record.toDate!,
                  ),
                ),
              ],
            ), //),
          );
        },
      );
    })])));
  }

  Widget dataItem(String title, String val) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: Text(title, style: AppTextStyles().textStyle12Black54),
        ),
        Text(" : ", style: AppTextStyles().textStyle12Black54),
        Expanded(
          flex: 2,
          child: Text(val, style: AppTextStyles().textStyle12Black),
        ),
      ],
    );
  }

  Widget dataItem2(String title, String val, String val2) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: Row(
            children: [
              Text(title, style: AppTextStyles().textStyle12Black54),
              SizedBox(width: 20.0),
              Text(val, style: AppTextStyles().textStyle12Black),
            ],
          ),
        ),
        Text(val2, style: AppTextStyles().textStyle12Black),
      ],
    );
  }

  Widget dataWidget({
    required String title,
    required String val,
    required bool isColor,
  }) {
    return Container(
      padding: EdgeInsets.all(10.0),
      color: isColor ? Colors.blue.shade50 : Colors.white,
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTextStyles().textStyle12Black)),
          Text(val, style: AppTextStyles().textStyle12Black),
        ],
      ),
    );
  }

  Widget addressWidget({required String address}) {
    return Padding(
      padding: EdgeInsets.only(left: 10.0, right: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 10.0),
          Text("Address", style: AppTextStyles().textStyle12Black),
          SizedBox(height: 5.0),
          Text(address, style: AppTextStyles().textStyle12Black),
          SizedBox(height: 10.0),
        ],
      ),
    );
  }
}
