import 'package:flutter/material.dart';
import 'package:intl/intl.dart';


String formatTimeToAmPm(String time) {
  final inputFormat = DateFormat("HH:mm:ss"); // 24-hour input
  final outputFormat = DateFormat("hh:mm aa"); // 12-hour output
  final dateTime = inputFormat.parse(time);
  return outputFormat.format(dateTime).toLowerCase();
}

TimeOfDay? parseTimeOfDay(String? time) {
  if (time == null || time.isEmpty) return null;


  final parts = time.split(':');
  return TimeOfDay(
    hour: int.parse(parts[0]),
    minute: int.parse(parts[1]),
  );
}