import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/size_config.dart';

class ShowAlert {
  ShowAlert.internal();

  static ShowAlert alert = ShowAlert.internal();

  factory ShowAlert() => alert;

  showAlertDialog({
    required BuildContext context,
    required String msg,
    required String buttonText,
    required String titleText,
    VoidCallback? onClick,
  }) {
    Widget okButton = TextButton(
      onPressed: onClick,
      child:Text(
          buttonText,style: AppTextStyles().textStyle14Black,
          textAlign: TextAlign.start),
    );
    AlertDialog alert = AlertDialog(
      title:Text(
        titleText,style: AppTextStyles().textStyle14Black,),
      content: SizedBox(
          width: SizeConfig.getDeviceHeight(context)/1.5,
          child:Text(
            msg,style: AppTextStyles().textStyle14Black,),
        ),
      actions: [
        okButton,
      ],
    );
    // show the dialog
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return WillPopScope(
            onWillPop: ()async{
              return false;
            },
        child:alert);
      },
    );
  }


  showAlertDialog2({
    required BuildContext context,
    required String msg,
    required String okButtonText,
    required String cancelButtonText,
    required String titleText,
    VoidCallback? onClick,
  }) {
    Widget yesButton = TextButton(
      onPressed: onClick,
      child:Text(
          okButtonText,style: AppTextStyles().textStyle14Black,),
    );
    Widget noButton = TextButton(
      onPressed: (){
        Navigator.pop(context);
      },
      child:Text(
           cancelButtonText,style: AppTextStyles().textStyle14Black,),
    );
    AlertDialog alert = AlertDialog(
      title:Text(
           titleText,style: AppTextStyles().textStyle14Black,),
      content: SizedBox(
        width: SizeConfig.getDeviceHeight(context)/1.5,
        child:
        Text(
            msg,style: AppTextStyles().textStyle14Black,),
      ),
      actions: [
        yesButton,
        noButton
      ],
    );
    // show the dialog
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

}
