import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/dashboard/controller/dashboard_controller.dart';
import 'package:payslipguyana/components/profile/ui/view.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({Key? key}) : super(key: key);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async{
      Get.put(DashboardController());
      Get.find<DashboardController>().selectedIndex(0);
      return false;
    },
    child:DefaultTabController(
        length: 4,
        child: Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors().bgWhiteColor,
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar.gradient(
        title:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              AppStrings.profile,
              style: AppTextStyles().textStyle14WhiteBold,
            ),
          ],
        ) ,
        actions: [ //IconButton(onPressed: (){}, icon: Icon(Icons.edit,size: 20.0,color: Colors.white))
        ],
        centerTitle: false,
        showBack: false,
        leading:IconButton(onPressed:(){
          Get.put(DashboardController());
          Get.find<DashboardController>().selectedIndex(0);
        },
            icon: Icon(Icons.arrow_back,size: 20.0,color: Colors.white,)
        ),
      ),
      body: ProfileDetailScreenView()),
    )
    );
  }
}

