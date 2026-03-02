import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/otp/data/repositories/otp_repository.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class OTPController extends GetxController {
  final OTPRepository otpRepository;

  OTPController(this.otpRepository);

  var isLoading = false.obs;
  var isResentLoading = false.obs;
  TextEditingController otpTextController = TextEditingController();
  RxString base64Image = "".obs;
  final box = GetStorage();
  @override
  void onInit() {
    super.onInit();
    base64Image.value = box.read("company_logo") ?? "";
  }
  Future<bool> validOTP(String emailAddress, BuildContext context) async {
    try {
      isLoading(true);

      final result = await otpRepository.validOTP(
        emailAddress,
        otpTextController.text.trim(),
      );

      if (result.isSuccess && result.data?.data != null) {
        final user = result.data!.data!; // ✅ Data object

        // 🔐 Save login session
        await SharedPrefManager.shared.setToken(user.token ?? "");
        await SharedPrefManager.shared
            .setUserID(user.idEmployee?.toString() ?? "");
        await SharedPrefManager.shared.setUserEmail(user.email ?? "");
        await SharedPrefManager.shared.setUserName(user.name ?? "");
        await SharedPrefManager.shared.setUserRole(user.role ?? "");
        await SharedPrefManager.shared.setUserImage(user.attachmentBlob ?? "");
        await SharedPrefManager.shared.setLoginStatus(true);

        showSnackBar(
          bgColor: Colors.green,
          message: result.msg,
          context: context,
        );

        context.go("/$routeDashboard");
        return true;
      } else {
        showSnackBar(
          bgColor: Colors.red,
          message: result.msg,
          context: context,
        );
        return false;
      }
    } catch (e) {
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );
      return false;
    } finally {
      isLoading(false);
    }
  }

  void resentOTP(String emailController, BuildContext context) async {
    try {
      isResentLoading(true);
      await otpRepository.resentOTP(emailController).then((value) {
        if (value.isSuccess) {
          showSnackBar(
            bgColor: Colors.green,
            message: value.msg,
            context: context,
          );
          context.go("/$routeOTP?email=${emailController}");
        } else {
          showSnackBar(
            bgColor: Colors.red,
            message: value.error,
            context: context,
          );
        }
      });
    } catch (e) {
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );
    } finally {
      isResentLoading(false);
    }
  }
}
