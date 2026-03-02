import 'package:flutter/material.dart';
import 'dart:math';

class SizeConfig{
  static getDeviceHeight(BuildContext context){
    return MediaQuery.of(context).size.height;
  }
  static getDeviceWidth(BuildContext context){
    return MediaQuery.of(context).size.width;
  }

  bool isTablet(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final diagonal = sqrt(size.width * size.width + size.height * size.height);
    return diagonal > 1100; // threshold for tablets
  }

}

