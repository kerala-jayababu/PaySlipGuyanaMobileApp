import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/login/data/repositories/login_repository.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class LoginController extends GetxController {
  final LoginRepository loginRepository;
  LoginController(this.loginRepository);
  var isLoading = false.obs;
  TextEditingController emailController = TextEditingController();
  RxString base64Image = "".obs;
  final box = GetStorage();
  @override
  void onInit() {
    super.onInit();
    base64Image.value = box.read("company_logo") ?? "";
  }

  void sentOTP(BuildContext context) async {
    try {
      isLoading(true);

      final email = emailController.text.trim();

      final result = await loginRepository.getOTP(email);

      if (result.isSuccess && result.data != null) {

        final otpData = result.data!;

        if (otpData.idEmployee != 0) {

          // ✅ OTP Sent Successfully
          showSnackBar(
            bgColor: Colors.green,
            message: otpData.message,
            context: context,
          );

          context.go("/$routeOTP?email=$email");

        } else {

          // ❌ Unauthorized Email
          showSnackBar(
            bgColor: Colors.red,
            message: otpData.otp,
            context: context,
          );
        }

      } else {

        // ❌ API Failure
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

}
