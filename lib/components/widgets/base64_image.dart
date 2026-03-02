import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:payslipguyana/config/image_path.dart';
import 'dart:typed_data';

Widget base64ImageWidget({
  required String? base64,
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
}) {
  if (base64 == null || base64.isEmpty) {
    return Image.asset(AppImages.profileImage);
  }
  try {
    // Remove data URI prefix if present
    final cleaned = base64.contains(',')
        ? base64.split(',').last
        : base64;

    final Uint8List bytes = base64Decode(cleaned);

    return Image.memory(
      bytes,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, __, ___) {
        return Image.asset(AppImages.profileImage);
      },
    );
  } catch (e) {
    // 🔥 Any invalid Base64 ends up here safely
    return Image.asset(AppImages.profileImage);
  }
}
