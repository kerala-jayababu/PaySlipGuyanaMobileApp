import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/splash/controller/splash_controller.dart';
import 'package:payslipguyana/components/splash/data/repositories/splash_repository.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/config/image_path.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SplashController splashController = Get.put(
    SplashController(SplashRepository()),
  );
  final box = GetStorage();

  @override
  void initState() {
    super.initState();
    /* String base64Image = box.read("company_logo") ?? "";
   if(base64Image.isEmpty){
     splashController.fetchSystemParametersUrlData(context);
   }else{
     Future.delayed(const Duration(seconds: 2), () {
       checkIsLogin();
     });
   }*/
    splashController.fetchSystemParametersUrlData(context);
  }

  checkIsLogin() async {
    bool loggedIn = await SharedPrefManager.shared.getLoginStatus();

    if (!mounted) return; // prevents crash if widget disposed

    if (loggedIn) {
      context.go("/$routeDashboard");
    } else {
      context.go("/$routeLogin");
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemUiOverlayStyle(
      statusBarColor: AppColors().bgWhiteColor,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.dark,
    );
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors().bgWhiteColor,
        body: Center(
          child: Obx(() {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                splashController.base64Image.value.isNotEmpty
                    ? base64ImageWidget(
                        base64: splashController.base64Image.value,
                        height: 200.0,
                  fit: BoxFit.contain
                      )
                    : SizedBox(),
                SizedBox(height: 20.0),
                splashController.isLoading.value
                    ? CircularProgressIndicator(color: AppColors().blueColor)
                    : SizedBox(),
              ],
            );
          }),
        ),
      ),
    );
  }
}
