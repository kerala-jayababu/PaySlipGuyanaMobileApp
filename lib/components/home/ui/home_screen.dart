import 'package:flutter/material.dart';
import 'package:payslipguyana/components/dashboard/ui/drawer_view.dart';
import 'package:payslipguyana/components/home/ui/view.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/image_path.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false, // 🚫 disables back navigation
        onPopInvoked: (didPop) {
      // Optional: show toast/snackbar
      // debugPrint("Back navigation blocked");
    },
    child: Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors().bgBlueColor,
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar.gradient(
        title:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              AppStrings.payrollManagement,
              style: AppTextStyles().textStyle14WhiteBold,
            ),
          ],
        ),
        actions: [],
        centerTitle: false,
        showBack: false,
        leading:GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            _scaffoldKey.currentState!.openDrawer();
          },
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Image.asset(AppImages.menuImage, color: Colors.white),
          ),
        ),
      ),
      body: HomeScreenView(),
      drawer: DrawerMenu(),
    ));
  }
}

