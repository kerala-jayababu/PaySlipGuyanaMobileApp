import 'dart:io';

import 'package:flutter/material.dart';

Widget assetImage({image,width,height,boxFit,borderRadius,imageColor}){
  return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
  child: Image.asset(
      image,
    color: imageColor,
    fit: boxFit,
    height:height,
    width: width,

  ));
}

Widget fileImage({File? image,width,height,boxFit,borderRadius}){
  return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.file(File(image!.path),fit: boxFit,
        height:height,
        width: width,));
}