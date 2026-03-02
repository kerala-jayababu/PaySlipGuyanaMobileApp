import 'package:flutter/material.dart';
enum DeviceType { isPhone, isTablet }
DeviceType getDeviceType() {
  final data = MediaQueryData.fromView(WidgetsBinding.instance.window);
  return data.size.shortestSide < 550 ? DeviceType.isPhone : DeviceType.isTablet;
}