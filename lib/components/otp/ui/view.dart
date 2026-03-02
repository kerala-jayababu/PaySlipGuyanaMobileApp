import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/otp/controllers/otp_controllers.dart';
import 'package:payslipguyana/components/otp/data/repositories/otp_repository.dart';
import 'package:payslipguyana/components/widgets/base64_image.dart';
import 'package:payslipguyana/components/widgets/button.dart';
import 'package:payslipguyana/components/widgets/textfield.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';

class OTPView extends StatefulWidget {
  OTPView({required this.emailAddress,Key? key}) : super(key: key);
  String emailAddress;
  @override
  State<OTPView> createState() => _OTPViewState();
}

class _OTPViewState extends State<OTPView> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final otpController = Get.put(OTPController(OTPRepository()));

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
                              return otpController.base64Image.value.isEmpty?
                              CircularProgressIndicator(
                                color: AppColors().blueColor,
                              ):base64ImageWidget(
                              base64: otpController.base64Image.value,
                                height: 80.0,
                              );
                            })
                          ],
                        ),
                        SizedBox(height: 20.0),
                        Container(
                          decoration: boxDecorationBorder(
                              borderColor: Colors.blue.shade500,
                              radius: 10.0,color: Colors.blue.shade50),
                          padding: EdgeInsets.all(10.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Icon(Icons.done,color:Colors.blue.shade500,size: 15.0),
                              SizedBox(width: 5.0),
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    "OTP send to ${widget.emailAddress}",
                                    style: AppTextStyles().textStyle12Black,
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      context.go("/$routeLogin");
                                    },
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero,              // removes extra padding
                                      minimumSize: const Size(0, 0),
                                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: Text(
                                      "Change email",
                                      style: AppTextStyles().textStyle12Blue,
                                    ),
                                  ),
                                ],
                              ))
                            ],
                          ),
                        ),
                        SizedBox(height: 20.0),
                        Text(
                          "Enter OTP",
                          style: AppTextStyles().textStyle14BlackBold,
                        ),
                        const SizedBox(height: 10.0),
                        customTextField(
                          controller: otpController.otpTextController,
                          isIconVisible: false,
                          isEnable: true,
                          maxLength: 50,
                          hintText: "",
                          onChanged: (val) {},
                          validator: (value) {
                            if (value!.trim().toString().isEmpty) {
                              return 'Please enter your OTP';
                            }
                            return null;
                          },
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.name,
                          icon: Icons.email_outlined,
                        ),
                        const SizedBox(height: 15.0),
    Obx(() {
    return otpController.isLoading.value
    ? Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    CircularProgressIndicator(color: AppColors().blueColor)
    ],
    )
        :
    customButton(
                          context: context,
                          buttonText: "Sign In",
                          onButtonPress: () async {
                            FocusScope.of(context).requestFocus(FocusNode());
                            if (_formKey.currentState!.validate()) {
                              otpController.validOTP(widget.emailAddress, context).then((val){
                                  otpController.otpTextController.clear();
                                });
                            }
                          },
                        );}),
                        SizedBox(height: 10.0),
                        Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              otpController.isResentLoading.value
                                  ? SizedBox(
                                height: 20.0,width: 20.0,child:  CircularProgressIndicator(color: AppColors().blueColor))
                                  :
                              TextButton(
                                onPressed: () {
                                  otpController.resentOTP(widget.emailAddress,context);
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,              // removes extra padding
                                  minimumSize: const Size(0, 0),
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  "Don't receive the code? Resend OTP",
                                  textAlign: TextAlign.center,
                                  style: AppTextStyles().textStyle12BlackBold,
                                ),
                              ),
                            ])

                      ],
                    ),
                  ),
                  /*SizedBox(height: 15.0),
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
