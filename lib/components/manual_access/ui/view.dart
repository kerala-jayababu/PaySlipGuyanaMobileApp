import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/manual_access/controller/manual_access_controller.dart';
import 'package:payslipguyana/components/manual_access/data/repositories/manual_access_repository.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/components/widgets/button.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/image_path.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/size_config.dart';
import 'package:payslipguyana/utils/format_date.dart';

class ManualAccessScreen extends StatefulWidget {
  ManualAccessScreen({Key? key}) : super(key: key);

  @override
  State<ManualAccessScreen> createState() => _ManualAccessScreenState();
}

class _ManualAccessScreenState extends State<ManualAccessScreen> {
  final ManualAccessController manualAccessController = Get.put(
    ManualAccessController(ManualAccessRepository()),
  );

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
   // manualAccessController.loadUserProfile();
    manualAccessController.getTodayDate(context);
  }

  @override
  Widget build(BuildContext buildContext) {
    final double topPadding = MediaQuery.of(buildContext).padding.top;

    return GestureDetector(
        onTap: () {
      FocusScope.of(context).requestFocus(FocusNode());},
    child:Padding(
      padding: EdgeInsets.only(top: topPadding, bottom: 15.0),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  /*Obx(() {
                    return profileWidget(
                      manualAccessController.userName.value,
                      manualAccessController.userRole.value,
                      manualAccessController.userImage.value,
                    );
                  }),*/
                  requestWidget(),
                ],
              ),
            ),
          ),
          Obx(() {
            return manualAccessController.isSubmitDisable.value
                ? SizedBox()
                : !manualAccessController.isSubmitEnabled.value
                ? Container(
                    decoration: boxDecoration(
                      color: Colors.grey.shade100,
                      radius: 10.0,
                    ),
                    width: SizeConfig.getDeviceWidth(context),
                    margin: EdgeInsets.only(left: 15.0, right: 15.0),
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(15.0),
                    child: Text(
                      "Submit Request",
                      style: AppTextStyles().textStyle14Black54,
                    ),
                    // ),
                  )
                : manualAccessController.isSubmitLoading.value
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(color: AppColors().blueColor),
                    ],
                  )
                : Padding(
                    padding: EdgeInsets.only(left: 15.0, right: 15.0),
                    child: customButton(
                      onButtonPress: () {
                        FocusScope.of(context).requestFocus(FocusNode());
                        manualAccessController.forgotAccessCardMissingEntry(context,);
                      },
                      buttonText: "Submit Request",
                      context: buildContext,
                    ),
                  );
          }),
        ],
      ),
    ));
  }

  Widget profileWidget(String name, String role, String image) {
    return Container(
      padding: EdgeInsets.all(15.0),
      color: Colors.white,
      child: Row(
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
                Text(
                  name,
                  style: AppTextStyles().textStyle14BlackBold,
                ),
                Text(role, style: AppTextStyles().textStyle12Black),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget requestWidget() {
    return Obx(() {
      if (manualAccessController.isLoading.value) {
        return Center(
          child: Padding(
              padding: EdgeInsets.all(20.0),
              child: CircularProgressIndicator(color: AppColors().blueColor)),
        );
      }

      final records = manualAccessController.accessData;

      if (records.length>1) {
        return SizedBox();
      }
      return Padding(
        padding: EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            /* Text(
            "Request Details",
            style: AppTextStyles().textStyle14Black,
          ),
          SizedBox(height: 15.0),*/
            titleText("Date"),
            SizedBox(height: 10.0),
            Container(
              decoration: boxDecoration(
                color: Colors.grey.shade100,
                radius: 10.0,
              ),
              padding: EdgeInsets.all(15.0),
              child: Row(
                children: [
                  Icon(Icons.calendar_month, color: Colors.black, size: 20.0),
                  SizedBox(width: 10.0),
                  Obx(() {
                    return Text(
                      manualAccessController.todayDate.value.isEmpty
                          ? ""
                          : manualAccessController.todayDate.value,
                      style: AppTextStyles().textStyle14Black54,
                    );
                  }),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            titleText("Entry Time"),
            SizedBox(height: 10.0),
            manualAccessController.isEntryTimeFromAPI.value?
           Container(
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
                        manualAccessController
                            .selectedEntryTimeText
                            .value
                            .isEmpty
                            ? "Select time"
                            :convertUtcToLocalTime(
                        manualAccessController
                            .selectedEntryTimeText
                            .value,
                         ),
                        style: AppTextStyles().textStyle14Black54,
                      );
                    }),
                  ],
                ),
            ):
            GestureDetector(
              onTap: (){   FocusScope.of(context).requestFocus(FocusNode());
              manualAccessController.pickTime(true, context);},
              child: Container(
                decoration: boxDecorationBorder(
                  color: AppColors().bgWhiteColor,
                  borderColor: Colors.grey.shade300,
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
                        manualAccessController
                                .selectedEntryTimeText
                                .value
                                .isEmpty
                            ? "Select time"
                            :
                                manualAccessController
                                    .selectedEntryTimeText
                                    .value,
                        style: AppTextStyles().textStyle14Black54,
                      );
                    }),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.0),
            manualAccessController.isEntryTimeFromAPI.value==false?
            SizedBox():
            titleText("Exit Time"),
            manualAccessController.isEntryTimeFromAPI.value==false?
            SizedBox():
            SizedBox(height: 10.0),
            manualAccessController.isEntryTimeFromAPI.value==false?
                SizedBox():
            manualAccessController.isExitTimeFromAPI.value?
           Container(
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
                        manualAccessController
                            .selectedExitTimeText
                            .value
                            .isEmpty
                            ? "Select time"
                            : convertUtcToLocalTime(
                        manualAccessController
                            .selectedExitTimeText
                            .value,
                         ),
                        style: AppTextStyles().textStyle14Black54,
                      );
                    }),
                  ],
                ),
            ):
            GestureDetector(
              onTap: () {
                  FocusScope.of(context).requestFocus(FocusNode());
                  manualAccessController.pickTime(false, context);},
              child: Container(
                decoration: boxDecorationBorder(
                  color: AppColors().bgWhiteColor,
                  borderColor: Colors.grey.shade300,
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
                        manualAccessController
                                .selectedExitTimeText
                                .value
                                .isEmpty
                            ? "Select time"
                            : manualAccessController.selectedExitTimeText.value,

                        style: AppTextStyles().textStyle14Black54,
                      );
                    }),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15.0),
            Obx(() {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        titleText("Reason"),
                        SizedBox(height: 10.0),
                        customTextField(
                          controller: manualAccessController.reasonController,
                          isIconVisible: false,
                          isEnable: manualAccessController.isReasonEnable.value,
                          maxLine: 4,
                          maxLength: 250,
                          hintText: "",
                          onChanged: (val) {
                            manualAccessController.reasonText.value = val;
                          },
                          validator: (value) {
                            return null;
                          },
                          textInputAction: TextInputAction.done,
                          keyboardType: TextInputType.multiline,
                          icon: Icons.email_outlined,
                        ),
                      ],
                    );
            }),
          ],
        ),
      );
    });
  }

  Widget titleText(String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles().textStyle14Black),
        SizedBox(width: 2.0),
        Text("*", style: AppTextStyles().textStyle14Red),
      ],
    );
  }
}
