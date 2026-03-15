import 'dart:io';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';
import 'package:dio/dio.dart';

class EditOvertimeRepository {

  Future<ApiResult<dynamic>> editOvertimeTransactionAPI({
    required int IdOvertimeTransaction,
    required String startDate,
    required String startTime,
    required String endDate,
    required String endTime,
    required double durationInHours,
    required String reasonForOvertime,
    required String employeeId,
    required File? file,
  }) async {
    final formData;
    if(file!=null){
      formData = FormData.fromMap({
        "IdOvertimeTransaction":IdOvertimeTransaction,
        "StartDate": startDate, // 01-20-2020
        "StartTime": startTime, // 09:00
        "EndDate": endDate, // 01-20-2020
        "EndTime": endTime, // 10:30
        "DurationInHours": durationInHours, // 90
        "ReasonForOvertime": reasonForOvertime,
        "IdEmployee": employeeId,
        "Attachment": file.path.split('/').last,
        "File": await MultipartFile.fromFile(file.path, filename: file.path.split('/').last,
        ),
      });
    }else{
      formData = FormData.fromMap({
        "IdOvertimeTransaction":IdOvertimeTransaction,
        "StartDate": startDate, // 01-20-2020
        "StartTime": startTime, // 09:00
        "EndDate": endDate, // 01-20-2020
        "AppType":"SELFPORTAL",
        "EndTime": endTime, // 10:30
        "DurationInHours": durationInHours, // 90
        "ReasonForOvertime": reasonForOvertime,
        "IdEmployee": employeeId,
      });
    }
   /* print("Body=> ${{
      "IdOvertimeTransaction":IdOvertimeTransaction,
      "StartDate": startDate, // 01-20-2020
      "StartTime": startTime, // 09:00
      "EndDate": endDate, // 01-20-2020
      "AppType":"SELFPORTAL",
      "EndTime": endTime, // 10:30
      "DurationInHours": durationInHours, // 90
      "ReasonForOvertime": reasonForOvertime,
      "IdEmployee": employeeId,
    }}");*/
    return await apiHelper.post(
      AppConstants.updateOvertimeTransactionUrl,
      data: formData,
    );
  }
}


