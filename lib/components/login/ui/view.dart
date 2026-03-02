import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/login/controllers/login_controllers.dart';
import 'package:payslipguyana/components/login/data/repositories/login_repository.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/components/widgets/button.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/utils/validator.dart';

class LoginView extends StatefulWidget {
  LoginView({Key? key}) : super(key: key);
  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final loginController = Get.put(LoginController(LoginRepository()));

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height / 1.2,
            ),
            child: IntrinsicHeight(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: boxDecorationBorder(
                      color: Colors.white,
                      radius: 30.0,
                      borderColor: Colors.black12,
                    ),
                    padding: EdgeInsets.only(
                      left: 15.0,
                      right: 15.0,
                      top: 30.0,
                      bottom: 30.0,
                    ),
                    margin: EdgeInsets.only(left: 25.0, right: 25.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Obx(() {
                              return loginController.base64Image.value.isEmpty?
                              CircularProgressIndicator(
                                color: AppColors().blueColor,
                              ):base64ImageWidget(
                             base64: loginController.base64Image.value,
                                height: 80.0,
                              );
                            })
                          ],
                        ),
                        SizedBox(height: 20.0),
                        Text(
                          "Email",
                          style: AppTextStyles().textStyle14BlackBold,
                        ),
                        const SizedBox(height: 10.0),
                        customTextField(
                          controller: loginController.emailController,
                          isIconVisible: true,
                          isEnable: true,
                          maxLength: 50,
                          hintText: " Email address",
                          onChanged: (val) {},
                          validator: Validators.email,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.name,
                          icon: Icons.email_outlined,
                        ),
                        const SizedBox(height: 15.0),
                        Obx(() {
                          return loginController.isLoading.value
                              ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircularProgressIndicator(color: AppColors().blueColor)
                            ],
                          )
                              : customButton(
                                  context: context,
                                  buttonText: "Get OTP",
                                  onButtonPress: () async {
                                    FocusScope.of(
                                      context,
                                    ).requestFocus(FocusNode());
                                    if (_formKey.currentState!.validate()) {
                                      loginController.sentOTP(context);
                                    }
                                  },
                                );
                        }),
                      ],
                    ),
                  ),
                 /* SizedBox(height: 15.0),
                  Text(
                    "Secure login powered by OTP authentication",
                    textAlign: TextAlign.center,
                    style: AppTextStyles().textStyle12Black,
                  ),*/
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
