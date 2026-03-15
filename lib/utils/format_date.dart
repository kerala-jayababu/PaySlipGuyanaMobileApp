import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

String formatDateToString(DateTime? dateTime) {
  try {
    if (dateTime == null) return "";

    return DateFormat('MM-dd-yyyy').format(dateTime);
  } catch (e) {
    // Optional: log error
    //debugprint("formatDate error: $e");
    return "";
  }
}

String formatDateToString2(DateTime? dateTime) {
  try {
    if (dateTime == null) return "";

    return DateFormat('EEE hh:mm aa').format(dateTime);
  } catch (e) {
    // Optional: log error
    //debugPrint("formatDate error: $e");
    return "";
  }
}

String formatDate(String? dateTime) {
  try {
    if (dateTime == null || dateTime.isEmpty) return "";

    final DateTime parsed = DateTime.parse(dateTime);
    return DateFormat('MM-dd-yyyy').format(parsed);
  } catch (e) {
    //debugPrint("formatDate error: $e");
    return "";
  }
}

String formatDate2(String? dateTime) {
  try {
    if (dateTime == null || dateTime.isEmpty) return "";
    final DateTime parsed = DateTime.parse(dateTime);
    return DateFormat('MM/dd/yyyy').format(parsed);
  } catch (e) {
    //debugPrint("formatDate error: $e");
    return "";
  }
}

String formatDate3(String? dateTime) {
  try {
    if (dateTime == null || dateTime.isEmpty) return "";
    final DateTime parsed = DateTime.parse(dateTime);
    return DateFormat('yyyy-MM-dd').format(parsed);
  } catch (e) {
    //debugPrint("formatDate error: $e");
    return "";
  }
}

String formatDateString(var dateTime) {
  try {
    if (dateTime == null || dateTime.isEmpty) return "";
    final DateTime parsed = DateTime.parse(dateTime);
    final String formattedDate = DateFormat('MM-dd-yyyy').format(parsed);
    return formattedDate;
  } catch (e) {
    //debugPrint("formatDate error: $e");
    return "";
  }
}

String convertDateFormat(String date) {
  try {
    final inputFormat = DateFormat('MM-dd-yyyy');
    final outputFormat = DateFormat('yyyy-MM-dd');

    final parsedDate = inputFormat.parse(date);
    return outputFormat.format(parsedDate);
  } catch (e) {
    return "";
  }
}

String formatTimeOfDay(TimeOfDay? time) {
  if (time == null) return "";

  final hour = time.hour.toString().padLeft(2, '0');
  final minute = time.minute.toString().padLeft(2, '0');

  return "$hour:$minute:00";
}
/*TimeOfDay convertStringToTimeOfDay(String time) {
  try {
    final format = DateFormat("hh:mm a");
    final dateTime = format.parse(time);

    return TimeOfDay(
      hour: dateTime.hour,
      minute: dateTime.minute,
    );
  } catch (e) {
    return TimeOfDay.now(); // or handle differently
  }
}*/
TimeOfDay convertUtcToTimeOfDay(String utcTime) {
  //print("utcTime $utcTime");
  try {
    final localDateTime = DateTime.parse("${utcTime}Z");//.toLocal();
    //print("localDate.hour ${localDateTime.hour}");
    return TimeOfDay(
      hour: localDateTime.hour,
      minute: localDateTime.minute,
    );

  } catch (e) {
    return TimeOfDay.now();
  }
}

String convertToIsoUtc(String entryDate, String entryTime) {
  try {
    // Combine date + time
    final combined = "$entryDate $entryTime";

    // Your input format
    final inputFormat = DateFormat("MM-dd-yyyy hh:mm a");

    // Parse as local DateTime
    final localDateTime = inputFormat.parse(combined);

    // Convert to UTC
   // final utcDateTime = localDateTime.toUtc();

    // Return ISO 8601 string
    return localDateTime.toIso8601String();
  } catch (e) {
    //print("###Exception#### $e");
    return "";
  }
}
String convertUtcToLocalTime(String utcString) {
  //final localDateTime = DateTime.parse("${utcString}Z").toLocal();
  final localDateTime = DateTime.parse(utcString);
  return DateFormat('hh:mm a').format(localDateTime);
}