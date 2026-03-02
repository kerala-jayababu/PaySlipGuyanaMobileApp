import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/dashboard/controller/dashboard_controller.dart';
import 'package:payslipguyana/components/home/ui/home_screen.dart';
import 'package:payslipguyana/components/notification/ui/notification.dart';
import 'package:payslipguyana/components/profile/ui/profile_detail.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final DashboardController dashboardController = Get.put(DashboardController(), permanent: true);

  List<Widget> homeWidget=[
    HomeScreen(),
    NotificationScreen(),
    ProfileScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => homeWidget[dashboardController.selectedIndex.value]),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
        backgroundColor: AppColors().bgWhiteColor,
        currentIndex: dashboardController.selectedIndex.value,
        onTap: dashboardController.changeTab,
        selectedLabelStyle: AppTextStyles().textStyle12Blue,
        unselectedLabelStyle: AppTextStyles().textStyle12Black45,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black45,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label:AppStrings.home),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none_rounded), label: AppStrings.notification),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: AppStrings.profile),
        ],
      )),
    );
  }
}
