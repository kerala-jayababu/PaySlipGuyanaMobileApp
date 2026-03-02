import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/splash/data/models/splash_model.dart';
import 'package:payslipguyana/components/splash/data/repositories/splash_repository.dart';
import 'package:payslipguyana/components/widgets/button.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/app_version.dart';
import 'package:payslipguyana/utils/open_playstore.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class SplashController extends GetxController {

  final SplashRepository splashRepository;

  SplashController(this.splashRepository);

  var isLoading = false.obs;

  RxString base64Image = "".obs;
  final box = GetStorage();
  RxList<SplashData> splashData = <SplashData>[].obs;


  @override
  void onInit() {
    super.onInit();
    base64Image.value = box.read("company_logo") ?? "";
  }



  void fetchSystemParametersUrlData(BuildContext context) async {
    try {
      isLoading(true);

      final result = await splashRepository.fetchSplashData();

      if (result.isSuccess && result.data != null) {
        splashData.value = result.data!.data ?? [];
        // 🔍 Find CompanyName parameter
        final mobileAppLogo = splashData.firstWhereOrNull((e) => e.parameterName == "MobileAppLogo");
        final mobileAppVersion = splashData.firstWhereOrNull((e) => e.parameterName == "MobileAppVersion");
        if (mobileAppLogo != null &&
            mobileAppLogo.parameterBinaryValue != null &&
            mobileAppLogo.parameterBinaryValue!.isNotEmpty) {
          // ✅ Save globally
          base64Image.value = mobileAppLogo.parameterBinaryValue!;

          // ✅ Save locally (for all pages & app restart)
          box.write("company_logo", mobileAppLogo.parameterBinaryValue);


          bool loggedIn = await SharedPrefManager.shared.getLoginStatus();

        String versionName=  await getAppVersion();
        //print("versionName $versionName");
          //print("mobileAppVersion ${mobileAppVersion!.parameterValue}");

        if(versionName==mobileAppVersion!.parameterValue){
          if (loggedIn) {
            context.go("/$routeDashboard");
          } else {
            context.go("/$routeLogin");
          }
        }else{
          showForceUpdateBottomSheet(context);
        }
        }
      } else {
        splashData.clear();
        showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );
      }
    } catch (e) {
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );
    } finally {
      isLoading(false);
    }
  }
  void showForceUpdateBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isDismissible: false, // ❌ tap outside
      enableDrag: false,    // ❌ swipe down
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.system_update, size: 48,color: Colors.blue),
                const SizedBox(height: 12),
                Text(
                  "Update Required",
                    style: AppTextStyles().textStyle14BlackBold
                ),
                const SizedBox(height: 8),
            Text(
                  "A new version of the app is available. Please update to continue.",
                  textAlign: TextAlign.center,  style: AppTextStyles().textStyle14Black
                ),
                const SizedBox(height: 20),
                customButton(
                  context: context,onButtonPress: (){ openPlayStore();},buttonText: "Update"
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
