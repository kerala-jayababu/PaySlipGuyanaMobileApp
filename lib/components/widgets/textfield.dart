import 'package:flutter/material.dart';
import 'package:payslipguyana/config/app_text_styles.dart';

Widget customTextField(
    {keyboardType,
    hintText,
    maxLine,
    maxLength,
    controller,
    onChanged,
    validator,
      isIconVisible,
    textInputAction, isEnable, icon}) {
  return  TextFormField(
        keyboardType: keyboardType,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: textInputAction,
        maxLines: maxLine,
    autovalidateMode: AutovalidateMode.onUserInteraction,
        maxLength: maxLength,
        textAlign: TextAlign.start,
        controller: controller,
        enabled: isEnable,
        style:  AppTextStyles().textStyle14Black,
        obscureText: false,
        onChanged: onChanged,
        scrollPadding: EdgeInsets.zero,
        validator: validator,
        cursorColor: Colors.black,
decoration: InputDecoration(
            hintText: hintText,
            fillColor: Colors.white,
            hintStyle: AppTextStyles().textStyle12Black54,
            prefixIcon: isIconVisible?Icon(
                icon,
                size: 20.0,
                color: Colors.black):null,
            counterText: "",
            focusedBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                borderSide: BorderSide(color: Colors.grey.shade800, width: 0.0), gapPadding: 0.0),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10.0)),
                borderSide: BorderSide(color: Colors.grey.shade500, width: 0.0),
                gapPadding: 0.0),
            disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10.0)),
                borderSide: BorderSide(color: Colors.grey.shade500, width: 0.0),
                gapPadding: 0.0),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10.0)),
                borderSide: BorderSide(color: Colors.grey.shade500, width:0.0),
                gapPadding: 0.0),
            contentPadding: const EdgeInsets.all(10.0)),
               // left: 10.0, right: 10.0, top: 0.0, bottom: 0.0)),
      );
}
