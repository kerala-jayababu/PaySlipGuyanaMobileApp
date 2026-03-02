import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/dashboard/controller/dashboard_controller.dart';
import 'package:payslipguyana/components/notification/ui/view.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({Key? key}) : super(key: key);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async{
          Get.put(DashboardController());
          Get.find<DashboardController>().selectedIndex(0);
          return false;
        },
    child:Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors().bgWhiteColor,
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar.gradient(
        title: Text(
              AppStrings.notifications,
              style: AppTextStyles().textStyle14WhiteBold,
            ),

        actions: [],
        centerTitle: false,
        showBack: false,
        leading:IconButton(onPressed: (){
          Get.put(DashboardController());
          Get.find<DashboardController>().selectedIndex(0);
        },
            icon: Icon(Icons.arrow_back,size: 20.0,color: Colors.white,)
        ),
      ),
      body: NotificationScreenView(),
    ));
  }
}

