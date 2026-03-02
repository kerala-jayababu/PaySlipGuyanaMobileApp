import 'package:flutter/material.dart';
import 'package:payslipguyana/config/app_text_styles.dart';

Future<DateTime?> showDatePickerWithTitle(
    BuildContext context, {
      required String title,
      required DateTime initialDate,
      required DateTime firstDate,
      required DateTime lastDate,
    }) {
  DateTime tempDate = initialDate;

  return showDialog<DateTime>(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        title: Text(
          title,
          style: AppTextStyles().textStyle14BlackBold
        ),
        contentPadding: EdgeInsets.zero,
        content: SizedBox(
          width: double.maxFinite,
          child: CalendarDatePicker(
            initialDate: initialDate,
            firstDate: firstDate,
            lastDate: lastDate,
            onDateChanged: (date) {
              tempDate = date;
              Navigator.pop(context, tempDate);
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel",style: AppTextStyles().textStyle14Black)
          ),
         /* ElevatedButton(
            onPressed: () => Navigator.pop(context, tempDate),
              child: Text("Ok",style: AppTextStyles().textStyle14Black)
          ),*/
        ],
      );
    },
  );
}
